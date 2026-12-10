# §6.4 Usability & Learning Curve — Materials and De-identified Data

The exam papers and keys preserve the query wording used in the study. See [the query corpus](../6.3-Syntactic%20Conciseness/) for examples in the current DCQL syntax.

Backs the controlled learning experiment with 49 interdisciplinary participants reported in
§6.4 (Figures 7–9: scores, completion time, error patterns, memory retention, overall
capability). It also holds the final-exam instruments built from the §6.3 query corpus.

## Contents

| Path | What it is |
|---|---|
| `exam-blank/` | The **blank** final-exam papers, one per language (4 parts × 4 questions), mirroring Appendix Table A.2. See `exam-blank/README.md`. |
| [`exam-blank/dataset/`](exam-blank/dataset/) | Instructions for generating illustrative inputs for the result-prediction exercises. |
| `exam-key/` | Reference answers + the S/L/V/M grading rubric for the 7 papers. |
| `_generate_exams.py` | Regenerates `exam-blank/` + `exam-key/` from the §6.3 `../6.3-Syntactic Conciseness/` corpus. |
| `_build_teaching_data.py` | Regenerates `exam-blank/dataset/` from the raw sources. |
| `figure-data/` | Per-language aggregated means/SDs behind Figures 7–9 (group-level only, no individual records). See `figure-data/README.md`. |
| `THREATS-TO-VALIDITY.md` | Threats-to-validity note for the usability experiment. |

## Data availability

The repository publishes group-level statistics. De-identified per-participant scores
are available from the corresponding author on reasonable request, as described in the
paper's data-availability statement. See the [schema retrieval and reuse benchmark](../6.6-Schema%20Retrieval%20and%20Reuse/) for the materials for §6.6.
