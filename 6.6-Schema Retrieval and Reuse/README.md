# Schema retrieval and reuse benchmark (§6.6)

This benchmark uses 60 NMDMS schema templates, with 30 from the stainless-steel domain and 30 from the organic-polymer domain. Each system uses the same experiment IDs.

The [workload table](workloads.csv) lists 10 tasks and their expected template IDs. DCQL and PostgreSQL have queries for all 10 tasks. CEDAR has equivalent field-name queries for SS-1, SS-2, OP-1, and OP-2. The remaining tasks test declared types, exact paths, or fields declared together within a nested group.

Figure 12(a) lists PostgreSQL and DCQL for the ten-task comparison. Figure 12(b) lists CEDAR, PostgreSQL, and DCQL for the four common tasks.

## Data and mappings

See the [English reference](english-reference.md) for the task and field glosses, the English titles of the 60 templates, and the complete target requirements.

- [DCM definitions](data/nmdms_templates.json) use named DCM types. Use the `fields` definition for each schema when creating the NMDMS test library.
- [Template ID map](data/template_manifest.csv) connects DCM experiment IDs to PostgreSQL IDs and CEDAR schema identifiers. CEDAR assigns artifact IRIs during import. The import script saves those IRIs locally for result verification.
- [PostgreSQL load script](baselines/PostgreSQL/load.sql) stores JSON Schema 2020-12 as JSONB. Containers map to objects, repeated structures to arrays, and numeric fields to `number`.
- [CEDAR templates](baselines/CEDAR/templates/) use native CEDAR JSON. Containers map to elements and repeatable structures to repeated fields or elements. The search queries use double-quoted internal field names to retrieve the verified ID sets.

## Load and check

Run commands from this directory. The PostgreSQL experiment uses PostgreSQL 18.6 and PostgreSQL's native `JSON_EXISTS`. Create a dedicated empty database for the 60-schema snapshot. Use the standard PostgreSQL client environment for connection settings.

```sh
createdb dcql_rq4_bench
psql -d dcql_rq4_bench -f baselines/PostgreSQL/load.sql
PGDATABASE=dcql_rq4_bench python scripts/verify_retrieval.py --postgres
```

In CEDAR, create a private test folder, set `CEDAR_API_KEY` in your environment, and supply your API base URL and folder ID.

```sh
python scripts/import_cedar.py --api "$CEDAR_API" --folder-id "$CEDAR_FOLDER_ID"
python scripts/verify_retrieval.py --cedar-state .run/cedar_ids.json
```

For DCQL, use the [DCQL query files](queries/DCQL/) in NMDMS and export the returned experiment IDs as a CSV with columns `task,template_id`. Check the exported IDs with `python scripts/verify_retrieval.py --dcql-results PATH_TO_CSV`. Use the template ID map when the deployment assigns its own IDs.

To check the [archived result sets](6.6.1-results/retrieval_validation.csv) against the workload table, run `python scripts/verify_retrieval.py`. The table contains the ten DCQL, ten PostgreSQL and four CEDAR results. The authors reported the [observed DCQL template IDs](6.6.1-results/DCQL/retrieval.csv) from NMDMS. Each live verification command saves its output under `.run/`. Use `--output` to choose another file.

## Latency

The [latency results and reproduction commands](6.6.1-results/latency/README.md) measure server-side time until the complete set of matching template IDs is ready. The comparison covers ten tasks for DCQL and PostgreSQL, and also compares CEDAR on the four tasks shared by all three systems. The timed CEDAR component is its OpenSearch retrieval backend.

## Schema reuse

The [reuse evaluation](6.6.2-reuse/) scores the NMDMS candidates against the ten complete target schemas using unit-cost tree edit distance. It includes the target definitions, per-candidate edit mappings, a per-task summary, and the scoring script.

## Rebuild and remeasure

The prebuilt native libraries can be rebuilt from the DCM snapshot. The CEDAR converter uses CEDAR Model TypeScript Library 1.0.25.

```sh
mkdir -p .run
python scripts/build_postgresql.py data/nmdms_templates.json .run/postgresql
npm install
node scripts/build_cedar.mjs data/nmdms_templates.json .run/cedar
python scripts/measure_conciseness.py
```

The [conciseness detail](6.6.1-results/conciseness_by_query.csv) and [summary](6.6.1-results/conciseness_summary.csv) use the article's original measurement functions. CEDAR Boolean words are operators. The shared tokenizer counts a SQL JSONPath string as one operand for Halstead effort.
