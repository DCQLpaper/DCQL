# DCQL Performance and Scalability (§6.5)

[Figure 10](results/latency_fig10.csv) reports cold- and warm-cache latency.
[Figure 11](results/scalability_fig11.csv) reports warm-cache latency from 1× to
1000× for biomedical T2/T3 and organic-polymer T2/T3. The scalability benchmark
retrieves the complete query result.

## Run the experiment

1. Prepare the input JSON using [the dataset sources](../6.2.2-Data/README.md) and
   [input configuration](6.5.3-full_retrieval/scalability_inputs.md).
2. Generate each scaled input with [the domain expansion script](6.5.3-expand_data/).
   Both workloads in a domain share the same scale database and indexes.
3. Use the engine folder below to convert and load the data, then follow the
   linked timing instructions. Run 10 warm-cache repetitions and average runs
   3–10. Check returned IDs and projected fields before collecting timings.

| Language | Data preparation and timing |
|---|---|
| SQL | [PostgreSQL relational tables, indexes, and timing](01-SQL-PostgreSQL/) |
| OQL | [Hibernate with PostgreSQL and the Maven benchmark](02-OQL-Hibernate/) |
| MQL | [MongoDB documents, indexes, and timing](03-MQL-MongoDB/) |
| N1QL | [Couchbase documents, indexes, and timing](04-N1QL-Couchbase/) |
| XQuery | [BaseX data, indexes, and timing](05-XQuery-BaseX/) |
| JSONiq | [RumbleDB data preparation and timing](06-JSONiq-RumbleDB/) |
| DCQL | [NMDMS read-side index mapping, loaders, and standalone replay scripts](07-DCQL-NMDMS/) |

*Note on DCQL artifacts:* In our evaluation, DCQL queries execute through the NMDMS execution layer (Section 5), which translates declarative statements into native queries over NMDMS's read-side search index (backed by Elasticsearch). Because the production NMDMS backend is not currently open-sourced, `07-DCQL-NMDMS/` and `6.5.3-full_retrieval/` provide the translated Elasticsearch mappings and standalone replay scripts for independent reproduction of the underlying retrieval layer (see [07-DCQL-NMDMS/README.md](07-DCQL-NMDMS/README.md)).

Use the [complete-result runners](6.5.3-full_retrieval/README.md) for DCQL, MQL,
and OQL. Each benchmark dataset should be loaded into a dedicated instance.
The [scalability configuration](6.5.3-full_retrieval/scalability_config.json) records the
inputs and benchmark settings for the Figure 11 follow-up runs. Keep actual
loaded counts and effective settings with the run record.

## Environment

The paper reports a common Ubuntu 22.04.5 benchmark VM with 16 vCPUs and
125 GB RAM. On Linux, create the benchmark Python environment with `conda env create -f environment.yml`. For the SQL and Hibernate Python entry points alone, install `ijson` and `psycopg2-binary` in a Python 3.10+ environment.
The OQL project uses JDK 17+ and Maven.

| Engine | Version reported in the paper |
|---|---|
| PostgreSQL (SQL and Hibernate backend) | 14.2 |
| MongoDB (MQL) | 8.2.6 |
| Couchbase (N1QL) | 7.0.3 |
| BaseX (XQuery) | 10.7 |
| RumbleDB (JSONiq) | 1.22.0 |
| NMDMS (DCQL) | This study |

## Reporting

The [result files](results/) describe the reported metrics and files. Complete-result
timing consumes all pages or cursor batches. Page and batch sizes control the size
of each transfer. Engine-specific statistics and the Elasticsearch `took` metric
can be recorded separately from client retrieval time.
