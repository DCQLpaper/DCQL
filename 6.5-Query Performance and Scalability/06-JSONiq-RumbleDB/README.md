# JSONiq / RumbleDB performance benchmark

Times the T2/T3 queries (biomedical + organic-polymer) on
[RumbleDB](https://rumbledb.org/) over the full §6.5 performance datasets. RumbleDB reads
JSON documents directly via `json-doc(...)`, so there is no separate database-load step;
"loading" just stages the converted JSON files where the queries expect them.

## Files

- **1_convert.py** — Builds the JSON documents RumbleDB queries, from the raw data at the
  repo root. Biomedical: merges full `clinical.cohort.json` + `biospecimen.cohort.json` by
  `case_id` into one `cases.json` collection. Polymer: translates `DCQL/oql/{polyamide,processing,pa6t}.json`
  into `materials_library.json`, `processing_logs.json`, `pa6t_library.json`. Mirrors the
  conciseness conversion pipeline; writes to `./data/`.
- **2_load.sh** — Stages the `./data/*.json` documents into a working directory (`./work/`)
  so the queries' bare relative `json-doc("cases.json")` etc. paths resolve. (No real DB load.)
- **3_benchmark.sh** — Copies each of the four query statements into the working directory
  beside its relative input files. Times the full RumbleDB command process, including startup.
  The default runs ten executions, discards the first two and reports the mean and sample
  standard deviation of the remaining eight.

## Run order

```bash
python3 1_convert.py        # raw data -> ./data/*.json
bash 2_load.sh              # stage ./data -> ./work
bash 3_benchmark.sh         # time the four queries (warm cache)
```

Place `rumbledb-1.22.0-standalone.jar` in this folder (or set `JAR=...`). `RUNS` sets the total and `WARMUP` the initial discarded runs. The optional
`DO_COLD=1` probe clears the OS page cache and times one new command process. It requires
`sudo` and is reported separately from the historical cold-cache figures.
