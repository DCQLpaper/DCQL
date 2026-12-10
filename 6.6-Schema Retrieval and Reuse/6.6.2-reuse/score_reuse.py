"""Score the DCM templates returned by the ten NMDMS retrieval tasks."""

import argparse
import csv
import json
from collections import Counter
from dataclasses import dataclass, field
from pathlib import Path
from statistics import median

from apted import APTED, Config

REUSE = Path(__file__).resolve().parent
BENCHMARK = REUSE.parent
ORDER_KEYS = {"Container": "_ord", "Table": "_head", "Generator": "_opt"}


@dataclass(eq=False)
class Node:
    name: tuple
    path: tuple
    children: list = field(default_factory=list)


def canonical_unit(value):
    unit = "".join(str(value).translate(str.maketrans({"µ": "μ"})).split()).replace("°C", "℃")
    return {"wt%": "wt.%", "Mpa": "MPa"}.get(unit, unit)


def declaration_node(label, declaration, parent):
    kind, required, misc = declaration["type"], declaration["r"], declaration["misc"]
    path = parent + (label,)
    details = ()
    if kind in {"Number", "Range"}:
        details = (canonical_unit(misc.get("unit", "")),)
    if kind == "Choice":
        details = tuple(
            tuple(sorted(json.dumps(value, ensure_ascii=False, sort_keys=True) for value in misc.get(key, [])))
            for key in ("grp", "opt")
        )
    if kind in {"File", "Image"}:
        details = (bool(misc.get("multi", False)),)
    node = Node((label, kind, required, *details), path)
    if kind in ORDER_KEYS:
        node.children = group_nodes(misc, ORDER_KEYS[kind], path)
    if kind == "Array":
        node.children = [declaration_node("[]", misc, path)]
    return node


def group_nodes(group, order, path=()):
    fields = group[order]
    if len(fields) != len(set(fields)):
        raise ValueError(f"Repeated sibling declaration in {path}.")
    return [declaration_node(label, group[label], path) for label in sorted(fields)]


def schema_tree(template):
    return Node(("<root>",), (), group_nodes(template["fields"]["content"], "_ord"))


def record(node):
    return None if node is None else {"path": list(node.path), "label": list(node.name)}


def edits(source, target):
    apted = APTED(source, target, Config())
    distance = apted.compute_edit_distance()
    mapping = apted.compute_edit_mapping()
    if (source, target) not in mapping:
        raise ValueError("The edit mapping must preserve the common root.")
    operations = []
    for old, new in mapping:
        if old is None:
            action = "insert"
        elif new is None:
            action = "delete"
        elif old.name != new.name:
            action = "relabel"
        else:
            continue
        operations.append({"operation": action, "candidate": record(old), "target": record(new)})
    if len(operations) != distance:
        raise ValueError("The edit mapping and tree edit distance disagree.")
    return distance, operations


def write_csv(path, rows, columns):
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=columns, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def read_matches(path, corpus, tasks):
    matches = {task: [] for task in tasks}
    with path.open(encoding="utf-8-sig", newline="") as stream:
        for row in csv.DictReader(stream):
            task, template_id = row["task"], row["template_id"]
            if task not in matches or template_id not in corpus:
                raise ValueError(f"Unknown task or template ID: {task}, {template_id}.")
            if template_id in matches[task]:
                raise ValueError(f"Repeated template ID in {task}: {template_id}.")
            matches[task].append(template_id)
    return matches


def score(output_dir):
    snapshot = json.loads((BENCHMARK / "data/nmdms_templates.json").read_bytes())
    corpus = {row["template_id"]: row for row in snapshot}
    with (BENCHMARK / "workloads.csv").open(encoding="utf-8-sig", newline="") as stream:
        tasks = [row["task"] for row in csv.DictReader(stream)]
    matches = read_matches(BENCHMARK / "6.6.1-results/DCQL/retrieval.csv", corpus, tasks)
    details, summary, mappings = [], [], {}
    for task, ids in matches.items():
        target = schema_tree(json.loads((REUSE / "targets" / f"{task}.json").read_bytes()))
        mappings[task] = {}
        distances = {}
        for template_id in ids:
            distance, mapping = edits(schema_tree(corpus[template_id]), target)
            distances[template_id] = distance
            mappings[task][template_id] = mapping
            counts = Counter(edit["operation"] for edit in mapping)
            details.append({
                "task": task, "candidate_id": template_id, "insertions": counts["insert"],
                "deletions": counts["delete"], "relabels": counts["relabel"],
                "tree_edit_distance": distance,
            })
        best = min(distances.values(), default=None)
        summary.append({
            "task": task, "candidates": len(ids),
            "best_ids": " ".join(key for key, distance in distances.items() if distance == best),
            "min_distance": best, "median_distance": median(distances.values()) if distances else None,
        })
    output_dir.mkdir(parents=True, exist_ok=True)
    write_csv(output_dir / "results_by_candidate.csv", details,
              ("task", "candidate_id", "insertions", "deletions", "relabels", "tree_edit_distance"))
    write_csv(output_dir / "results_by_task.csv", summary,
              ("task", "candidates", "best_ids", "min_distance", "median_distance"))
    (output_dir / "edit_mappings.json").write_bytes((json.dumps(mappings, ensure_ascii=False, indent=2) + "\n").encode("utf-8"))
    print(f"Scored {len(details)} candidate–task pairs across {len(tasks)} tasks.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=BENCHMARK / ".run" / "reuse")
    try:
        score(parser.parse_args().output)
    except (OSError, ValueError) as error:
        parser.exit(1, f"{error}\n")
