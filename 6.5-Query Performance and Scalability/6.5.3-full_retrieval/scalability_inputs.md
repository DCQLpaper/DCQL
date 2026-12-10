# Figure 11 scalability inputs and configuration

The [machine-readable configuration](scalability_config.json) records the baseline inputs, scale factors, and engine settings for the experiments reported in Figure 11. The [result table](../results/scalability_fig11.csv) gives warm-cache means for the four workloads. Record the actual loaded counts and commands when reproducing an experiment.

## Data and scale factors

The two biomedical workloads share a database and its indexes at each scale. The two organic-polymer workloads share a separate database and its indexes at each scale. See the [dataset sources](../../6.2.2-Data/README.md) and the baseline SHA-256 hashes in the machine-readable configuration. Save the original exports under the English filenames below before checking the hashes.

| Domain | Baseline source file | Records at 1× |
|---|---|---:|
| Biomedical | Merged cases `db.json` | 50,270 |
| Organic polymer | Polyamide `polyamide.json` | 1,093 |
| Organic polymer | Processing records `processing.json` | 128 |
| Organic polymer | PA6T `pa6t.json` | 31,895 |

| Scale | Biomedical cases | Polyamide | Processing | PA6T (when loaded) |
|---:|---:|---:|---:|---:|
| 1× | 50,270 | 1,093 | 128 | 31,895 |
| 5× | 251,350 | 5,465 | 640 | 159,475 |
| 10× | 502,700 | 10,930 | 1,280 | 318,950 |
| 50× | 2,513,500 | 54,650 | 6,400 | 1,594,750 |
| 100× | 5,027,000 | 109,300 | 12,800 | 3,189,500 |
| 500× | 25,135,000 | 546,500 | 64,000 | 15,947,500 |
| 1000× | 50,270,000 | 1,093,000 | 128,000 | 31,895,000 |

The expected counts are the baseline counts multiplied by the scale factor. Check the relationships in the source data before preparing the normalized `materials.json` and `processing.json` inputs. Each material has a unique `material_id`. Each processing record has a unique `processing_id` and refers to its material through `material_id`. When a processing record supplies `sample_id`, the sample must belong to the same material. Include PA6T records when the selected dataset uses them.

Run these examples from the repository root. Set `SCALE` for each run and use a separate output directory. The reference seed is 42.

```bash
SCALE=50
python "6.5-Query Performance and Scalability/6.5.3-expand_data/expand.py" biomedical \
  --cases /path/to/db.json --factor "$SCALE" --seed 42 \
  --output "runs/biomedical_${SCALE}x"

python "6.5-Query Performance and Scalability/6.5.3-expand_data/expand.py" polymer \
  --materials /path/to/materials.json --processing /path/to/processing.json \
  --factor "$SCALE" --seed 42 --output "runs/polymer_${SCALE}x"
```

Add `--pa6t /path/to/pa6t.json` to the polymer command when loading PA6T. Biomedical expansion preserves `project_id`. Polymer expansion rewrites the linked IDs together. Both commands write `input_manifest.json` with input hashes and record counts before and after expansion.

Follow the [engine-specific loading instructions](../README.md#run-the-experiment) to convert the output for the selected scale. SQL and OQL use relational tables. BaseX uses XML. The three document engines use their respective JSON mappings. Check the fields, types, and relationship keys used by the queries after conversion. Create the indexes in a dedicated instance or database and record the loaded counts, index or database names, and engine version.

In the biomedical T3 verification, the complete 1× and 5× datasets returned 3 and 13 cases, respectively. The 50× pagination check used 59,199 records from the target project and returned 122 cases. The planned size of the complete 50× dataset is 2,513,500 cases.

## Verification and timing

See the [performance environment](../README.md#environment) for dependencies and the reported test environment. Before timing, check the returned IDs, projected values, and result granularity for each engine and workload. Run each workload ten times with a warm cache, consume the complete result each time, and report the arithmetic mean of runs 3–10 in milliseconds. Elasticsearch page size and MongoDB batch size control the size of each transfer.

| Query language | Entry point | Timing interval |
|---|---|---|
| SQL | [PostgreSQL benchmark](../01-SQL-PostgreSQL/README.md) | Client query execution and `fetchall()` |
| OQL | [Hibernate Maven benchmark](../02-OQL-Hibernate/README.md) | Client call to `getResultList()` through receipt of the complete result |
| MQL | [MongoDB complete-result runner](README.md#dcql-and-mql) | Client query submission through full cursor consumption |
| N1QL | [Couchbase benchmark](../04-N1QL-Couchbase/README.md) | Query service `execution_time`, read after the client consumes the result |
| XQuery | [BaseX benchmark](../05-XQuery-BaseX/README.md) | Execution time of the test expression reported by BaseX |
| DCQL | [Elasticsearch complete-result runner](README.md#dcql-and-mql) | Client creation of the point-in-time context through decoding the last response page |

These examples use the 50× biomedical inputs. Use the index or database loaded for the run, and select a matching workload and query file. The runners read connection settings from environment variables.

```bash
python "6.5-Query Performance and Scalability/6.5.3-full_retrieval/benchmark_full_retrieval.py" elasticsearch \
  --index cases_50x --query "6.5-Query Performance and Scalability/6.5.3-full_retrieval/biomedical_t3.es.json" \
  --workload biomedical_t3 --scale 50 --page-size 50 --runs 10 --warmup 2
python "6.5-Query Performance and Scalability/6.5.3-full_retrieval/benchmark_full_retrieval.py" mongodb \
  --database dcql_bio_50x --query "6.3-Syntactic Conciseness/03-MQL/biomedical/T3.js" \
  --workload biomedical_t3 --scale 50 --batch-size 500 --runs 10 --warmup 2

(cd "6.5-Query Performance and Scalability/02-OQL-Hibernate" && mvn -q spring-boot:run \
  "-Dspring-boot.run.jvmArguments=-Dbenchmark.case=biomedical/T3.jpql -Dbenchmark.runs=10 -Dbenchmark.warmup=2")
(cd "6.5-Query Performance and Scalability/01-SQL-PostgreSQL" && \
  PG_DATABASE=clinical_50x RUNS=10 WARMUP=2 python 3_benchmark.py \
    --dataset biomedical --report runs/biomedical_50x/timing.txt)
(cd "6.5-Query Performance and Scalability/04-N1QL-Couchbase" && \
  CB_BUCKET=dcql_50x RUNS=10 WARMUP=2 SLEEP_SECONDS=0 TRIM_FAST_RATIO=0 \
  TRIM_SLOW_RATIO=0 TIMEOUT_SECONDS=500 python 3_benchmark.py)
(cd "6.5-Query Performance and Scalability/05-XQuery-BaseX" && \
  BASEX=/path/to/basex BASEX_BENCH_WORK_DIR=/path/to/run \
  RUNS=10 WARMUP=2 bash 3_benchmark.sh)
```

Generate the DCQL organic-polymer T3 query and index mapping with the [linked-data preparation script](../07-DCQL-NMDMS/README.md#organic-polymer-t3). The Elasticsearch and MongoDB runners accept `--expected-jsonl` for checking the complete projection before timing and `--expect-rows` for checking the record count on each run.
