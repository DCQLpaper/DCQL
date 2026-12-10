# Hibernate query benchmark

Biomedical T2/T3 run JPQL over Hibernate's mapped entities. Organic-polymer
T2/T3 use relational SQL through Hibernate. `1_convert.py` prepares the input
CSV files and `2_load.py` loads a dedicated PostgreSQL benchmark database.

## Convert and load

Run the commands from this directory. Set `PG_HOST`, `PG_PORT`, `PG_DATABASE`, `PG_USER`, and `PG_PASSWORD` for a dedicated PostgreSQL benchmark database. The loader and Maven project read the same connection variables. The Spring datasource settings can also be overridden through the standard Spring environment variables.

For biomedical data, pass the merged TCGA case JSON for the desired scale.

```bash
python 1_convert.py --dataset biomedical --biomedical-json /path/to/db.json --output runs/biomedical/csv
python 2_load.py --dataset biomedical --csv-dir runs/biomedical/csv
```

For organic polymer, pass the material and processing JSON files. Supply `--pa6t-json /path/to/pa6t.json` when the data for the workload include PA6T records.

```bash
python 1_convert.py --dataset organic-polymer --materials-json /path/to/polyamide.json \
  --processing-json /path/to/processing.json --output runs/polymer/csv
python 2_load.py --dataset organic-polymer --csv-dir runs/polymer/csv
```

The default `--dataset all` processes both domains. Pass the inputs for both domains and use the same CSV directory in conversion and loading. Use a separate directory and database for each scale.

## Run the benchmark

The runnable benchmark is the Maven project in this directory. The runner
measures the client interval around `getResultList()`, which returns the complete
query result. There are ten executions by default, with the first two discarded.

```bash
mvn -q spring-boot:run "-Dspring-boot.run.jvmArguments=-Dbenchmark.case=biomedical/T3.jpql -Dqueries.dir=\"/path/DCQL_Github/6.3-Syntactic Conciseness/02-OQL\""
```

Pass
`-Dbenchmark.expectedRows=N` to check the return count for the selected workload.
Pass `-Dbenchmark.expectedTsv=/path/to/rows.tsv` to check the expected projection
before timing. The TSV follows query-column order, one row per line.

| Workload | Value of `benchmark.case` |
|---|---|
| Biomedical T2 | `biomedical/T2.jpql` |
| Biomedical T3 | `biomedical/T3.jpql` |
| Organic-polymer T2 | `organic-polymer/T2.sql` |
| Organic-polymer T3 | `organic-polymer/T3.sql` |
