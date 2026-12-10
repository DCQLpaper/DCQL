"""Time client-side complete result retrieval for Elasticsearch and MongoDB."""

import argparse
import hashlib
import json
import os
import statistics
import time
from collections import Counter
from pathlib import Path
from urllib.parse import quote


class ElasticsearchReader:
    source = "PIT creation through decoding the last search response"

    def __init__(self, session, url, index, query, page_size, timeout):
        self.session = session
        self.url = url.rstrip("/")
        self.index = quote(index, safe="-_,.*")
        self.page_size = page_size
        self.timeout = timeout
        incompatible = {"pit", "search_after", "terminate_after", "collapse", "knn"} & query.keys()
        if incompatible or query.get("from", 0) != 0:
            raise ValueError(f"Supply a complete PIT-compatible search body; pagination conflict: {sorted(incompatible)}")
        self.query = dict(query)
        self.query.pop("from", None)
        sort = query.get("sort", [])
        sort = list(sort) if isinstance(sort, list) else [sort]
        if not any(isinstance(key, str) and key.split(":")[0] == "_shard_doc"
                   or isinstance(key, dict) and "_shard_doc" in key for key in sort):
            sort.append("_shard_doc")
        self.query.update(size=page_size, sort=sort, track_total_hits=False)

    def request(self, verb, route, **kwargs):
        response = self.session.request(verb, self.url + route, timeout=self.timeout, **kwargs)
        response.raise_for_status()
        return response.json()

    def read(self, visit=None):
        started = time.perf_counter_ns()
        pit = self.request("POST", f"/{self.index}/_pit",
                           params={"keep_alive": "2m", "allow_partial_search_results": "false"})
        pit_id = pit["id"]
        seen = 0
        after = None
        try:
            if pit.get("_shards", {}).get("failed", 0):
                raise RuntimeError("The PIT opened with failed shards")
            while True:
                body = {**self.query, "pit": {"id": pit_id, "keep_alive": "2m"}}
                if after is not None:
                    body["search_after"] = after
                page = self.request("POST", "/_search", json=body,
                                    params={"allow_partial_search_results": "false"})
                pit_id = page.get("pit_id", pit_id)
                if page.get("timed_out") or page.get("terminated_early") or page.get("_shards", {}).get("failed", 0):
                    raise RuntimeError("Elasticsearch returned an incomplete page")
                hits = page["hits"]["hits"]
                if len(hits) > self.page_size:
                    raise RuntimeError("Elasticsearch returned more rows than the requested page size")
                seen += len(hits)
                if visit is not None:
                    for hit in hits:
                        if "_source" in hit:
                            visit(hit["_source"])
                        elif "fields" in hit:
                            visit(hit["fields"])
                        else:
                            visit({"_id": hit["_id"]})
                if len(hits) < self.page_size:
                    break
                cursor = hits[-1].get("sort")
                if not cursor or cursor == after:
                    raise RuntimeError("Elasticsearch pagination did not advance")
                after = cursor
            ended = time.perf_counter_ns()
        finally:
            self.request("DELETE", "/_pit", json={"id": pit_id})
        return seen, (ended - started) / 1_000_000


class MongoReader:
    source = "query submission through full cursor consumption"

    def __init__(self, database, name, operation, command, batch_size):
        self.collection = database[name]
        self.operation = operation
        self.batch_size = batch_size
        self.command = dict(command)
        if self.operation == "find":
            if self.command.get("limit") or self.command.get("skip"):
                raise ValueError("Supply a find query without limit or skip")
        else:
            pipeline = list(self.command["pipeline"])
            if any("$limit" in stage for stage in pipeline):
                raise ValueError("Review top-level $limit stages before complete-result timing")
            if any({"$out", "$merge"} & stage.keys() for stage in pipeline):
                raise ValueError("The benchmark expects a read-only aggregate")
            self.command["pipeline"] = pipeline

    def read(self, visit=None):
        started = time.perf_counter_ns()
        if self.operation == "find":
            cursor = self.collection.find(self.command.get("filter", {}), self.command.get("projection"))
            if "sort" in self.command:
                cursor = cursor.sort(list(self.command["sort"].items()))
            cursor = cursor.batch_size(self.batch_size)
        else:
            cursor = self.collection.aggregate(self.command["pipeline"], batchSize=self.batch_size)
        try:
            seen = 0
            for row in cursor:
                seen += 1
                if visit is not None:
                    visit(row)
            ended = time.perf_counter_ns()
        finally:
            cursor.close()
        return seen, (ended - started) / 1_000_000


