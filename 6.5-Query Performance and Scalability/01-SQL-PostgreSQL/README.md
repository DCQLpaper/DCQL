# SQL (PostgreSQL) — §6.5 performance baseline

PostgreSQL 14 baseline for the §6.5 latency experiment. Two domains are loaded
into one database: the **biomedical** TCGA data as a 3NF `clinical` schema of 16
tables, and the **organic-polymer** data as 5 denormalised tables in `public`.
The T2/T3 query latencies are then measured.

## Scripts (run in order)

| # | Script | What it does |
|---|--------|--------------|
| 1 | `1_convert.py` | Raw data → relational CSV tables. Streams the TCGA clinical JSON into the 16 biomedical tables (`./csv_exports/`), and mirrors `../../6.3-Syntactic Conciseness/_polymer_conversion/to_relational.py` to emit the 5 polymer tables (`./csv_exports_polymer/`). |
| 2 | `2_load.py` | Creates the schema and imports the converted tables. Builds the `clinical` 16-table schema (+FKs, indexes) and loads its CSVs via `COPY`; also creates and loads the 5 `public` polymer tables. Drops/recreates the `clinical` schema first (folded-in `cleanup_db()`). |
| 3 | `3_benchmark.py` | Runs and times the T2/T3 queries. Loads the four query texts from `../../6.3-Syntactic Conciseness/01-SQL/{biomedical,organic-polymer}/{T2,T3}.sql`, reports client elapsed time around execute and fetch. The default runs ten executions and discards the first two. The loader configures indexes and the runner adjusts planner cost parameters. Writes `performance_result.txt`. |

## Credentials & config

Connection settings are read from environment variables (no hardcoded password):

```bash
export PG_PASSWORD=...        # required
export PG_DATABASE=clinical_db   # optional, defaults shown
export PG_USER=sal
export PG_HOST=localhost
export PG_PORT=5432
```

## Run

From this directory, choose the input for the scale you want to measure. Run the loader against a dedicated benchmark database. `--dataset` accepts `all` (the default), `biomedical`, and `organic-polymer` in all three scripts. Use a separate CSV and report directory for each scale.

```bash
python 1_convert.py --dataset biomedical --biomedical-json /path/to/db.json --biomedical-output runs/biomedical/csv
python 2_load.py --dataset biomedical --biomedical-csv-dir runs/biomedical/csv
python 3_benchmark.py --dataset biomedical --report runs/biomedical/timing.txt
```

The biomedical converter accepts JSON or JSON.gz. The checkpoint lives alongside the output CSVs. Resume an interrupted conversion with the same input and output arguments. Choose a fresh output directory for a different input or a completed run.

For organic polymer, use the prepared English-key JSON files `materials_library_en.json` and `processing_logs_en.json`, with `pa6t_library_en.json` if the workload uses PA6T data. Prepare them using the [polymer conversion instructions](../../6.3-Syntactic%20Conciseness/_polymer_conversion/README.md).

```bash
python 1_convert.py --dataset organic-polymer --polymer-source-dir /path/to/prepared-polymer --polymer-output runs/polymer/csv
python 2_load.py --dataset organic-polymer --polymer-csv-dir runs/polymer/csv
python 3_benchmark.py --dataset organic-polymer --report runs/polymer/timing.txt
```

`RUNS` sets the total executions and `WARMUP` sets the number of initial executions to discard (defaults 10 and 2).
