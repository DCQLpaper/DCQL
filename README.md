# DCQL — Supplementary Materials

Supplementary code, artifacts, and data pointers for the DCQL paper. Folders are organized
by the section numbers in the revised paper.

## Folder → paper section

| Folder | Paper section | Contents |
|---|---|---|
| [R3-2 query examples](4.3-tests/r3-2/) | §§4.3.2–4.3.4 | Conditional instance paths, quantified conditions, and visible-particle MET checks. |
| [Same-row binding test](4.3-tests/r3-3-same-row/) | §4.3.2 and Appendix B | Synthetic inputs and expected outputs for independent and same-row quantified conditions. |
| [`6.2.2-Data/`](6.2.2-Data/) | §6.2.2 Datasets | Source-portal links and permanent Zenodo archive (`https://doi.org/10.5281/zenodo.25033750`) for the 1× benchmark input snapshots across all four domains. |
| [`6.3-Syntactic Conciseness/`](6.3-Syntactic%20Conciseness/) | §6.3 Syntactic Conciseness | Query corpus, per-domain data converters, and the measured Figure 6 data. |
| [`6.4-Usability/`](6.4-Usability/) | §6.4 Usability & Learning Curve | The blank final-exam papers + answer keys (7 languages), instructions for generating illustrative teaching datasets, and the aggregated figure data (Figs 7–9). Per-participant scores are not released. |
| [`6.5-Query Performance and Scalability/`](6.5-Query%20Performance%20and%20Scalability/) | §6.5 Query Performance and Scalability | Per-language convert/load/benchmark scripts and the latency and four-workload scalability results. |
| [`6.6-Schema Retrieval and Reuse/`](6.6-Schema%20Retrieval%20and%20Reuse/) | §6.6 Schema Retrieval and Reuse | The [60-template retrieval and reuse benchmark](6.6-Schema%20Retrieval%20and%20Reuse/README.md). |

## How the pieces fit together

The language folders and exam files use the same order as the seven-language figures. The prefixes run from `01-SQL` to `07-DCQL`.

- [Query materials](6.3-Syntactic%20Conciseness/) document which statements were counted and which were
  revised for reproduction. The benchmark folders describe how each engine executes its
  timed requests. The usability exam files preserve the tasks used in the study.
- **The data converters live in `6.3-Syntactic Conciseness/_<domain>_conversion/`** and render each
  dataset into the four storage structures of **Table 2** (relational / document / DCM
  schema / object). `6.5-Query Performance and Scalability/` re-uses the same conversion logic on the full cohort, and
  the [teaching example instructions](6.4-Usability/exam-blank/dataset/) describe the inputs used to generate examples with about 20 records per domain.
- Figure 6 can be rebuilt from the measured totals in `6.3-Syntactic Conciseness/metrics/`. Usability and performance data are in
  `6.4-Usability/figure-data/` and `6.5-Query Performance and Scalability/results/`.

## Notes

- **Large files are not committed** (GitHub rejects files >100 MB). Raw and derived
  datasets are linked from [`6.2.2-Data/`](6.2.2-Data/); derived per-domain outputs (`document/`,
  `relational/`, `object/`, `schema/`, `*_en.json`) are gitignored and regenerate from the
  scripts.
- **Human-subjects data (§6.4):** only de-identified, aggregated data are released, and only
  as the participants' informed consent permits. No completed exam papers or identifiable
  records are published. See [`6.4-Usability/README.md`](6.4-Usability/README.md).
