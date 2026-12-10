# R3-2 query examples

The queries in this directory accompany the conditional-path and aggregation examples in §4.3.4. Import [events.json](events.json) as six records under the Event schema on an NMDMS DCQL deployment supporting conditional instance paths. Run each query over those six Event records. Compare results by field value and event ID because these queries do not request an output order.

| Query | Expected result |
|---|---|
| [scope-any.dcql](scope-any.dcql) | `total = 10` for event 200. The outer predicate retains the event and both particles contribute to its unfiltered sum. |
| [scope-filtered.dcql](scope-filtered.dcql) | `total = 3` for event 200. The conditional path retains only its visible particle. |
| [every-bare.dcql](every-bare.dcql) and [every-parenthesized.dcql](every-parenthesized.dcql) | Both return event 101. Event 200 has a particle with status 0. |
| [DCQL T3-1](../../6.3-Syntactic%20Conciseness/07-DCQL/high-energy-physics/T3-1.dcql) | Return particle ID 1 in event 100, ID 3 in event 101, and ID 9 in event 200. Event 102 separates the electron and visibility predicates across two particles. |
| [DCQL T3-2](../../6.3-Syntactic%20Conciseness/07-DCQL/high-energy-physics/T3-2.dcql) | Return the grouped component sums in [expected-sums.json](expected-sums.json). |

To finish T3-2, export the three DCQL output fields as a JSON array named `group-results.json`. From the repository root run:

```sh
python "6.3-Syntactic Conciseness/07-DCQL/high-energy-physics/finish_met.py" group-results.json
```

The expected output is [expected-met.json](expected-met.json). Event 100 is exactly at the strict threshold, event 102 has a large invisible momentum, event 103 has no visible particles, and the visible momenta of event 104 cancel. To try the post-processing alone, pass `4.3-tests/r3-2/expected-sums.json` as input. The [JSONiq query](../../6.3-Syntactic%20Conciseness/06-JSONiq/high-energy-physics/T3-2.jq) over the same fixture returns the same event and MET.

For a standalone syntax check, generate an ANTLR parser from `DCQL.g4` and parse the DCQL files with the `statement` entry rule.
