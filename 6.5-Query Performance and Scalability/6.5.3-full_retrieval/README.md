# Complete-result scalability benchmarks

Use [the domain input configuration](scalability_inputs.md) to prepare and record
each scale. Public means are in [the Figure 11 table](../results/scalability_fig11.csv).

## DCQL and MQL

`benchmark_full_retrieval.py` times the complete results for Elasticsearch
and MongoDB. Choose the workload, scale, and corresponding index or database.
The default schedule is 10 executions with executions 3–10 averaged. For DCQL,
the `elasticsearch` runner replays the translated read-side retrieval requests
independently when the proprietary NMDMS backend is unavailable (see
[07-DCQL-NMDMS/README.md](../07-DCQL-NMDMS/README.md)).

```bash
python benchmark_full_retrieval.py elasticsearch --index cases_50x --query biomedical_t3.es.json --workload biomedical_t3 --scale 50
python benchmark_full_retrieval.py mongodb --database dcql_bio_50x --query "../../6.3-Syntactic Conciseness/03-MQL/biomedical/T3.js" --workload biomedical_t3 --scale 50
```

The Elasticsearch interval starts before opening the point-in-time view and
ends after reading the final page. The MongoDB interval runs through complete
cursor consumption. The `--page-size` and `--batch-size` flags control
individual transfers. Configure the connection with `ES_URL` and `MONGO_URI`,
respectively. Elasticsearch basic authentication uses `ES_USERNAME` and `ES_PASSWORD`.

For verification, `--expected-jsonl` compares the complete projection outside the
timed runs. `--expect-rows` checks the expected row count on every run. Results
are emitted as a JSON summary.

## OQL and other baselines

Use the [Hibernate Maven benchmark](../02-OQL-Hibernate/README.md) for OQL,
and the [engine-specific entry points](../README.md) for SQL, N1QL, and XQuery.
The [scalability configuration](scalability_config.json) lists the replay
parameters. Keep the effective query, returned counts, and timing boundary
with the run record for each engine and workload.
