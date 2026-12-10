"""Expand biomedical cases while keeping the cohort key used by the archived T3 query."""

import copy
import hashlib
import json
import os
import random
import re
import uuid
from collections import Counter
from decimal import Decimal, InvalidOperation
from typing import Any, Dict, List

import numpy as np


PROJECTS = frozenset(("TCGA-KIRC", "TARGET-WT"))
METHODS = frozenset(("Snap Frozen", "Snap-Frozen", "OCT"))
DIAGNOSIS = re.compile(r"\brenal\b\W+\bcell\b\W+\bcarcinoma\b", re.IGNORECASE)
THRESHOLD = Decimal("0.1")


NUMERIC_NOISE_RATIO = 0.05
CATEGORY_MUTATE_PROB = 0.03


def load_original_data(file_path: str) -> List[Dict[str, Any]]:
    """
    Read the original template data in one pass.
    Note: this still loads the entire original db.json into memory,
    but it no longer holds the newly generated 100 GB / 200 GB data in memory.
    """
    with open(file_path, "r", encoding="utf-8") as f:
        data = json.load(f)

    if not isinstance(data, list):
        raise ValueError("The input db.json must be a top-level JSON array (list).")

    return data


def is_uuid_like(s: Any) -> bool:
    if not isinstance(s, str):
        return False
    try:
        uuid.UUID(s)
        return True
    except Exception:
        return False


def collect_field_values(records: List[Dict[str, Any]], key: str) -> List[Any]:
    """
    Collect candidate categorical values for a top-level field, used for the
    low-probability category substitution. Only top-level scalar fields are
    handled here; nested structural fields are left untouched.
    """
    vals = []
    for r in records:
        if key in r and not isinstance(r[key], (dict, list)):
            vals.append(r[key])
    return vals


def build_top_level_category_pool(records: List[Dict[str, Any]]) -> Dict[str, List[Any]]:
    """
    Build a candidate pool for top-level scalar categorical fields.
    """
    pool = {}
    candidate_keys = set()

    for r in records:
        for k, v in r.items():
            if not isinstance(v, (dict, list, int, float, bool)) and v is not None:
                candidate_keys.add(k)

    for k in candidate_keys:
        values = collect_field_values(records, k)
        uniq = list({v for v in values if v is not None})
        if len(uniq) > 1:
            pool[k] = uniq

    return pool


def perturb_numeric_value(key: str, value: Any) -> Any:
    """
    Apply a small perturbation to a numeric field, subject to sensible constraints.
    """
    if not isinstance(value, (int, float)) or isinstance(value, bool):
        return value

    if value is None:
        return value

    scale = max(abs(value) * NUMERIC_NOISE_RATIO, 1.0)
    new_value = value + np.random.normal(0, scale)

    key_lower = key.lower()

    if "percent" in key_lower:
        new_value = min(max(new_value, 0), 100)

    elif key_lower.startswith("days_to_") or key_lower in {"days_to_birth", "days_to_consent"}:
        if key_lower != "days_to_birth":
            new_value = max(new_value, 0)

    elif "age" in key_lower:
        new_value = max(new_value, 0)

    elif "year" in key_lower:
        new_value = round(new_value)
        new_value = min(max(new_value, 1900), 2100)

    elif value >= 0:
        new_value = max(new_value, 0)

    if isinstance(value, int) and not isinstance(value, bool):
        return int(round(new_value))
    else:
        return float(new_value)


def perturb_simple_fields(obj: Any, category_pool: Dict[str, List[Any]]):
    """
    Recursively perturb scalar fields:
    - numeric fields: small perturbation
    - top-level / local scalar string fields: low-probability substitution
    The list/dict structure itself is left unchanged.
    """
    if isinstance(obj, dict):
        for k, v in obj.items():
            if k.endswith("_id"):
                continue

            if isinstance(v, (dict, list)):
                perturb_simple_fields(v, category_pool)
            elif isinstance(v, (int, float)) and not isinstance(v, bool):
                obj[k] = perturb_numeric_value(k, v)
            elif isinstance(v, str):
                if is_uuid_like(v):
                    continue
                if "datetime" in k.lower():
                    continue
                if k in {"submitter_id"}:
                    continue

                if k in category_pool and random.random() < CATEGORY_MUTATE_PROB:
                    candidates = category_pool[k]
                    if len(candidates) > 1:
                        alt = random.choice(candidates)
                        if alt != v:
                            obj[k] = alt

    elif isinstance(obj, list):
        for item in obj:
            perturb_simple_fields(item, category_pool)


def objects(parent, field):
    value = parent.get(field)
    if isinstance(value, dict):
        return (value,)
    if isinstance(value, list):
        return (item for item in value if isinstance(item, dict))
    return ()


def projects(record):
    return {entry.get("project_id") for entry in objects(record, "project")} - {None}


