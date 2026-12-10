"""Capture CEDAR-generated searches and time their ID-only OpenSearch results."""

import argparse
import csv
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
import re
import os
from statistics import mean, stdev
import sys
from time import monotonic, sleep, time
from urllib.parse import urlencode

from http_search import client


ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts"))
from import_cedar import cedar_request


INSIGHTS = "search.insights.top_queries.latency"


def query_parameters(query):
    return urlencode({"q": query, "resource_types": "template", "publication_status": "all",
                      "sort": "createdOnTS", "limit": 50, "offset": 0})


ROUNDS = 4
WARM_RUNS = 10
DISCARD = 2
TASKS = ("SS-1", "SS-2", "OP-1", "OP-2")
CACHE_PARAMS = "fielddata=true&query=true&request=true"


def capture(engine_request, cedar_api, key, task, expected, by_api_id):
    text = (ROOT / "queries/CEDAR" / f"{task}.txt").read_text(encoding="utf-8").strip()
    previous = {record["id"] for record in engine_request("/_insights/top_queries")["top_queries"]}
    started = int(time() * 1000)
    result = cedar_request(cedar_api + "/search?" + query_parameters(text), key)
    native_api_ids = [resource["@id"] for resource in result["resources"]]
    if result["totalCount"] != len(native_api_ids) or sorted(by_api_id.get(value, "") for value in native_api_ids) != expected:
        raise RuntimeError(f"CEDAR's original search returned unexpected results for {task}.")

    deadline = monotonic() + 12
    while monotonic() < deadline:
        events = [entry for entry in engine_request("/_insights/top_queries")["top_queries"]
                  if entry["id"] not in previous and entry["timestamp"] >= started and entry.get("source")]
        if events:
            break
        sleep(0.1)
    else:
        raise RuntimeError(f"No OpenSearch request was recorded for {task}.")
    if len(events) != 1:
        raise RuntimeError(f"CEDAR generated an ambiguous set of OpenSearch requests for {task}.")

    event = events[0]
    source = event["source"]
    body = json.loads(source) if isinstance(source, str) else source
    indices = event.get("indices")
    if (not isinstance(body, dict) or "query" not in body or not isinstance(indices, list)
            or not indices or any(not re.fullmatch(r"[a-zA-Z0-9][a-zA-Z0-9._-]*", name) for name in indices)):
        raise RuntimeError(f"Unexpected OpenSearch request or index metadata for {task}.")
    path_prefix = "/" + ",".join(indices)
    search_path = path_prefix + "/_search"
    search_type = event.get("search_type", event.get("searchType"))
    if search_type:
        search_type = search_type.lower()
        if search_type not in {"query_then_fetch", "dfs_query_then_fetch"}:
            raise RuntimeError(f"Unexpected OpenSearch search type for {task}.")
        search_path += "?" + urlencode({"search_type": search_type})
    return {
        "api_ids": set(native_api_ids), "original_body": body, "ids_body": body | {"_source": False},
        "search_path": search_path, "index_path": path_prefix,
        "cache_path": path_prefix + "/_cache/clear?" + CACHE_PARAMS,
        "search_source_sha256": sha256(str(source).encode("utf-8")).hexdigest(),
        "cedar_query_sha256": sha256(text.encode("utf-8")).hexdigest(),
        "original_source_projection": body.get("_source", "default"),
    }


def hits(response, task):
    shards = response["_shards"]
    result = response["hits"]
    if (response["timed_out"] or response.get("terminated_early") or shards["failed"]
            or result["total"]["relation"] != "eq" or result["total"]["value"] != len(result["hits"])):
        raise RuntimeError(f"OpenSearch returned a partial result for {task}.")
    return result["hits"]


def verify_backend_ids(engine_request, captured, by_api_id, task):
    original_hits = hits(engine_request(captured["search_path"], "POST", captured["original_body"]), task)
    expected_api_ids = captured["api_ids"]
    matched = {}
    for hit in original_hits:
        source = hit.get("_source", {})
        possible_api_ids = {value for value in (hit["_id"], source.get("@id"), source.get("id"),
                                                source.get("resourceId"), source.get("resource_id"))
                            if isinstance(value, str) and value in expected_api_ids}
        if len(possible_api_ids) != 1:
            raise RuntimeError(f"Cannot map native hit fields for {task}: {sorted(source)}.")
        matched[hit["_id"]] = by_api_id[possible_api_ids.pop()]
    if len(matched) != len(expected_api_ids) or set(matched.values()) != {by_api_id[v] for v in expected_api_ids}:
        raise RuntimeError(f"The OpenSearch search and original CEDAR results differ for {task}.")
    return matched


def result_ready(engine_request, captured, mapped, task):
    response = engine_request(captured["search_path"], "POST", captured["ids_body"])
    result = hits(response, task)
    if (len(result) != len(mapped) or {hit["_id"] for hit in result} != mapped.keys()
            or any("_source" in hit for hit in result)):
        raise RuntimeError(f"The ID-only OpenSearch results differ for {task}.")
    value = response["took"]
    if type(value) is not int or value < 0:
        raise RuntimeError(f"Unexpected OpenSearch timing for {task}.")
    return value, sorted(mapped[hit["_id"]] for hit in result)


