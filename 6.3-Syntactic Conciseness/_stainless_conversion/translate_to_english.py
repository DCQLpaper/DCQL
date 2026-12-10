#!/usr/bin/env python3
"""Translate the stainless-steel NMDMS raw data (DCM format) from Chinese to English.

Translates: all attribute keys (template + meta + content), the DCM _type values,
and a dictionary of common categorical content values. Numeric strings, element
symbols, grade codes, and free text are left as-is. Outputs *_en.json.
"""
import json, re, os

SRC = os.path.join(os.path.dirname(__file__), "..", "..", "..", "stainless-NMDMS")
OUT = os.path.dirname(__file__)

# ---- attribute-key map (exact) ----
KEYS = {
    # meta
    '\u6570\u636e ID': "data_id", '\u6807\u9898': "title", '\u6750\u6599\u5206\u7c7b': "material_category",
    '\u6570\u636e\u6458\u8981': "summary", '\u5173\u952e\u8bcd': "keywords", '\u63d0\u4ea4\u8005': "submitter",
    '\u521b\u5efa\u65f6\u95f4': "created_time", '\u6765\u6e90': "source", '\u5ba1\u6838\u4eba': "reviewer",
    '\u5176\u4ed6\u4fe1\u606f': "other_info", '\u5f15\u7528': "citation", '\u6570\u636e\u751f\u4ea7\u8005': "data_producer",
    '\u6570\u636e\u751f\u4ea7\u673a\u6784': "data_producer_institution",
    # file 1: composition + mechanical
    '\u4e0d\u9508\u94a2\u724c\u53f7': "steel_grade", '\u6210\u5206': "composition",
    '\u8bd5\u6837\u72b6\u6001\u53ca\u70ed\u5904\u7406\u65b9\u5f0f': "specimen_state_and_heat_treatment",
    '\u8bd5\u6837\u5f62\u72b6': "specimen_shape", '\u70ed\u5904\u7406\u65b9\u5f0f': "heat_treatment",
    '\u529b\u5b66\u6027\u80fd': "mechanical_properties", '\u65ad\u9762\u6536\u7f29\u7387': "reduction_of_area",
    '\u65ad\u540e\u4f38\u957f\u7387': "elongation_after_fracture", '\u5c48\u670d\u5f3a\u5ea6': "yield_strength",
    '\u6297\u62c9\u5f3a\u5ea6': "tensile_strength", '\u5e03\u6c0f\u786c\u5ea6': "brinell_hardness",
    '\u6d1b\u6c0f\u786c\u5ea6': "rockwell_hardness", '\u7ef4\u6c0f\u786c\u5ea6': "vickers_hardness",
    # file 2: pitting corrosion
    '\u6570\u636e\u7f16\u53f7\uff1a': "data_number", '\u6750\u6599\u4fe1\u606f': "material_info", '\u724c\u53f7': "grade",
    '\u6750\u6599\u540d\u79f0': "material_name", '\u52a0\u5de5\u5de5\u827a\u6d41\u7a0b': "process_flow",
    '\u56fa\u6eb6\u6e29\u5ea6\uff08\u2103\uff09': "solution_temperature_c", '\u7ec4\u7ec7\u7ed3\u6784': "microstructure",
    '\u4ea7\u54c1\u5f62\u6001': "product_form", '\u8868\u9762\u5236\u5907': "surface_preparation",
    '\u5143\u7d20\u542b\u91cf': "element_content", '\u6750\u6599\u6027\u80fd': "material_performance",
    '\u5c48\u670d\u5f3a\u5ea6\uff08MPa\uff09': "yield_strength_mpa", '\u6297\u62c9\u5f3a\u5ea6\uff08wt%\uff09': "tensile_strength_mpa",
    '\u786c\u5ea6': "hardness", '\u5b9e\u9a8c\u53c2\u91cf\u2014\u2014\u6d4b\u8bd5\u65b9\u6cd5': "test_method", '\u65b9\u6cd5\u540d\u79f0': "method_name",
    '\u53c2\u8003\u6807\u51c6': "reference_standard", '\u4eea\u5668\u53c2\u6570': "instrument_parameters",
    '\u9664\u6c27\u7a0b\u5e8f': "deoxygenation_procedure", '\u5b9e\u9a8c\u53c2\u91cf\u2014\u2014\u8bd5\u6837\u8868\u5f81': "specimen_characterization",
    '\u53d6\u6837\u7a0b\u5e8f\u53ca\u4f4d\u7f6e': "sampling_procedure_and_location", '\u8bd5\u6837\u5c3a\u5bf8': "specimen_dimensions",
    '\u8bd5\u6837\u53d6\u5411': "specimen_orientation", '\u8868\u9762\u7c97\u7cd9\u5ea6': "surface_roughness",
    '\u5b9e\u9a8c\u53c2\u91cf\u2014\u2014\u6eb6\u6db2\u73af\u5883': "solution_environment", '\u6eb6\u6db2\u4f53\u79ef\uff08mL\uff09': "solution_volume_ml",
    'O2\u542b\u91cf\uff08ppm\uff09': "O2_content_ppm", '\u6eb6\u6db2pH': "solution_ph", '\u6d41\u901f': "flow_rate",
    '\u5b9e\u9a8c\u6761\u4ef6': "experimental_conditions", '\u5b9e\u9a8c\u6e29\u5ea6\uff08\u2103\uff09': "temperature_c",
    '\u5b9e\u9a8c\u5468\u671f\uff08h\uff09': "duration_h", '\u626b\u63cf\u901f\u5ea6\uff08mV/min\uff09': "scan_rate_mv_min",
    '\u6c14\u4f53\u538b\u529b\uff08MPa\uff09': "gas_pressure_mpa", '\u7ed3\u679c\u8868\u5f81': "result_characterization",
    '\u70b9\u8680\u901f\u7387\uff08mm/a\uff09': "pitting_rate_mm_a", '\u70b9\u8680\u7535\u4f4dEb\uff08V\uff09': "pitting_potential_eb_v",
    '\u518d\u949d\u5316\u7535\u4f4dEp\uff08V\uff09': "repassivation_potential_ep_v", '\u6700\u5927\u8680\u5751\u6df1\u5ea6\uff08mm\uff09': "max_pit_depth_mm",
    '\u8680\u5751\u5bc6\u5ea6\uff08N/cm^2\uff09': "pit_density", '\u4e34\u754c\u70b9\u8680\u6e29\u5ea6\uff08CPT\uff09': "critical_pitting_temperature_cpt",
    '\u8150\u8680\u5f62\u8c8c\u56fe': "corrosion_morphology", '\u8150\u8680\u4ea7\u7269\u8868\u5f81': "corrosion_product_characterization",
    # DCM _type values
    '\u5b57\u7b26\u4e32\u578b': "string", '\u6570\u503c\u578b': "number", '\u8303\u56f4\u578b': "range",
    '\u8868\u683c\u578b': "table", '\u56fe\u7247\u578b': "image",
}

