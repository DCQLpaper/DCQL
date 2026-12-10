#!/usr/bin/env python3
"""Step 1 -- raw data -> Couchbase document/collection structure (conversion step).

Couchbase uses aggregate document storage, so each logical record collapses into a single
nested JSON document. This script writes the JSON collection files that 2_load.py imports
into Couchbase (one document per row, keyed as described in 2_load.py).

It mirrors the conversion logic of the §6.2 teaching scripts in
    ../../6.3-Syntactic Conciseness/_biomedical_conversion/{_common,to_document}.py
    ../../6.3-Syntactic Conciseness/_polymer_conversion/{translate_to_english,to_document}.py
but reads the FULL §6.4 performance cohort (clinical.cohort.json / biospecimen.cohort.json
and the full polyamide/processing/pa6t json), not the _20 teaching subset. The English attribute
keys produced here are exactly the keys referenced by the conciseness N1QL queries that
3_benchmark.py executes.

Output (written into ./document/<domain>/):
    biomedical:       cases.json                 (1 collection -- merged patient docs)
    organic-polymer:  materials_library.json,
                      processing_logs.json,
                      pa6t_library.json          (3 collections)

Raw source paths are overridable via environment variables (see CONFIG below).
"""
import json
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))

# ========== CONFIG (override via env) ==========
# Biomedical TCGA raw exports (full cohort, obtained via the GDC link in the paper).
BIO_RAW = os.environ.get(
    "BIO_RAW_DIR",
    os.path.join(HERE, "..", "..", "..", "biomedical-TCGA"),
)
CLINICAL = os.environ.get("CLINICAL_JSON", os.path.join(BIO_RAW, "clinical.cohort.json"))
BIOSPECIMEN = os.environ.get("BIOSPECIMEN_JSON", os.path.join(BIO_RAW, "biospecimen.cohort.json"))

# Organic-polymer raw exports (full files, obtained via the NMDMS link in the paper).
POLY_RAW = os.environ.get(
    "POLY_RAW_DIR",
    os.path.join(HERE, "..", "..", "..", "DCQL", "oql"),
)
POLYAMIDE = os.environ.get("POLYAMIDE_JSON", os.path.join(POLY_RAW, "polyamide.json"))
PROCESSING = os.environ.get("PROCESSING_JSON", os.path.join(POLY_RAW, "processing.json"))
PA6T = os.environ.get("PA6T_JSON", os.path.join(POLY_RAW, "pa6t.json"))

OUT_DIR = os.environ.get("CONVERT_OUT_DIR", os.path.join(HERE, "document"))
# ===============================================


# ---------- biomedical (mirrors _biomedical_conversion/_common.py) ----------
def load_cases():
    """Merge the clinical + biospecimen exports into one nested doc per case_id."""
    clinical = json.load(open(CLINICAL, encoding="utf-8"))
    biospec = json.load(open(BIOSPECIMEN, encoding="utf-8"))
    by_id = {}
    for c in clinical:
        cid = c["case_id"]
        by_id[cid] = {
            "case_id": cid,
            "project": c.get("project", {}),
            "primary_site": c.get("primary_site"),
            "disease_type": c.get("disease_type"),
            "submitter_id": c.get("submitter_id"),
            "state": c.get("state"),
            "created_datetime": c.get("created_datetime"),
            "updated_datetime": c.get("updated_datetime"),
            "demographic": c.get("demographic", {}) or {},
            "diagnoses": c.get("diagnoses", []) or [],
            "samples": [],
        }
    for b in biospec:
        cid = b["case_id"]
        rec = by_id.setdefault(cid, {"case_id": cid, "project": b.get("project", {}),
                                     "demographic": {}, "diagnoses": [], "samples": []})
        rec["samples"] = b.get("samples", []) or []
    return list(by_id.values())


# ---------- organic-polymer (mirrors _polymer_conversion/translate_to_english.py) ----------
def num(v):
    if v is None or isinstance(v, (int, float)):
        return v
    s = str(v).strip().replace("\t", "")
    m = re.search(r"-?\d+\.?\d*", s)
    return float(m.group()) if m else None


def first(lst):
    return lst[0] if isinstance(lst, list) and lst else None


def build_materials_library():
    out = []
    for rec in json.load(open(POLYAMIDE, encoding="utf-8")):
        c = rec["content"]
        samples = []
        for s in c.get("sample", []) or []:
            samples.append({
                "average_mw": num((first(s.get("averageMW", {}).get("mw", [])) or {}).get("value")) if isinstance(s.get("averageMW"), dict) else None,
                "thermal": {
                    "glass_temperature": num((first(s.get("glassTemperature", [])) or {}).get("value")),
                    "melting_temperature": num((first(s.get("meltingPoint", [])) or {}).get("value")),
                    "thermal_decomposition": num((first(s.get("thermalDecomposition", [])) or {}).get("value")),
                },
                "mechanical": {
                    "tensile_strength": num((first(s.get("tensileStrength", [])) or {}).get("value")),
                    "tensile_modulus": num((first(s.get("tensileModulus", [])) or {}).get("value")),
                    "elongation_at_break": num((first(s.get("elongationAtBreak", [])) or {}).get("value")),
                },
            })
        out.append({
            "doc_id": rec.get("doc_id"),
            "meta": {"data_id": (rec.get("meta") or {}).get('\u6570\u636eID')},
            "basic_info": {
                "pid": c.get("pid"),
                "name": first(c.get("name", [])) if isinstance(c.get("name"), list) else c.get("name"),
                "category": {'\u534a\u82b3\u9999\u65cf': "Semi-Aromatic", '\u5168\u82b3\u9999\u65cf': "Fully-Aromatic", '\u8102\u80aa\u65cf': "Aliphatic"}.get(c.get("category"), c.get("category")),
                "smiles": first(c.get("smiles", [])),
                "repeat_unit_smiles": first(c.get("repeatUnitSmiles", [])),
                "reactive_group": first(c.get("reactiveGroup", [])),
            },
            "samples": samples,
        })
    return out