def clone_ids(value, namespace, identifiers):
    if isinstance(value, dict):
        for key, child in value.items():
            if key == "project_id":
                continue
            if key.endswith("_id") and isinstance(child, str) and child:
                if child not in identifiers:
                    identifiers[child] = str(uuid.uuid5(namespace, child))
                value[key] = identifiers[child]
            else:
                clone_ids(child, namespace, identifiers)
    elif isinstance(value, list):
        for element in value:
            clone_ids(element, namespace, identifiers)


def clone_case(template, ordinal, scope, seed, categories):
    record = copy.deepcopy(template)
    namespace = uuid.uuid5(scope, str(ordinal))
    clone_ids(record, namespace, {})
    # Independent template-selection and per-copy mutation streams keep the full
    # and project-only validations aligned when skipped copies are not built.
    random.seed(namespace.int)
    np.random.seed((seed + ordinal) % 2**32)
    perturb_simple_fields(record, categories)
    if projects(record) != projects(template):
        raise ValueError(f"Project altered in generated record {ordinal}")
    if not record.get("case_id") or record.get("case_id") == template.get("case_id"):
        raise ValueError(f"Synthetic case identifier not rebuilt in record {ordinal}")
    return record


def qualifying_aliquots(record):
    if not projects(record) & PROJECTS:
        return
    population_dead = any(entry.get("vital_status") == "Dead" for entry in objects(record, "demographic"))
    diagnosis_dead = any(
        entry.get("vital_status") == "Dead" and DIAGNOSIS.search(str(entry.get("primary_diagnosis") or ""))
        for entry in objects(record, "diagnoses")
    )
    if not (population_dead or diagnosis_dead):
        return
    for sample in objects(record, "samples"):
        if sample.get("sample_type") != "Primary Tumor" or sample.get("preservation_method") not in METHODS:
            continue
        for portion in objects(sample, "portions"):
            for analyte in objects(portion, "analytes"):
                if analyte.get("analyte_type") != "RNA":
                    continue
                for aliquot in objects(analyte, "aliquots"):
                    value = aliquot.get("concentration")
                    if value is None or isinstance(value, bool):
                        continue
                    try:
                        amount = Decimal(str(value))
                    except InvalidOperation:
                        continue
                    if amount.is_finite() and amount > THRESHOLD:
                        yield aliquot.get("aliquot_id"), format(amount.normalize(), "f")


def fingerprint(case_ids):
    return hashlib.sha256(json.dumps(sorted(case_ids), separators=(",", ":")).encode()).hexdigest()


def expand(args):
    original = load_original_data(str(args.input))
    if not original:
        raise ValueError("An empty baseline cannot be expanded")
    categories = build_top_level_category_pool(original)
    categories = {key: sorted(values, key=lambda item: (type(item).__name__, repr(item)))
                  for key, values in categories.items()}
    source_projects = [projects(record) for record in original]
    selection = random.Random(args.seed)
    namespace = uuid.uuid5(uuid.NAMESPACE_URL, f"dcql-biomedical-project-safe/{args.seed}")
    counts = Counter()
    ids = set()
    rows = set()
    first = True

    with args.output.with_suffix(".tmp").open("x", encoding="utf-8") as destination:
        destination.write("[")

        def append(record, is_target):
            nonlocal first
            if not first:
                destination.write(",")
            destination.write(json.dumps(record, ensure_ascii=False, separators=(",", ":")))
            first = False
            counts["written"] += 1
            if is_target:
                counts["eligible_projects"] += 1
                case_id = record["case_id"]
                for aliquot_id, amount in qualifying_aliquots(record):
                    if not aliquot_id:
                        raise ValueError("A qualifying aliquot has no identifier")
                    ids.add(case_id)
                    rows.add((case_id, aliquot_id, amount))

        for record, members in zip(original, source_projects):
            is_target = bool(members & PROJECTS)
            if is_target or not args.project_only:
                append(record, is_target)
        for ordinal in range((args.factor - 1) * len(original)):
            index = selection.randrange(len(original))
            is_target = bool(source_projects[index] & PROJECTS)
            if is_target:
                counts["synthetic_target_projects"] += 1
            if is_target or not args.project_only:
                copy_ = clone_case(original[index], ordinal, namespace, args.seed, categories)
                append(copy_, is_target)
            if ordinal and ordinal % 50000 == 0:
                print(f"{args.factor}x: selected {ordinal:,} synthetic templates", flush=True)
        destination.write("]")
        destination.flush()
        os.fsync(destination.fileno())
    args.output.with_suffix(".tmp").replace(args.output)

    result = {"factor": args.factor, "seed": args.seed, "intended_full_size": len(original) * args.factor,
              "written_cases": counts["written"], "project_only": args.project_only,
              "eligible_projects": counts["eligible_projects"],
              "synthetic_target_projects": counts["synthetic_target_projects"],
              "result_cases": len(ids), "result_aliquots": len(rows), "case_sha256": fingerprint(ids)}
    args.reference.write_text(json.dumps({**result, "case_ids": sorted(ids)}, indent=2) + "\n")
