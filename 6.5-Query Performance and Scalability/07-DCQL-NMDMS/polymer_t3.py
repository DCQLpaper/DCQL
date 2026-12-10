"""Executable organic-polymer T3 reconstruction with a synthetic fixture.

The material_id links in the demonstration are explicit. They do not infer a
correspondence between records in the original datasets.
"""

import argparse
import json
from collections import defaultdict
from pathlib import Path


MIN_TG = 280
MIN_STRENGTH = 150
MIN_SPEED = 50
OUTPUT_FIELDS = ("material_id", "name", "samples", "processing")

MAPPING = {
    "mappings": {
        "properties": {
            "material_id": {"type": "keyword"},
            "category": {"type": "keyword"},
            "samples": {"type": "nested", "properties": {
                "glass_temperature": {"type": "double", "coerce": False},
                "tensile_strength": {"type": "double", "coerce": False},
            }},
            "processing": {"type": "nested", "properties": {
                "injection_speed": {"type": "double", "coerce": False},
            }},
        },
    },
}

QUERY = {
    "sort": [{"material_id": "asc"}],
    "_source": list(OUTPUT_FIELDS),
    "query": {"bool": {"filter": [
        {"term": {"category": "Semi-Aromatic"}},
        {"nested": {"path": "samples", "query": {"bool": {"filter": [
            {"range": {"samples.glass_temperature": {"gt": MIN_TG}}},
            {"range": {"samples.tensile_strength": {"gt": MIN_STRENGTH}}},
        ]}}}},
        {"nested": {"path": "processing", "query": {
            "range": {"processing.injection_speed": {"gt": MIN_SPEED}},
        }}},
    ]}},
}


def prepare(materials, logs):
    """Embed processing records by the supplied material identifier before retrieval."""
    by_material = defaultdict(list)
    for log in logs:
        material_id = log["material_id"]
        by_material[material_id].append({
            "processing_id": log["processing_id"],
            "injection_speed": log.get("injection_speed"),
        })
    seen = set()
    documents = []
    for material in materials:
        material_id = material["material_id"]
        if material_id in seen:
            raise ValueError(f"Duplicate material identifier: {material_id}")
        seen.add(material_id)
        documents.append({**material, "processing": by_material[material_id]})
    return documents


def exceeds(value, threshold):
    return isinstance(value, (int, float)) and value > threshold


def qualified(document):
    return (
        document["category"] == "Semi-Aromatic"
        and any(
            exceeds(row.get("glass_temperature"), MIN_TG)
            and exceeds(row.get("tensile_strength"), MIN_STRENGTH)
            for row in document.get("samples", [])
        )
        and any(exceeds(row["injection_speed"], MIN_SPEED) for row in document["processing"])
    )


def run_reference(documents):
    selected = sorted(filter(qualified, documents), key=lambda row: row["material_id"])
    return [{field: row[field] for field in OUTPUT_FIELDS} for row in selected]


def example():
    # B: injection at threshold. C: both sample predicates are true, but in different
    # samples. D: no processing row. E: excluded by category. F: a second matching
    # material. B and D share A's display name to catch accidental joins by name.
    materials = [
        {"material_id": key, "name": name, "category": category, "samples": [
            {"glass_temperature": tg, "tensile_strength": strength}
            for tg, strength in samples
        ]}
        for key, name, category, samples in (
            ("M-F", "polymer F", "Semi-Aromatic", [(292, 158)]),
            ("M-B", "polymer A", "Semi-Aromatic", [(301, 190)]),
            ("M-C", "polymer C", "Semi-Aromatic", [(310, 110), (275, 195)]),
            ("M-D", "polymer A", "Semi-Aromatic", [(299, 166)]),
            ("M-E", "polymer E", "Aliphatic", [(310, 180)]),
            ("M-A", "polymer A", "Semi-Aromatic", [(300, 170)]),
        )
    ]
    logs = [
        {"material_id": key, "processing_id": log_id, "injection_speed": speed}
        for key, log_id, speed in (
            ("M-A", "P-1", 55), ("M-A", "P-2", 62), ("M-B", "P-3", 50),
            ("M-C", "P-4", 70), ("M-E", "P-5", 70), ("M-F", "P-6", 68),
        )
    ]
    return materials, logs


def export(files, directory):
    directory.mkdir(parents=True, exist_ok=True)
    for name, data in files.items():
        (directory / name).write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    bulk_lines = []
    for row in files["documents.json"]:
        bulk_lines.extend((json.dumps({"index": {"_id": row["material_id"]}}), json.dumps(row)))
    (directory / "bulk.ndjson").write_text("\n".join(bulk_lines) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path, help="Directory containing normalized materials.json and processing.json")
    parser.add_argument("--export", type=Path, help="Directory for the fixture and ES request")
    parser.add_argument("--check-es-response", type=Path, help="Saved Elasticsearch search response")
    args = parser.parse_args()
    if args.input:
        with (args.input / "materials.json").open(encoding="utf-8") as source:
            materials = json.load(source)
        with (args.input / "processing.json").open(encoding="utf-8") as source:
            logs = json.load(source)
    else:
        materials, logs = example()
    documents = prepare(materials, logs)
    result = run_reference(documents)
    if not args.input:
        actual = [(row["material_id"], [log["processing_id"] for log in row["processing"]])
                  for row in result]
        expected = [("M-A", ["P-1", "P-2"]), ("M-F", ["P-6"])]
        if actual != expected:
            raise SystemExit(f"Expected {expected!r}, got {actual!r}")
    if args.check_es_response:
        with args.check_es_response.open(encoding="utf-8") as response_file:
            response = json.load(response_file)
        if response.get("timed_out") or response["_shards"]["failed"]:
            raise SystemExit("Elasticsearch did not complete the fixture query")
        observed = [hit["_source"] for hit in response["hits"]["hits"]]
        if observed != result:
            raise SystemExit(f"Elasticsearch result differs from the reference: {observed!r}")
    if args.export:
        export({
            "materials.json": materials, "processing.json": logs, "documents.json": documents,
            "mapping.json": MAPPING, "query.json": QUERY, "expected.json": result,
        }, args.export)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