def parse_mongo(path):
    if path.suffix.lower() == ".js":
        from mql_query import parse_query_file

        return parse_query_file(path)
    with path.open(encoding="utf-8-sig") as stream:
        command = json.load(stream)
    operation, = [key for key in ("find", "aggregate") if key in command]
    keys = {"find", "filter", "projection", "sort", "limit", "skip"} if operation == "find" else {
        "aggregate", "pipeline", "cursor",
    }
    if command.keys() - keys:
        raise ValueError(f"Unsupported MongoDB command options: {sorted(command.keys() - keys)}")
    return command[operation], operation, command


def canonical(row):
    return json.dumps(row, ensure_ascii=False, sort_keys=True, separators=(",", ":"), default=str)


def verify_rows(reader, path):
    with path.open(encoding="utf-8-sig") as stream:
        expected = Counter(canonical(json.loads(line)) for line in stream if line.strip())
    actual = Counter()
    reader.read(lambda row: actual.update([canonical(row)]))
    if expected != actual:
        raise ValueError(f"Projection mismatch: {sum((expected - actual).values())} missing, "
                         f"{sum((actual - expected).values())} unexpected rows")
    return sum(expected.values())


def benchmark(reader, runs, warmup, expected_rows):
    samples = []
    count = expected_rows
    for run in range(1, runs + 1):
        rows, ms = reader.read()
        if count is None:
            count = rows
        if rows != count:
            raise RuntimeError(f"Run {run} returned {rows} rows. Expected {count}.")
        if run > warmup:
            samples.append(ms)
    return {"runs": runs, "warmup": warmup, "returned_rows": count,
            "mean_ms": round(statistics.mean(samples), 3), "timing_boundary": reader.source}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    engines = parser.add_subparsers(dest="engine", required=True)
    elastic = engines.add_parser("elasticsearch")
    elastic.add_argument("--url", default=os.getenv("ES_URL", "http://localhost:9200"))
    elastic.add_argument("--index", required=True)
    elastic.add_argument("--page-size", type=int, default=500)
    elastic.add_argument("--timeout", type=float, default=120)
    mongo = engines.add_parser("mongodb")
    mongo.add_argument("--database", required=True)
    mongo.add_argument("--batch-size", type=int, default=500)
    for engine in (elastic, mongo):
        engine.add_argument("--query", required=True, type=Path)
        engine.add_argument("--workload", required=True,
                            choices=("biomedical_t2", "biomedical_t3", "polymer_t2", "polymer_t3"))
        engine.add_argument("--scale", required=True, type=int)
        engine.add_argument("--runs", type=int, default=10)
        engine.add_argument("--warmup", type=int, default=2)
        engine.add_argument("--expect-rows", type=int)
        engine.add_argument("--expected-jsonl", type=Path)
    args = parser.parse_args()
    if args.warmup < 0 or args.runs <= args.warmup or args.scale < 1:
        parser.error("Use a positive scale and at least one measured run")
    if args.expect_rows is not None and args.expect_rows < 0:
        parser.error("--expect-rows must be nonnegative")

    if args.engine == "elasticsearch":
        import requests

        if args.page_size < 1 or args.timeout <= 0:
            parser.error("--page-size and --timeout must be positive")
        with args.query.open(encoding="utf-8-sig") as stream:
            body = json.load(stream)
        connection = requests.Session()
        if "ES_USERNAME" in os.environ:
            connection.auth = (os.environ["ES_USERNAME"], os.environ["ES_PASSWORD"])
        reader = ElasticsearchReader(connection, args.url, args.index, body, args.page_size, args.timeout)
    else:
        from pymongo import MongoClient

        if args.batch_size < 1:
            parser.error("--batch-size must be positive")
        name, operation, command = parse_mongo(args.query)
        connection = MongoClient(os.environ.get("MONGO_URI", "mongodb://localhost:27017"))
        try:
            connection.admin.command("ping")
            reader = MongoReader(connection[args.database], name, operation, command, args.batch_size)
        except BaseException:
            connection.close()
            raise

    with connection:
        expected_rows = args.expect_rows
        if args.expected_jsonl is not None:
            verified = verify_rows(reader, args.expected_jsonl)
            if expected_rows is not None and verified != expected_rows:
                raise ValueError("--expect-rows does not match the verified projection")
            expected_rows = verified
        summary = benchmark(reader, args.runs, args.warmup, expected_rows)
    print(json.dumps({"engine": args.engine, "workload": args.workload, "scale": args.scale,
                      "query_sha256": hashlib.sha256(args.query.read_bytes()).hexdigest(),
                      **summary}, ensure_ascii=False))


if __name__ == "__main__":
    main()
