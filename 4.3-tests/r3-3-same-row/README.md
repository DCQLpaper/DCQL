# Same-row binding in DCQL

This test distinguishes two independent existential predicates from one
existential predicate over a conjunction on the same sample row.

1. In a test environment that supports DCQL, define the `PolymerTest` schema
   with a top-level `name` of type String and an Array field `samples`. Each
   array element is a Container with Number fields `glass_temperature` and
   `tensile_strength`.
2. Load the two synthetic records in [records.json](records.json) as the only
   instances of that schema in the test environment. Each object is one material record.
3. Run [q1-independent-any.dcql](q1-independent-any.dcql) and
   [q2-same-row-any.dcql](q2-same-row-any.dcql) over the two records.
4. Compare the projected names with [expected.json](expected.json). Neither
   query requests an order, so compare the names without regard to order.

For `split-match`, temperature and strength satisfy the thresholds in
different sample rows. Q1 selects the record, while Q2 excludes it.
For `same-row-match`, one row satisfies both thresholds, so both queries
select the record. The authors ran both queries on these synthetic records
and obtained the listed results.

These queries form a correctness test and are outside the benchmark corpus.
