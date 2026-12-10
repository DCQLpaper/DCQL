# §6.4 Figure Data — Aggregated (per-language) Statistics

These tables are the **per-language aggregated** statistics behind Figures 7–9,
extracted from the paper's `plot_figures.py` (functions `fig7a()`, `fig7b()`,
`fig8a()`, `fig8b()`, and `fig9()`). The CSV files contain group-level summary statistics.

| File | Figures | Contents |
|---|---|---|
| `exam_score_time_retention.csv` | Figs. 7(a), 8(b), and 9 | per language: final-exam score mean/SD, completion-time mean/SD (min), skill-decline rate, memory-retention score |
| `score_by_question_type.csv` | Fig. 7(b) | per language × question type (Query Writing / Reading / Result Prediction): score mean/SD |
| `error_distribution.csv` | Fig. 8(a) | per language: error-rate distribution over Syntactic (S) / Semantic (L) / Value (V) / Minor (M) |
| `welch_anova.py` | §6.4.2 | recomputes the between-group test from the summary statistics above: Welch's ANOVA (reported), the classical one-way ANOVA as a cross-check, and the per-language mean / SD / 95% CI the paper points here for |

Notes:
- `memory_retention_score = final_exam_score_mean × (1 − skill_decline_rate)` (derived).
- The paper reports **Welch's ANOVA**, not the classical one-way test: the group variances
  differ by 16.2x (score) and 22.1x (time), so homogeneity does not hold. Welch's test is a
  function of group means, variances and sizes alone, so `welch_anova.py` reproduces the
  paper's F, df and p from this group-level data — no per-participant records needed.
- The radar chart (Fig. 9) also uses the §6.3 conciseness metrics (LOC, syntactic
  noise, Halstead); those live under `../../6.3-Syntactic Conciseness/`, not here.

## Data availability

De-identified per-participant scores are available from the corresponding author on
reasonable request, as described in the paper's data-availability statement.

## Figure 7(a) error bars

The score and completion-time error bars are plotted as the respective group standard
deviations divided by `sqrt(5)`. The group-level statistical tests use seven participants
per language.
