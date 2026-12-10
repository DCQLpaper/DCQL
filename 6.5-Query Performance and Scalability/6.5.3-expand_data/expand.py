"""Expand biomedical cases or linked organic-polymer data for a scalability run."""

import argparse
import hashlib
import json
import tempfile
import uuid
from pathlib import Path
from types import SimpleNamespace


IDENTITY_KEYS = ("material_id", "sample_id", "processing_id")


def load_records(path):
    with path.open(encoding="utf-8-sig") as stream:
        rows = json.load(stream)
    if not isinstance(rows, list) or not all(isinstance(row, dict) for row in rows):
        raise ValueError(f"{path}: expected a JSON array of records")
    return rows


def file_sha256(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def collect_primary(rows, key):
    keys = set()
    for row in rows:
        value = row.get(key)
        if not isinstance(value, str) or not value.strip() or value in keys:
            raise ValueError(f"{key} must be a unique nonempty string: {value!r}")
        keys.add(value)
    return keys


def polymer_associations(materials, processing):
    material_ids = collect_primary(materials, "material_id")
    processing_ids = collect_primary(processing, "processing_id")
    sample_owners = {}
    for material in materials:
        samples = material.get("samples", [])
        if not isinstance(samples, list):
            raise ValueError(f"{material['material_id']}: samples must be an array")
        for sample in samples:
            if not isinstance(sample, dict):
                raise ValueError(f"{material['material_id']}: invalid sample record")
            sample_id = sample.get("sample_id")
            if sample_id is None:
                continue
            if not isinstance(sample_id, str) or not sample_id.strip() or sample_id in sample_owners:
                raise ValueError(f"sample_id must be a unique nonempty string: {sample_id!r}")
            sample_owners[sample_id] = material["material_id"]
    for record in processing:
        material_id = record.get("material_id")
        if not isinstance(material_id, str) or material_id not in material_ids:
            raise ValueError(f"{record['processing_id']}: unknown material_id {material_id!r}")
        sample_id = record.get("sample_id")
        if sample_id is not None and (not isinstance(sample_id, str) or sample_owners.get(sample_id) != material_id):
            raise ValueError(f"{record['processing_id']}: sample {sample_id!r} belongs to another or unknown material")
    return dict(material_id=material_ids, sample_id=set(sample_owners), processing_id=processing_ids)


def collect_ids(value, primary, numeric_ids):
    if isinstance(value, dict):
        for key, child in value.items():
            if key in primary and child is not None and (not isinstance(child, str) or child not in primary[key]):
                raise ValueError(f"Invalid {key} reference: {child!r}")
            if key == "data_id" and child is not None:
                if type(child) is int and child >= 0:
                    numeric_ids.add(child)
                elif isinstance(child, str) and child.isascii() and child.isdecimal():
                    numeric_ids.add(int(child))
                else:
                    raise ValueError(f"Normalize data_id to a nonnegative integer: {child!r}")
            collect_ids(child, primary, numeric_ids)
    elif isinstance(value, list):
        for child in value:
            collect_ids(child, primary, numeric_ids)


def replicate(value, namespace, number_to_index, first_number):
    if isinstance(value, dict):
        result = {}
        for key, child in value.items():
            if key in IDENTITY_KEYS and child is not None:
                result[key] = str(uuid.uuid5(namespace, f"{key}/{child}"))
            elif key == "data_id" and child is not None:
                number = first_number + number_to_index[int(child)]
                result[key] = str(number) if isinstance(child, str) else number
            else:
                result[key] = replicate(child, namespace, number_to_index, first_number)
        return result
    if isinstance(value, list):
        return [replicate(child, namespace, number_to_index, first_number) for child in value]
    return value


def write_polymer_array(path, rows, factor, seed, data_ids):
    number_to_index = {number: i for i, number in enumerate(sorted(data_ids))}
    first_number = max(data_ids, default=0) + 1
    dataset_namespace = uuid.uuid5(uuid.NAMESPACE_URL, f"dcql-polymer-expansion/{seed}")
    with path.open("w", encoding="utf-8", newline="") as stream:
        stream.write("[\n")
        first = True
        for copy_index in range(factor):
            namespace = uuid.uuid5(dataset_namespace, str(copy_index))
            for record in rows:
                taken = record if copy_index == 0 else replicate(
                    record, namespace, number_to_index, first_number + (copy_index - 1) * len(data_ids)
                )
                if not first:
                    stream.write(",\n")
                json.dump(taken, stream, ensure_ascii=False, separators=(",", ":"), allow_nan=False)
                first = False
        stream.write("\n]\n")


def expand_polymer(args, output):
    files = {"materials": args.materials, "processing": args.processing}
    if args.pa6t:
        files["pa6t"] = args.pa6t
    data = {name: load_records(path) for name, path in files.items()}
    if not data["materials"] or not data["processing"]:
        raise ValueError("Both materials and processing arrays must contain records")
    keys = polymer_associations(data["materials"], data["processing"])
    data_ids = set()
    for rows in data.values():
        collect_ids(rows, keys, data_ids)
    for name, rows in data.items():
        write_polymer_array(output / f"{name}.json", rows, args.factor, args.seed, data_ids)
    return {
        "strategy": "replicate linked input sets with deterministic IDs and preserved measurement values",
        "association_keys": ["material_id", "sample_id when present", "processing_id"],
        "inputs": {name: {"file": path.name, "sha256": file_sha256(path), "records_1x": len(data[name])}
                   for name, path in files.items()},
        "output_records": {name: len(rows) * args.factor for name, rows in data.items()},
    }


def expand_biomedical(args, output):
    reference = output / "biomedical_reference.json"
    from biomedical import expand

    options = SimpleNamespace(input=args.cases, factor=args.factor, seed=args.seed,
                              output=output / "cases.json", reference=reference, project_only=False)
    expand(options)
    metadata = json.loads(reference.read_text(encoding="utf-8"))
    return {
        "strategy": "project-preserving reference generator with seeded perturbations",
        "inputs": {"cases": {"file": args.cases.name, "sha256": file_sha256(args.cases),
                             "records_1x": metadata["intended_full_size"] // args.factor}},
        "output_records": {"cases": metadata["written_cases"]},
        "preserved_key": "project_id",
        "reference_counts": reference.name,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    subs = parser.add_subparsers(dest="domain", required=True)
    biomedical = subs.add_parser("biomedical", help="expand merged biomedical cases")
    biomedical.add_argument("--cases", required=True, type=Path)
    polymer = subs.add_parser("polymer", help="expand explicitly linked normalized polymer records")
    polymer.add_argument("--materials", required=True, type=Path)
    polymer.add_argument("--processing", required=True, type=Path)
    polymer.add_argument("--pa6t", type=Path)
    for command in (biomedical, polymer):
        command.add_argument("--factor", type=int, required=True)
        command.add_argument("--seed", type=int, default=42)
        command.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    if args.factor < 1:
        parser.error("--factor must be at least one")
    destination = args.output.resolve()
    if destination.exists():
        parser.error(f"Choose a new output directory: {destination}")
    destination.parent.mkdir(parents=True, exist_ok=True)
    handler = expand_biomedical if args.domain == "biomedical" else expand_polymer
    with tempfile.TemporaryDirectory(dir=destination.parent, prefix=".dcql-expansion-") as directory:
        staged = Path(directory) / "output"
        staged.mkdir()
        details = handler(args, staged)
        metadata = {"domain": args.domain, "factor": args.factor, "seed": args.seed, **details}
        (staged / "input_manifest.json").write_text(
            json.dumps(metadata, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
        )
        if destination.exists():
            raise FileExistsError(destination)
        staged.rename(destination)
    print(destination / "input_manifest.json")


if __name__ == "__main__":
    main()
