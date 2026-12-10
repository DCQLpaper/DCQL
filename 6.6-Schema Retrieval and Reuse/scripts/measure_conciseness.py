import argparse
import csv
from pathlib import Path
import runpy


LANGUAGES = {
    "DCQL": ("dcql", "DCQL"),
    "PostgreSQL": ("sql", "SQL"),
    "CEDAR": ("txt", "CEDAR"),
}
TASKS = tuple(f"{domain}-{index}" for domain in ("SS", "OP") for index in range(1, 6))
COMMON = ("SS-1", "SS-2", "OP-1", "OP-2")
STRUCTURE = tuple(task for task in TASKS if task not in COMMON)
COHORTS = {
    "all_10": (TASKS, ("DCQL", "PostgreSQL")),
    "common_4": (COMMON, ("DCQL", "PostgreSQL", "CEDAR")),
    "structure_6": (STRUCTURE, ("DCQL", "PostgreSQL")),
}


def write_csv(path, rows):
    with path.open("w", encoding="utf-8-sig", newline="") as output:
        writer = csv.DictWriter(output, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)


def main():
    parser = argparse.ArgumentParser(description="Measure the frozen schema-retrieval query files.")
    root = Path(__file__).resolve().parents[1]
    metric_source = root.parent / "6.3-Syntactic Conciseness" / "metrics" / "measure.py"
    parser.add_argument("--queries", type=Path, default=root / "queries")
    parser.add_argument("--output", type=Path, default=root / ".run")
    args = parser.parse_args()
    metrics = runpy.run_path(str(metric_source))
    metrics["KW"]["CEDAR"] = set("and or not".split())

    measured = {}
    for language, (extension, dialect) in LANGUAGES.items():
        tasks = COMMON if language == "CEDAR" else TASKS
        folder = args.queries / language
        actual_tasks = {file.stem for file in folder.glob(f"*.{extension}")}
        if actual_tasks != set(tasks):
            raise ValueError(f"{language}: query file set differs from workload")
        for task in tasks:
            path = folder / f"{task}.{extension}"
            text = path.read_text(encoding="utf-8-sig")
            operators, operands = metrics["classify"](list(metrics["tokenize"](text, dialect)), dialect)
            punctuation, characters = metrics["char_noise"](text, dialect)
            if not characters or not operators or not operands:
                raise ValueError(f"{path}: missing tokens or non-whitespace characters")
            measured[task, language] = {
                "task": task,
                "language": language,
                "file": path.relative_to(args.queries).as_posix(),
                "loc": metrics["loc"](text, dialect),
                "punctuation_chars": punctuation,
                "non_whitespace_chars": characters,
                "syntactic_noise": round(punctuation / characters, 4),
                "operators_distinct": len(set(operators)),
                "operands_distinct": len(set(operands)),
                "operators_total": len(operators),
                "operands_total": len(operands),
                "halstead_effort": metrics["halstead"](operators, operands),
            }

    details = []
    for task in TASKS:
        for language in LANGUAGES:
            if (task, language) in measured:
                row = measured[task, language]
                details.append({**row, "halstead_effort": round(row["halstead_effort"], 1)})

    summary = []
    for group, (tasks, languages) in COHORTS.items():
        for language in languages:
            rows = [measured[task, language] for task in tasks]
            loc = sum(row["loc"] for row in rows)
            punctuation = sum(row["punctuation_chars"] for row in rows)
            characters = sum(row["non_whitespace_chars"] for row in rows)
            summary.append({
                "workload": group,
                "language": language,
                "tasks": len(tasks),
                "loc_total": loc,
                "punctuation_chars": punctuation,
                "non_whitespace_chars": characters,
                "syntactic_noise": round(punctuation / characters, 4),
                "halstead_effort_total": round(sum(row["halstead_effort"] for row in rows), 1),
            })

    args.output.mkdir(parents=True, exist_ok=True)
    write_csv(args.output / "conciseness_by_query.csv", details)
    write_csv(args.output / "conciseness_summary.csv", summary)
    for row in summary:
        print(f'{row["workload"]:12} {row["language"]:10} LOC={row["loc_total"]:2} '
              f'noise={row["syntactic_noise"]:7.2%} effort={row["halstead_effort_total"]:8.1f}')


if __name__ == "__main__":
    main()
