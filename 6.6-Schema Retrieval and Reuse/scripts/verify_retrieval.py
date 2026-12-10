import argparse
from collections import defaultdict
import csv
import json
import os
from pathlib import Path
import subprocess
from urllib.parse import urlencode

from import_cedar import cedar_request


ROOT = Path(__file__).resolve().parents[1]
SAVED = ROOT / "6.6.1-results" / "retrieval_validation.csv"


def read_csv(path):
    with path.open(encoding="utf-8-sig", newline="") as stream:
        return list(csv.DictReader(stream))


def check(system, task, expected, actual):
    return {
        "system": system, "task": task, "expected_ids": " ".join(sorted(expected)),
        "actual_ids": " ".join(sorted(actual)), "match": str(actual == expected).lower(),
    }


def postgres_matches(workloads):
    for task, expected in workloads.items():
        query = (ROOT / "queries" / "PostgreSQL" / f"{task}.sql").read_text(
            encoding="utf-8"
        ).strip().removesuffix(";")
        command = f"COPY (SELECT template_id FROM ({query}) AS matched ORDER BY template_id) TO STDOUT;"
        result = subprocess.run(
            ["psql", "-X", "-w", "-q", "--set", "ON_ERROR_STOP=1", "--file", "-"],
            input=command, encoding="utf-8", stdout=subprocess.PIPE, check=True,
        )
        yield check("PostgreSQL", task, expected, set(result.stdout.splitlines()))


def cedar_matches(workloads, state_path):
    key = os.environ.get("CEDAR_API_KEY")
    if not key:
        raise ValueError("Set CEDAR_API_KEY before checking CEDAR.")
    state = json.loads(state_path.read_bytes())
    records = state["templates"]
    expected_artifacts = {row["experiment_id"] for row in read_csv(ROOT / "data/template_manifest.csv")}
    if set(records) != expected_artifacts or not all(row["verified"] for row in records.values()):
        raise ValueError("The CEDAR state must contain the 60 verified templates.")
    by_id = {row["cedar_id"]: item for item, row in records.items()}
    if len(by_id) != len(records):
        raise ValueError("The CEDAR state contains duplicate repository IDs.")
    for query_file in sorted((ROOT / "queries" / "CEDAR").glob("*.txt")):
        task = query_file.stem
        query = query_file.read_text(encoding="utf-8").strip()
        matched = set()
        offset = 0
        while True:
            filters = urlencode({"q": query, "resource_types": "template", "publication_status": "all",
                                 "sort": "createdOnTS", "limit": 50, "offset": offset})
            page = cedar_request(state["api"] + "/search?" + filters, key)
            resources = page["resources"]
            matched.update(by_id[resource["@id"]] for resource in resources if resource["@id"] in by_id)
            offset += len(resources)
            if offset >= page["totalCount"]:
                break
            if not resources:
                raise ValueError("CEDAR returned an incomplete search page.")
        yield check("CEDAR", task, workloads[task], matched)


def dcql_matches(workloads, export):
    matched = defaultdict(set)
    for row in read_csv(export):
        matched[row["task"]].add(row["template_id"])
    if matched.keys() != workloads.keys():
        raise ValueError("DCQL results must cover all 10 tasks.")
    for task, expected in workloads.items():
        yield check("DCQL", task, expected, matched[task])


def main():
    parser = argparse.ArgumentParser(description="Compare experimental template ID sets.")
    parser.add_argument("--postgres", action="store_true", help="Run the SQL workload using psql and its environment.")
    parser.add_argument("--cedar-state", type=Path, help="Import state created by import_cedar.py.")
    parser.add_argument("--dcql-results", type=Path, help="CSV with task and template_id columns.")
    parser.add_argument("--output", type=Path, default=ROOT / ".run" / "retrieval_validation.csv")
    args = parser.parse_args()
    workloads = {row["task"]: set(row["expected_ids"].split()) for row in read_csv(ROOT / "workloads.csv")}
    if not (args.postgres or args.cedar_state or args.dcql_results):
        rows = read_csv(SAVED)
        coverage = {(row["system"], row["task"]) for row in rows}
        required = {("PostgreSQL", task) for task in workloads} | {
            ("CEDAR", path.stem) for path in (ROOT / "queries/CEDAR").glob("*.txt")
        }
        if len(coverage) != len(rows) or not required <= coverage:
            raise SystemExit("The archived validation CSV has incomplete or duplicate task records.")
        for row in rows:
            expected = workloads[row["task"]]
            if row != check(row["system"], row["task"], expected, set(row["actual_ids"].split())):
                raise SystemExit(f"Invalid record for {row['system']} {row['task']}.")
    else:
        rows = []
        if args.postgres:
            rows.extend(postgres_matches(workloads))
        if args.cedar_state:
            rows.extend(cedar_matches(workloads, args.cedar_state))
        if args.dcql_results:
            rows.extend(dcql_matches(workloads, args.dcql_results))
        args.output.parent.mkdir(parents=True, exist_ok=True)
        with args.output.open("w", encoding="utf-8", newline="") as stream:
            writer = csv.DictWriter(stream, fieldnames=rows[0].keys(), lineterminator="\n")
            writer.writeheader()
            writer.writerows(rows)
    failed = [f"{row['system']} {row['task']}" for row in rows if row["match"] != "true"]
    if failed:
        raise SystemExit("Unexpected matches: " + ", ".join(failed))
    print(f"Verified {len(rows)} retrieval result sets.")


if __name__ == "__main__":
    main()
