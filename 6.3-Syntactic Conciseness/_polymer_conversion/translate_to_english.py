#!/usr/bin/env python3
"""Translate + consolidate the organic-polymer data EXACTLY as the §6.4 performance run did.

The performance experiment selected **three** prepared files (not the full NMDMS dump):

    DCQL/oql/polyamide.json   (1093 polymer-structure records: fully aromatic + semi-aromatic + aliphatic, with category)
    DCQL/oql/processing.json     (128 injection/holding/cooling + WAXD/SAXS + mechanical records)
    DCQL/oql/pa6t.json     (~31.9k PA6T-copolymer Tg-vs-density/energy simulation rows, pre-flattened)

These map one-to-one to the three document collections of Table 2
(materials_library / processing_logs / pa6t_library). This script reads them, translates
the attribute keys to English, and writes the three consolidated English collection files
(which ARE the document structure); to_relational.py / to_object.py derive the 5 tables /
5 classes from them. Chemical entity names / SMILES / categorical values are kept verbatim.
"""
import json, os, re

HERE = os.path.dirname(__file__)
SRC = os.path.join(HERE, "..", "..", "..", "DCQL", "oql")
POLYAMIDE = os.path.join(SRC, "polyamide.json")
PROCESSING = os.path.join(SRC, "processing.json")
PA6T = os.path.join(SRC, "pa6t.json")


def num(v):
    if v is None or isinstance(v, (int, float)):
        return v
    s = str(v).strip().replace("\t", "")
    m = re.search(r"-?\d+\.?\d*", s)
    return float(m.group()) if m else None


def first(lst):
    return lst[0] if isinstance(lst, list) and lst else None


# Unicode escapes preserve the exact names in the source exports.
CATEGORY_MAP = {'\u534a\u82b3\u9999\u65cf': "Semi-Aromatic", '\u5168\u82b3\u9999\u65cf': "Fully-Aromatic", '\u8102\u80aa\u65cf': "Aliphatic"}


def category_en(v):
    return CATEGORY_MAP.get(v, v)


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
                "category": category_en(c.get("category")),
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


def main():
    coll = {"materials_library": build_materials_library(),
            "processing_logs": build_processing_logs(),
            "pa6t_library": build_pa6t_library()}
    for name, docs in coll.items():
        json.dump(docs, open(os.path.join(HERE, name + "_en.json"), "w", encoding="utf-8"),
                  ensure_ascii=False, indent=1)
        print(f"{name}: {len(docs)} records")


if __name__ == "__main__":
    main()