def build_processing_logs():
    out = []
    for rec in json.load(open(PROCESSING, encoding="utf-8")):
        c = rec["content"]
        inj, hold, cool = c.get('\u6ce8\u5c04\u6bb5', {}) or {}, c.get('\u4fdd\u538b\u6bb5', {}) or {}, c.get('\u51b7\u5374\u6bb5', {}) or {}
        waxd, saxs, mech = c.get('WAXD\u7ed3\u679c', {}) or {}, c.get('SAXS\u7ed3\u679c', {}) or {}, c.get('\u5171\u805a\u7269\u529b\u5b66\u6027\u80fd', {}) or {}
        out.append({
            "meta": {"data_id": (rec.get("meta") or {}).get('\u6570\u636eID')},
            "material_name": c.get('\u6750\u6599\u540d\u79f0'),
            "machine_settings": {
                "injection": {"stages": [num(v) for v in inj.values()]},
                "holding": {"pressures": [num(v) for k, v in hold.items() if "MPa" in k],
                            "times": [num(v) for k, v in hold.items() if '\u65f6\u95f4' in k]},
                "cooling": {"mold_temperature": num(cool.get('\u6a21\u5177\u6e29\u5ea6\uff08\u2103\uff09')),
                            "cooling_time": num(cool.get('\u51b7\u5374\u65f6\u95f4\uff08s\uff09'))},
            },
            "WAXD_result": {"alpha_crystallinity": num(waxd.get('\u03b1\u6676\u7ed3\u6676\u5ea6\uff08%\uff09')),
                            "alpha_100": num(waxd.get('\u03b1(100)\u7ed3\u6676\u5ea6\uff08%\uff09')),
                            "gamma": num(waxd.get('\u03b3(100/010/110)\u7ed3\u6676\u5ea6\uff08%\uff09'))},
            "SAXS_result": {"lamellar_thickness": num(saxs.get('\u7247\u6676\u539a\u5ea6\uff08nm\uff09')),
                            "long_period": num(saxs.get('\u957f\u5468\u671f\uff08nm\uff09')),
                            "orientation_index": num(saxs.get('\u53d6\u5411\u6307\u6570'))},
            "mechanical": {"tensile_strength": num(mech.get('\u62c9\u4f38\u5f3a\u5ea6\uff08MPa\uff09')),
                           "yield_stress": num(mech.get('\u5c48\u670d\u5e94\u529b\uff08MPa\uff09')),
                           "elongation_at_break": num(mech.get('\u65ad\u88c2\u4f38\u957f\u7387\uff08%\uff09')),
                           "elastic_modulus": num(mech.get('\u5f39\u6027\u6a21\u91cf\uff08MPa\uff09'))},
        })
    return out


def build_pa6t_library():
    out = []
    for rec in json.load(open(PA6T, encoding="utf-8")):
        out.append({
            "doc_id": rec.get("doc_id"),
            "composition_variation": {"copolymer": rec.get('PA6T\u5171\u805a\u7269'),
                                      "pa6t_content": num(rec.get('PA6T\u542b\u91cf'))},
            "temperature": num(rec.get('\u6e29\u5ea6')),
            "density": num(rec.get('\u5bc6\u5ea6')),
            "energy": num(rec.get('\u80fd\u91cf')),
            "temperature_range": {"lb": num(rec.get('\u6e29\u5ea6\u8303\u56f4_lb')), "ub": num(rec.get('\u6e29\u5ea6\u8303\u56f4_ub'))},
        })
    return out


def dump(domain, name, docs):
    out_dir = os.path.join(OUT_DIR, domain)
    os.makedirs(out_dir, exist_ok=True)
    path = os.path.join(out_dir, name + ".json")
    json.dump(docs, open(path, "w", encoding="utf-8"), ensure_ascii=False, indent=2)
    print(f"  collection {name}: {len(docs)} documents -> {path}")


def main():
    print("== biomedical (1 collection) ==")
    dump("biomedical", "cases", load_cases())

    print("== organic-polymer (3 collections) ==")
    dump("organic-polymer", "materials_library", build_materials_library())
    dump("organic-polymer", "processing_logs", build_processing_logs())
    dump("organic-polymer", "pa6t_library", build_pa6t_library())

    print("\nConversion finished. Run 2_load.py next.")


if __name__ == "__main__":
    main()
