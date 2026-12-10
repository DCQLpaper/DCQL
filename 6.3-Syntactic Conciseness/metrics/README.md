# Figure 6 syntactic-conciseness measurements

`metrics_results.csv` contains the seven per-language totals used in Figure 6.
`metrics_by_file.csv` contains 112 measured workload rows. Each row includes the
displayed LOC, noise, and Halstead effort, as well as the character counts and
unrounded effort needed to aggregate the values.

```bash
python3 measure.py
```

The default command reconstructs the totals from the per-workload measurement
table and prints the CSV. Syntactic noise is the ratio of summed punctuation
characters to summed non-whitespace characters. Halstead effort sums the
unrounded per-statement efforts before rounding. LOC is also aggregated by
task group T1–T4.

To count the current query files and inspect their detail separately, run
`python3 measure.py --queries .. --output-dir .run/current`. For example, the
current MQL biomedical T3 statement retrieves the full result set, so its
statement length differs from the measured Figure 6 entry.
