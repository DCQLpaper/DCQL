"""Measure retrieval of template IDs in a dedicated PostgreSQL 18.6 cluster."""

import argparse
import csv
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
from statistics import mean, stdev
from postgres_instance import DISCARD, TABLE, WARM_RUNS, Experiment


RESULT_BLOCK = """
DO $dcql_result_ready$
DECLARE
    candidate record;
    template_ids text[] := ARRAY[]::text[];
    schema_docs jsonb[] := ARRAY[]::jsonb[];
    began timestamptz;
    elapsed_ms numeric;
BEGIN
    began := clock_timestamp();
    FOR candidate IN EXECUTE $dcql_original_query${statement}$dcql_original_query$
    LOOP
        template_ids := array_append(template_ids, candidate.template_id);
        {collect_schema}
    END LOOP;
    elapsed_ms := 1000 * extract(epoch FROM clock_timestamp() - began);

    RAISE NOTICE 'dcql_result_ready %', jsonb_build_object(
        'elapsed_ms', elapsed_ms, 'ids', template_ids, 'schemas', schema_docs
    );
END
$dcql_result_ready$;
"""


def collect(experiment, statement, ids_only):
    if any(tag in statement for tag in ("$dcql_result_ready$", "$dcql_original_query$")):
        raise ValueError("An original query contains a reserved dollar-quote delimiter.")
    collect_schema = "" if ids_only else "schema_docs := array_append(schema_docs, candidate.schema_doc);"
    block = RESULT_BLOCK.format(statement=statement, collect_schema=collect_schema)
    script = (
        "BEGIN ISOLATION LEVEL REPEATABLE READ READ ONLY;\n"
        "SELECT json_build_object('server_started', pg_postmaster_start_time(), "
        "'backend_pid', pg_backend_pid());\n"
        + block * (WARM_RUNS + 1)
        + "COMMIT;\n"
    )
    return experiment.result_ready_psql(script)


class ResultReadyExperiment(Experiment):
    def result_ready_psql(self, script):
        process = self.execute(script)
        if process.returncode:
            messages = [line for line in process.stderr.splitlines() if "NOTICE:" not in line]
            raise RuntimeError("\n".join(messages) or "PostgreSQL timing failed.")
        prefix = "NOTICE:  dcql_result_ready "
        notices = [json.loads(line.split(prefix, 1)[1]) for line in process.stderr.splitlines()
                   if prefix in line]
        return json.loads(process.stdout), notices