def tkey(k):
    if k in KEYS:
        return KEYS[k]
    # Normalize solution composition with a concentration unit before the bare wt% rule.
    m = re.match('^\u6eb6\u6db2\u6210\u5206\u2014\u2014(.+?)\uff08(wt%|mol/L)\uff09$', k)
    if m:
        unit = "wt" if m.group(2) == "wt%" else "mol_l"
        return m.group(1) + "_" + unit
    # Normalize element ranges, for example Cr_range.
    if k.endswith('\u8303\u56f4'):
        return tkey(k[:-2]) + "_range"
    # generic: element weight-percent  "Cr（wt%）" -> "Cr_wt"
    m = re.match(r"^(.+?)（wt%）$", k)
    if m:
        return m.group(1) + "_wt"
    return k  # leave unknown keys (element symbols etc.) unchanged

# ---- categorical value map (exact match) ----
VALS = {
    '\u673a\u5668\u5b66\u4e60\u6570\u636e': "Machine Learning Data", '\u79d1\u6280\u6587\u732e\u6570\u636e': "Scientific Literature Data",
    '\u5965\u6c0f\u4f53': "Austenite", '\u9a6c\u6c0f\u4f53': "Martensite", '\u94c1\u7d20\u4f53': "Ferrite",
    '\u53cc\u76f8': "Duplex", '\u5965\u6c0f\u4f53+\u94c1\u7d20\u4f53': "Austenite+Ferrite", '\u5965\u6c0f\u4f53\u4e0d\u9508\u94a2': "Austenitic Stainless Steel",
    '\u68d2\u6750': "Bar", '\u677f\u6750': "Plate", '\u7ba1\u6750': "Tube", '\u5e26\u6750': "Strip", '\u4e1d\u6750': "Wire", '\u953b\u4ef6': "Forging",
    '\u5faa\u73af\u6781\u5316\u6d4b\u8bd5': "Cyclic Polarization Test", '\u52a8\u7535\u4f4d\u6781\u5316': "Potentiodynamic Polarization",
    '\u6052\u7535\u4f4d\u6d4b\u8bd5': "Potentiostatic Test", '\u6d78\u6ce1\u8bd5\u9a8c': "Immersion Test", '\u65e0': "None", "admin": "admin",
}
# substring replacements for free-text terms (ORDER MATTERS: longest / most specific first,
# so a longer phrase is replaced before any of its sub-strings).
SUBS = [
    ('\u4e3b\u8981\u4e3a\u4e0d\u9508\u94a2\u8010\u70b9\u8680\u6027\u80fd\u5b9e\u9a8c\u6570\u636e', "Mainly stainless-steel pitting-corrosion resistance experimental data"),
    ('\u4e3b\u8981\u5305\u542b\u4e0d\u9508\u94a2\u7684\u6210\u5206', "Mainly the composition of stainless steel"),
    ('\u4e0d\u9508\u94a2\u8010\u70b9\u8680\u6027\u80fd\u5b9e\u9a8c', "Stainless-steel pitting-corrosion resistance experiment"),
    ('\u4e0d\u9508\u94a2\u529b\u5b66\u6027\u80fd', "Stainless-steel mechanical properties"),
    ('\u5965\u6c0f\u4f53\u4e0d\u9508\u94a2', "Austenitic stainless steel"),
    ('\u6570\u636e\u6765\u6e90\u4e8e\u79d1\u6280\u6587\u732e', "Data sourced from scientific literature"),
    ('\u6570\u636e\u6765\u6e90\u4e8e\u6807\u51c6', "Data sourced from standards"),
    ('\u52a8\u7535\u4f4d\u6781\u5316\u6d4b\u8bd5', "Potentiodynamic Polarization Test"),
    ('\u5317\u4eac\u79d1\u6280\u5927\u5b66', "University of Science and Technology Beijing"),
    ('\u8010\u70b9\u8680\u6027\u80fd', "Pitting corrosion resistance"),
    ('\u529b\u5b66\u6027\u80fd\u7b49', "Mechanical properties, etc."),
    ('\u529b\u5b66\u6027\u80fd', "Mechanical properties"),
    ('\u518d\u949d\u5316\u7535\u4f4d', "repassivation_potential"), ('\u70b9\u8680\u7535\u4f4d', "pitting_potential"),
    ('\u7f13\u51b7\u6216', "Slow cooling or"), ('\u7f13\u51b7', "Slow cooling"), ('\u5feb\u51b7', "Rapid cooling"),
    ('\u4e0d\u9508\u94a2', "Stainless steel"), ('\u5f20\u96f7', "Zhang Lei"),
    ('\u56fa\u6eb6\u5904\u7406', "Solution Treatment"), ('\u56fa\u6eb6', "Solution"), ('\u65f6\u6548\u5904\u7406', "Aging"),
    ('\u65f6\u6548', "Aging"), ('\u9000\u706b', "Annealing"), ('\u6dec\u706b', "Quenching"), ('\u6b63\u706b', "Normalizing"),
]

def tval(v):
    if not isinstance(v, str):
        return v
    if v in VALS:
        return VALS[v]
    out = v
    for zh, en in SUBS:
        out = out.replace(zh, en)
    return out

def walk(o):
    if isinstance(o, dict):
        return {tkey(k): walk(v) for k, v in o.items()}
    if isinstance(o, list):
        return [walk(x) for x in o]
    return tval(o)

def main():
    jobs = [("composition_and_mechanical.json", "stainless_mechanical_en.json"),
            ("pitting_corrosion_literature.json", "stainless_pitting_en.json")]
    for src, dst in jobs:
        data = json.load(open(os.path.join(SRC, src), encoding="utf-8"))
        out = walk(data)
        json.dump(out, open(os.path.join(OUT, dst), "w", encoding="utf-8"),
                  ensure_ascii=False, indent=2)
        n = len(out) if isinstance(out, list) else 1
        recs = out[0].get("data", []) if isinstance(out, list) and out else []
        print(f"{src} -> {dst}: {len(recs)} records")

if __name__ == "__main__":
    main()
