# Schema reuse evaluation

Each of the ten retrieval tasks has a [complete target DCM schema](targets/). The scorer compares each [template returned by DCQL in NMDMS](../6.6.1-results/DCQL/retrieval.csv) with the target for that task. It reads the candidate definition from the [60-template snapshot](../data/nmdms_templates.json). A template returned by several tasks is scored separately for each target. The complete targets were refined after reviewing the retrieved templates and the initial adaptation results. All candidates for a task are scored against the same target. The [design record](target_design.json) describes the revised requirements and identifies the target files.

The ordered tree representation uses a common root and sorts sibling declarations by field name. A table node has its declared columns as children, an array retains one element declaration, and a generator retains its options. Labels include the field name, DCM type, and required flag. They also include the normalized unit for Number and Range, group and option values for Choice, or the multiple-value flag for File and Image, where applicable. Name-equivalent unit spellings are normalized without changing the measurement scale.

The tree edit distance is the minimum number of node insertions, deletions, and relabelings under these rules. Each operation costs one. Changing several components of a node's label is one relabeling, and the common root stays fixed. The scorer uses APTED and saves one optimal edit mapping for each candidate. The distance measures changes to the complete schema, including the removal of unrelated declarations.

- [Candidate results](results_by_candidate.csv) list the edit counts and distance for each task–candidate pair.
- [Task results](results_by_task.csv) list the number of candidates, closest candidate IDs, and minimum and median distances.
- [Edit mappings](edit_mappings.json) list the old and new declaration paths and labels for each operation.

Run the following commands from the benchmark root with Python 3.10 or later. The scorer writes the three result files to `.run/reuse` by default.

```sh
python -m pip install -r 6.6.2-reuse/requirements.txt
python 6.6.2-reuse/score_reuse.py
```
