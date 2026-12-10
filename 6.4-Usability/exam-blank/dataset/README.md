# Illustrative teaching datasets

The generator creates about 20 records per domain for the released exam examples.
The expected outputs for Biomedical-Q4, Stainless-Q4, and HEP-Q3 refer to these
illustrative inputs. The original study used separately curated inputs.

## Generate the examples

Use the [data source list](../../../6.2.2-Data/README.md) to obtain the source inputs.
The generator reads `clinical.cohort.json`, `biospecimen.cohort.json`, and
`clinical.cohort_20.json` in `biomedical-TCGA/`, and `output_events.json` in
`high-energy-physics-CERN/`. Both source directories are placed alongside the repository.
Prepare the English-key stainless-steel and organic-polymer inputs using the
[stainless-steel](../../../6.3-Syntactic%20Conciseness/_stainless_conversion/README.md) and
[organic-polymer](../../../6.3-Syntactic%20Conciseness/_polymer_conversion/README.md) conversion instructions.
From the repository root, run the [teaching data generator](../../_build_teaching_data.py).

```sh
python 6.4-Usability/_build_teaching_data.py
```

## Layout
```
dataset/<domain>/document/<collection>.json
  biomedical/document/cases.json                          (20 cases, nested)
  stainless-steel/document/{pitting_corrosion,mechanical_properties}.json   (20 each)
  high-energy-physics/document/events.json                (20 events)
  organic-polymer/document/{materials_library,processing_logs,pa6t_library}.json (20 each)
```
The generator writes the nested document form. The conversion scripts under
`6.3-Syntactic Conciseness/_<domain>_conversion/` provide the relational and object forms.

## Selection of example records
- **Biomedical**: the 20 cases include one **real qualifying TCGA case**,
  `28011111-4a01-4cdc-8d6b-7223fb2c501b` (taken from the full TCGA data), so Biomedical-Q4
  returns a small result; the other 19 are the §6.2.2 teaching subset.
- **Stainless steel**: the real pitting-corrosion files leave `material_performance` (yield
  strength) empty, while Q4 requires "yield strength > 550 MPa". A yield-strength field is
  therefore **injected** into the chosen records so that exactly 2 of them satisfy NaCl=3.5%,
  20 C, pitting potential > 1000 mV, and yield > 550 MPa.
- **High-energy physics**: the 20 real events are used unchanged — the electron filter
  already returns results.
- **Organic polymer**: 20 representative records (including semi-aromatic ones); this domain
  has no prediction question, so the data only backs the writing/reading questions.

## Concrete results of the three prediction questions on this data
| Question | Expected result |
|---|---|
| Biomedical-Q4 | case `28011111-...`, 2 RNA aliquots (`19f0514a-...`, `957fa2bd-...`, both concentration 0.17 ug/uL) |
| Stainless-Q4 | 2 records: `pitting_potential_2023_0187` (grade 2205, yield 615 MPa), `pitting_potential_2023_0188` (grade 2205, yield 580 MPa) |
| HEP-Q3 | 20 events, 75 e+/e- total (status=1); per-event counts in `../../exam-key/*.md`, Question 4.3 |

The generated data files are local outputs covered by this directory's `.gitignore`.
