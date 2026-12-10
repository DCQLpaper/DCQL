# MongoDB performance benchmark

`1_convert.py` converts the biomedical cohort and organic-polymer inputs to
nested documents. `2_load.py` imports the documents and builds the indexes.
The [complete-result runner](../6.5.3-full_retrieval/README.md) reads the matching
cursor to exhaustion and measures the elapsed client time.

Select the workload from the [MQL query corpus](../../6.3-Syntactic%20Conciseness/03-MQL/).
From the performance directory:

```bash
python 6.5.3-full_retrieval/benchmark_full_retrieval.py mongodb --database dcql_bio_50x --query "../6.3-Syntactic Conciseness/03-MQL/biomedical/T3.js" --workload biomedical_t3 --scale 50
```

Use `MONGO_URI` to configure the connection. For organic-polymer T2/T3 select
the corresponding query under `6.3-Syntactic Conciseness/03-MQL/organic-polymer` and the
appropriate MongoDB scale database. The batch-size option controls how many
documents are transferred per batch. The benchmark averages executions 3–10
after two warm-up executions.
