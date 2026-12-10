# Query performance results (§6.5)

| File | Figure | Data |
|---|---|---|
| [latency_fig10.csv](latency_fig10.csv) | Figure 10 | Cold-cache latency, warm-cache mean and sample SD for four workloads and seven languages. |
| [scalability_fig11.csv](scalability_fig11.csv) | Figure 11 | Mean warm-cache latency for complete result retrieval across four workloads and seven scale factors. |

## Figure 10

Each row identifies a `domain`, `task`, and `language`. The time columns
are `cold_ms`, `hot_mean_ms`, and `hot_sd_ms`. Warm-cache statistics use
executions 3–10, after discarding the first two executions.

## Figure 11

Each row identifies a `workload`, `language`, and `scale_factor`.
`mean_ms` is the mean warm-cache latency reported in Figure 11, in milliseconds.
The scale factors are 1×, 5×, 10×, 50×, 100×, 500×, and 1000× for biomedical
T2/T3 and organic-polymer T2/T3.

The six plotted languages have 148 reported means. An empty field denotes a
scale without a reported mean. MQL's 1× Biomedical T2 mean is zero at the engine
timer's granularity, so its logarithmic curve begins at the first positive point.

See the [full-result entry points and input configuration](../6.5.3-full_retrieval/README.md)
for the scalability experiment.
