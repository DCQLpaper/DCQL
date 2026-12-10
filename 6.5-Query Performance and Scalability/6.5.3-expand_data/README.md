# Scalability input expansion

`expand.py` generates one input set per domain and scale. The T2 and T3
workloads in each domain use that same set.

```bash
python expand.py biomedical --cases db.json --factor 50 --seed 42 --output biomedical_50x
python expand.py polymer --materials materials.json --processing processing.json --factor 50 --seed 42 --output polymer_50x
```

Biomedical expansion takes a merged array of clinical and biospecimen records,
keeps `project_id`, regenerates record IDs and preserves internal references.
It uses seeded scalar perturbations for synthetic cases.

Polymer expansion requires an explicit `material_id` in the materials and
processing arrays, plus a unique `processing_id` on each processing row.
When `sample_id` is supplied, the script verifies its material association.
Each synthetic copy remaps the related keys together and preserves the
measurement values. Supply `--pa6t` when the test database includes that dataset.

The output includes `input_manifest.json` with input SHA-256 digests, counts,
scale and seed. The biomedical output also includes a reference count for the
T3 filter. See the [scalability configuration](../6.5.3-full_retrieval/scalability_config.json)
for 1× input hashes and expected counts at each scale. Keep the generated
manifest with the load record for each engine.