def benchmark(state_file, output):
    cedar_api = os.environ["CEDAR_API"].rstrip("/")
    key = os.environ["CEDAR_API_KEY"]
    request = client(os.environ.get("CEDAR_OPENSEARCH", "http://127.0.0.1:9200"),
                     ca=os.environ.get("CEDAR_OPENSEARCH_CA"),
                     username=os.environ.get("CEDAR_OPENSEARCH_USERNAME"),
                     password=os.environ.get("CEDAR_OPENSEARCH_PASSWORD"))

    def engine_request(path, method="GET", body=None):
        return request(method, path, body)

    info = engine_request("/")
    if (info["cluster_name"], info["version"]["number"]) != ("opensearch_cedar", "2.19.1"):
        raise RuntimeError("Unexpected OpenSearch experiment instance.")
    state = json.loads(state_file.read_bytes())["templates"]
    by_api_id = {row["cedar_id"]: item for item, row in state.items() if row.get("verified")}
    with (ROOT / "6.6.1-results/retrieval_validation.csv").open(newline="", encoding="utf-8") as file:
        expected = {row["task"]: sorted(row["expected_ids"].split()) for row in csv.DictReader(file)
                    if row["system"] == "CEDAR" and row["match"] == "true"}
    if len(by_api_id) != 60 or expected.keys() != set(TASKS):
        raise RuntimeError("The fixed CEDAR cohort or validated workload is unavailable.")
    settings = engine_request("/_cluster/settings?flat_settings=true").get("transient", {})
    overrides = {f"{INSIGHTS}.top_n_size": 100, f"{INSIGHTS}.enabled": True}
    restore = {setting: settings.get(setting) for setting in overrides}
    captured = {}
    try:
        engine_request("/_cluster/settings", "PUT", {"transient": overrides})
        for task in TASKS:
            captured[task] = capture(engine_request, cedar_api, key, task, expected[task], by_api_id)
    finally:
        engine_request("/_cluster/settings", "PUT", {"transient": restore})

    mapped = {task: verify_backend_ids(engine_request, captured[task], by_api_id, task) for task in TASKS}
    topology = {}
    for task in TASKS:
        result_ready(engine_request, captured[task], mapped[task], task)
        health = engine_request("/_cluster/health" + captured[task]["index_path"])
        if health["timed_out"] or health["status"] == "red" or health["number_of_nodes"] != 1:
            raise RuntimeError(f"Unexpected OpenSearch shard health for {task}.")
        topology[task] = {field: health[field] for field in ("status", "active_shards", "unassigned_shards")}
        print(f"{task}: captured original query and verified all {len(mapped[task])} candidate IDs.", flush=True)

    started = datetime.now(timezone.utc).isoformat()
    data, cache_resets = [], []
    for round_no in range(1, ROUNDS + 1):
        order = TASKS if round_no % 2 else TASKS[::-1]
        for task in order:
            record = captured[task]
            cleared = engine_request(record["cache_path"], "POST")["_shards"]
            if cleared["successful"] < 1 or cleared["failed"] or cleared["successful"] != topology[task]["active_shards"]:
                raise RuntimeError(f"OpenSearch cache reset did not reach all active shards for {task}: {cleared}.")
            cache_resets.append({"round": round_no, "task": task, **cleared})
            elapsed = []
            for n in range(WARM_RUNS + 1):
                value, ids = result_ready(engine_request, record, mapped[task], task)
                elapsed.append(value)
                data.append({"round": round_no, "task": task, "regime": "cold" if n == 0 else "warm",
                             "run": 1 if n == 0 else n, "took_ms": value, "matched_ids": ids})
            print(f"Round {round_no} {task}: cold {elapsed[0]} ms; warm {mean(elapsed[1 + DISCARD:]):.3f} ms", flush=True)

    output.mkdir(parents=True, exist_ok=True)
    provenance = {task: {field: captured[task][field] for field in
                         ("cedar_query_sha256", "search_source_sha256", "original_source_projection")}
                  | {"id_only_source": False,
                     "id_only_request_sha256": sha256(json.dumps(captured[task]["ids_body"], sort_keys=True)
                                                     .encode("utf-8")).hexdigest()} for task in TASKS}
    payload = {
        "engine": "OpenSearch", "version": info["version"]["number"], "cedar_train": "2.9.39-dev.20261130.1042",
        "measurement": "OpenSearch _search took for captured CEDAR requests with _source disabled",
        "cold": "clear the targeted index query, request and fielddata caches; OS page cache retained",
        "templates": 60, "rounds": ROUNDS, "warm_runs": WARM_RUNS, "warm_discarded": DISCARD,
        "started_utc": started, "finished_utc": datetime.now(timezone.utc).isoformat(),
        "queries": provenance, "cache_topology": topology, "cache_resets": cache_resets, "samples": data,
    }
    (output / "cedar_id_only_raw.json").write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
    with (output / "cedar_id_only_summary.csv").open("w", encoding="utf-8", newline="") as file:
        writer = csv.writer(file)
        writer.writerow(["task", "matches", "cold_mean_ms", "warm_mean_ms", "warm_sd_ms", "cold_samples", "warm_samples"])
        for task in TASKS:
            cold = [row["took_ms"] for row in data if row["task"] == task and row["regime"] == "cold"]
            warm = [row["took_ms"] for row in data if row["task"] == task and row["regime"] == "warm" and row["run"] > DISCARD]
            writer.writerow([task, len(expected[task]), mean(cold), mean(warm), stdev(warm), len(cold), len(warm)])
    print(f"Verified all template IDs in {len(data)} timings.", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("state", type=Path, help="ID map from scripts/import_cedar.py")
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    benchmark(args.state, args.output)