def benchmark(experiment, output, ids_only=False):
    with (experiment.folder / "workloads.csv").open(newline="", encoding="utf-8-sig") as file:
        expected = {row["task"]: sorted(row["expected_ids"].split()) for row in csv.DictReader(file)}
    loader = (experiment.folder / "baselines/PostgreSQL/load.sql").read_bytes()
    source = json.loads(loader.split(b"$rq4_jsonschema$")[1])
    schema_docs = {record["template_id"]: record["schema_doc"] for record in source}
    if len(expected) != 10 or len(schema_docs) != 60:
        raise ValueError("The workload and snapshot must contain ten queries and 60 templates.")

    with experiment.started():
        meta = json.loads(experiment.psql(
            "SELECT json_build_object('server_version',current_setting('server_version'),"
            "'shared_buffers',current_setting('shared_buffers'),"
            "'listen_addresses',current_setting('listen_addresses'));"
        ))
        docs = json.loads(experiment.psql(f"SELECT jsonb_object_agg(template_id, schema_doc) FROM {TABLE};"))
    if meta != {"server_version": "18.6", "shared_buffers": "128MB", "listen_addresses": ""} or docs != schema_docs:
        raise RuntimeError("The PostgreSQL instance did not match the fixed version, settings or cohort.")

    started = datetime.now(timezone.utc).isoformat()
    samples, summary, sessions = [], [], {}
    for task, ids in expected.items():
        sql = (experiment.folder / "queries/PostgreSQL" / f"{task}.sql").read_bytes()
        statement = sql.decode("utf-8-sig").strip().removesuffix(";")
        if ids_only:
            projection = "SELECT template_id, schema_doc\n"
            if not statement.startswith(projection):
                raise ValueError(f"Unexpected original SQL projection for {task}.")
            statement = "SELECT template_id\n" + statement[len(projection):]
        with experiment.started():
            session, found = collect(experiment, statement, ids_only)
        if session["server_started"] in {value["server_started"] for value in sessions.values()}:
            raise RuntimeError("The cold sample did not use a newly started PostgreSQL instance.")
        sessions[task] = session
        if len(found) != WARM_RUNS + 1:
            raise RuntimeError(f"Incorrect sample count for {task}.")
        wanted = {name: schema_docs[name] for name in ids}
        elapsed = []
        for n, result in enumerate(found):
            if sorted(result["ids"]) != ids:
                raise RuntimeError(f"Template ID mismatch for {task}, sample {n}.")
            if ids_only:
                if result["schemas"]:
                    raise RuntimeError(f"Unexpected schema payload for {task}, sample {n}.")
            elif dict(zip(result["ids"], result["schemas"], strict=True)) != wanted:
                raise RuntimeError(f"Complete schema mismatch for {task}, sample {n}.")
            ms = result["elapsed_ms"]
            if not isinstance(ms, (int, float)) or ms <= 0:
                raise RuntimeError(f"Invalid measured time for {task}, sample {n}.")
            elapsed.append(ms)
            samples.append({"task": task, "regime": "cold" if n == 0 else "warm",
                            "run": 1 if n == 0 else n, "result_ready_ms": ms,
                            "matched_ids": ids, "complete_schemas_verified": not ids_only,
                            "sql_sha256": sha256(sql).hexdigest(),
                            "executed_sql_sha256": sha256(statement.encode("utf-8")).hexdigest()})
        warm = elapsed[1 + DISCARD:]
        summary.append({"task": task, "matches": len(ids), "cold_ms": elapsed[0],
                        "warm_mean_ms": mean(warm), "warm_sd_ms": stdev(warm), "warm_retained": len(warm)})
        print(f"{task}  cold={elapsed[0]:.3f}ms  warm mean={mean(warm):.3f}ms  matches={len(ids)}", flush=True)

    payload = {
        "engine": "PostgreSQL", "version": meta["server_version"], "shared_buffers": meta["shared_buffers"],
        "templates": len(schema_docs), "started_utc": started,
        "finished_utc": datetime.now(timezone.utc).isoformat(),
        "measurement": "Server clock around dynamic SQL execution and materialization of the requested columns in typed arrays. JSON conversion and validation occur afterward.",
        "result_projection": ["template_id"] if ids_only else ["template_id", "schema_doc"],
        "warm_runs": WARM_RUNS, "warm_discarded": DISCARD,
        "cold": "restart the isolated PostgreSQL cluster before each task; retain the OS page cache",
        "load_sql_sha256": sha256(loader).hexdigest(), "sessions": sessions, "samples": samples,
    }
    output.mkdir(parents=True, exist_ok=True)
    raw = output / "postgres_result_ready_raw.json"
    raw.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
    with (output / "postgres_result_ready_summary.csv").open("w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(file, fieldnames=summary[0].keys())
        writer.writeheader()
        writer.writerows(summary)
    print(f"Verified the requested result in {len(samples)} PostgreSQL samples.", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--pgdata", type=Path, required=True)
    parser.add_argument("--pg-bin", type=Path, required=True)
    parser.add_argument("--psql", type=Path, help="Use an external psql when the server distribution omits it.")
    parser.add_argument("--socket", type=Path, required=True)
    parser.add_argument("--port", type=int, default=15432)
    parser.add_argument("--user", required=True)
    parser.add_argument("--database", default="dcql_rq4_bench")
    args = parser.parse_args()
    benchmark(ResultReadyExperiment(args), args.output, ids_only=True)
