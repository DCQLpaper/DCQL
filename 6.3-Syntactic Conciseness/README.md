# §6.3 Syntactic Conciseness — Query Corpus, Converters, Metrics

Materials behind the syntactic-conciseness study in §6.3 (Figure 6): the query
statements of all 7 languages over the 16 workloads, the data converters that ground
those queries in real storage structures, and the measurement script that produces the
LOC / syntactic-noise / Halstead numbers.

## 1. Query corpus — `‹NN›-‹LANGUAGE›/‹domain›/‹task›.‹ext›`

```
6.3-Syntactic Conciseness/<NN>-<LANGUAGE>/<domain>/<task>.<ext>
```
- **Language directories in Figure 6 order** — [`01-SQL/`](01-SQL/), [`02-OQL/`](02-OQL/), [`03-MQL/`](03-MQL/), [`04-N1QL/`](04-N1QL/), [`05-XQuery/`](05-XQuery/), [`06-JSONiq/`](06-JSONiq/), [`07-DCQL/`](07-DCQL/)
- **4 domains**: `biomedical  stainless-steel  organic-polymer  high-energy-physics`
- **16 workloads** (4 per domain, matching Appendix Table A.1). Task file names per domain:
  biomedical `T1 T2 T3 T4`; stainless-steel `T1-1 T1-2 T3 T4`; organic-polymer `T1 T2 T3 T4`;
  high-energy-physics `T2 T3-1 T3-2 T4`.
- 7 × 16 = **112 query files**. Extensions: `DCQL.dcql`, `SQL.sql`, `OQL.jpql`
  (organic-polymer T2/T3 are `.sql`, run as native SQL through Hibernate), `MQL.js`,
  `N1QL.n1ql`, `XQuery.xq`, `JSONiq.jq`.

These paths contain the current executable examples. The measurement table under
`metrics/` supplies the exact numeric inputs for Figure 6. The
[public DCQL grammar](../DCQL.g4) and [conditional-path fixtures](../4.3-tests/r3-2/) document the
query syntax. The performance folders document the timed requests and execution paths.

In the current syntax, data queries use `FROM <schema>`. Schema and data
modification statements identify the target with `SCHEMA`. Load each task's
prepared input under the named schema. For organic-polymer T2, load the processing
records. For T3, load the material records with their associated processing data.

### High-energy physics query examples

- **T3-1** selects particles whose PID and visibility conditions hold on the same element.
  It projects the IDs from that conditional path.
- **T3-2** groups by event and sums the momentum components of visible particles. The
  DCQL query returns the grouped sums. [finish_met.py](07-DCQL/high-energy-physics/finish_met.py)
  computes the magnitude in MeV and selects events with MET strictly above 50,000 MeV.
  The JSONiq query returns the magnitude on the same scale. See the
  [worked example and expected outputs](../4.3-tests/r3-2/).
- **T2** gives the deletion predicate for particles with `status <> 1`. The complete workflow
  also updates `parent_ids` and `child_ids` on surviving particles in the same event.

## 2. Data converters — `_‹domain›_conversion/`

Each domain has a pipeline (`_biomedical_conversion/`, `_stainless_conversion/`,
`_polymer_conversion/`, `_hep_conversion/`) that renders the same logical data into the
**four** storage structures of **Table 2**, so the queries are written against real schemas:

| script | structure | language(s) | Table 2 row |
|---|---|---|---|
| `to_relational.py` | relational tables (CSV) | SQL | relational (tables) |
| `to_document.py` | nested document collections | MQL / N1QL / XQuery / JSONiq / DCQL backend | document (collections) |
| `to_schema.py` | **DCM schemas** (DCM templates) | DCQL's native storage unit | DCM structure (schemas) |
| `to_object.py` | object classes (`*.java` + extents) | OQL | object (classes) |

The relational/document/object counts reproduce the §6.5 storage schema; the DCM
schema count equals the document-collection count. See each folder's `README.md` for the
per-domain table/collection/class/schema lists, the source data, and (stainless/polymer)
the Chinese→English translation. Generated outputs (`relational/ document/ object/ schema/
*_en.json`) are **derived and gitignored** — regenerate with the scripts; the scripts, the
committed `object/*.java`, and the READMEs ship.

## 3. Metrics — `metrics/`

The per-workload table contains the measured values behind Figure 6. Run `python3 measure.py` from `metrics/` to aggregate those values. Use `--queries ..` from the same directory to measure the current statements. See the [metric definitions](metrics/).

## Notes
- **organic-polymer T3** dropped its monomer sub-condition: the §6.5 polymer data has no
  monomer field, so the as-run T3 had none either. Details + the alignment between the §6.3 query corpus and §6.5 performance workloads are in
  `QUERY_CONSISTENCY_biomedical_polymer.md`.
- The two schema-retrieval workloads (stainless `T1-2`, organic-polymer `T1`) use DCQL's
  `select schema where exist …` form (§3.2 two-level retrieval).
