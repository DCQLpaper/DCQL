# §6.2.2 Datasets: Source Portals and Permanent Archive

The study evaluates DCQL over four public scientific datasets, one per domain.
Readers and reviewers can access the datasets in two ways:

1. **Original source portals** (listed in the paper's footnotes and the table below) for direct provenance and online inspection.
2. **Permanent Zenodo archive** (`https://doi.org/10.5281/zenodo.25033750`), which preserves the exact 1× benchmark input snapshots used in this study across all four domains.

Because institutional platforms (in particular NMDMS) undergo periodic maintenance and external portals periodically revise their search pages, the Zenodo archive ensures uninterrupted, version-fixed reproducibility even when an upstream portal is temporarily unavailable.

## Source portals and archived scope

| Domain | Source Portal (Paper Footnote) | Portal Link | Archived 1× Snapshot (Zenodo) |
|---|---|---|---|
| Biomedical (clinical + genomic) | TCGA via the GDC Data Portal | https://portal.gdc.cancer.gov/analysis_page?app=Downloads | Open-Access clinical and biospecimen cohort (~50,000 core patient records) |
| High-energy physics | CERN Open Data Portal | https://opendata.cern.ch/search?q=&f=type%3ADataset&l=list&order=desc&p=1&s=10&sort=mostrecent | Reconstructed collision-event subset (~10,000 events; CC0) |
| Stainless-steel materials | NMDMS (`206334`) | https://mged.nmdms.ustb.edu.cn/search/#/206334 | Production-line multi-stage experimental records (~600 batches) |
| Organic polymer | NMDMS (`206336`) | https://mged.nmdms.ustb.edu.cn/search/#/206336 | Structure–property and processing records (~33,000 polymer records) |

**Permanent archive mirror (all four domains):** https://doi.org/10.5281/zenodo.25033750

## Usage notes

- The instance-data converters in `../6.3-Syntactic Conciseness/` and `../6.5-Query Performance and Scalability/` accept the original keys in the source exports and map them to the English field names used by the benchmark queries.
- All four domains are used in the syntactic conciseness (§6.3) and usability (§6.4) studies; the **performance and scalability tests (§6.5)** use the **biomedical** and **organic-polymer** datasets.
- Derived storage formats and synthetically expanded datasets (`5×–1000×`, such as `expanded_*.json`, NDJSON, XML, and relational CSV files) are regenerated directly from the 1× inputs using the scripts in `../6.5-Query Performance and Scalability/` and are therefore not duplicated in the archive.
