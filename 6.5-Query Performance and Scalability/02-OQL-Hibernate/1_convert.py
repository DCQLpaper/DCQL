#!/usr/bin/env python3
"""Step 1 — raw data -> relational CSVs.

OQL/Hibernate runs over a relational backend, so the raw datasets must first be
flattened into CSV tables. This single script covers BOTH benchmark datasets:

  * medical   (8 relational TCGA tables, streamed from the full clinical +
               biospecimen JSON dump):
               projects, demographics, cases, diagnoses,
               samples, portions, analytes, aliquots
  * material  (5 organic-polymer tables, from the polyamide / processing / pa6t
               JSON):
               materials, processing_cases, waxd_results,
               performance_results, pa6t_simulations

Run `python 2_load.py` afterwards to create the schema and import the CSVs.

The medical path streams the (large) TCGA JSON with ijson to keep memory flat.
The material path mirrors the canonical polymer relational conversion in
../../6.3-Syntactic Conciseness/_polymer_conversion/to_relational.py (same 5 tables, same
columns) while keeping this repo's resilient key-discovery extraction so it can
also run directly over the original polyamide / processing / pa6t JSON dumps.
"""
import argparse
import csv
import json
import os
import re
import sys
from pathlib import Path

try:
    import ijson
except ImportError:
    print("Missing dependency 'ijson'. Please run: pip install ijson")
    sys.exit(1)


PROGRESS_WIDTH = 40

# =========================
# Usually no need to change anything below
# =========================


def safe_float(value):
    if value is None or value == "":
        return None
    if isinstance(value, (int, float)):
        return float(value)
    text = str(value).strip()
    if not text:
        return None
    text = text.replace(",", "")
    match = re.search(r"[-+]?\d+(\.\d+)?", text)
    if not match:
        return None
    try:
        return float(match.group(0))
    except ValueError:
        return None


def safe_str(value):
    if value is None:
        return None
    if isinstance(value, (dict, list)):
        return json.dumps(value, ensure_ascii=False)
    return str(value)


def get_first(obj, keys):
    if not isinstance(obj, dict):
        return None
    for key in keys:
        if key in obj and obj[key] not in (None, ""):
            return obj[key]
    lower_map = {str(k).lower(): k for k in obj.keys()}
    for key in keys:
        real_key = lower_map.get(str(key).lower())
        if real_key is not None and obj[real_key] not in (None, ""):
            return obj[real_key]
    return None


def normalize_key(key):
    return str(key).lower().replace("_", "").replace("-", "").replace(" ", "")


def find_value_recursive(obj, keys):
    target_keys = {normalize_key(k) for k in keys}
    if isinstance(obj, dict):
        for key, value in obj.items():
            if normalize_key(key) in target_keys and value not in (None, ""):
                return value
        for value in obj.values():
            found = find_value_recursive(value, keys)
            if found not in (None, ""):
                return found
    elif isinstance(obj, list):
        for item in obj:
            found = find_value_recursive(item, keys)
            if found not in (None, ""):
                return found
    return None


def find_objects_by_key_keyword(obj, keywords):
    results = []
    keyword_set = [k.lower() for k in keywords]

    def walk(x):
        if isinstance(x, dict):
            joined_keys = " ".join(str(k).lower() for k in x.keys())
            joined_values = " ".join(
                str(v).lower()
                for v in x.values()
                if isinstance(v, (str, int, float))
            )
            full_text = joined_keys + " " + joined_values
            if any(k in full_text for k in keyword_set):
                results.append(x)
            for v in x.values():
                walk(v)
        elif isinstance(x, list):
            for item in x:
                walk(item)

    walk(obj)
    return results


def detect_category(item, source_file):
    text = json.dumps(item, ensure_ascii=False).lower() + " " + source_file.lower()
    if '\u534a\u82b3\u9999' in text or "semi" in text or "pa6t" in text:
        return "Semi-Aromatic"
    if '\u5168\u82b3\u9999' in text or "aramid" in text or "kevlar" in text:
        return "Fully-Aromatic"
    if '\u8102\u80aa' in text or "aliphatic" in text or "pa66" in text or "pa6" in text:
        return "Aliphatic"
    return None


def make_id(prefix, index):
    return f"{prefix}_{index:08d}"


class ProgressFile:
    """File wrapper for ijson that prints a read-progress bar."""

    def __init__(self, path, label, binary=True):
        self.path = Path(path)
        self.label = label
        self.binary = binary
        self.total_size = os.path.getsize(self.path)
        self.read_size = 0
        self.last_percent = -1
        mode = "rb" if binary else "r"
        if binary:
            self.file = open(self.path, mode)
        else:
            self.file = open(self.path, mode, encoding="utf-8", newline="")

    def read(self, size=-1):
        chunk = self.file.read(size)
        if chunk:
            if self.binary:
                self.read_size += len(chunk)
            else:
                self.read_size += len(chunk.encode("utf-8"))
            self.show_progress()
        return chunk

    def show_progress(self):
        if self.total_size <= 0:
            return
        percent = int(self.read_size * 100 / self.total_size)
        if percent != self.last_percent:
            self.last_percent = percent
            filled = int(PROGRESS_WIDTH * percent / 100)
            bar = "█" * filled + "-" * (PROGRESS_WIDTH - filled)
            sys.stdout.write(f"\rReading {self.label}: |{bar}| {percent:3d}%")
            sys.stdout.flush()

    def close(self):
        self.file.close()
        sys.stdout.write("\n")
        sys.stdout.flush()


def open_csv_writer(output_dir, filename, fieldnames):
    path = output_dir / filename
    f = path.open("w", newline="", encoding="utf-8")
    writer = csv.DictWriter(f, fieldnames=fieldnames, extrasaction="ignore")
    writer.writeheader()
    return f, writer


def iter_json_items(path, label):
    """Yield top-level array items, streaming when possible, else fall back."""
    pf = ProgressFile(path, label)
    try:
        try:
            for item in ijson.items(pf, "item"):
                yield item
        except ijson.common.IncompleteJSONError:
            raise
        except Exception:
            pf.close()
            with open(path, "r", encoding="utf-8") as f:
                data = json.load(f)
            if isinstance(data, list):
                for item in data:
                    yield item
            elif isinstance(data, dict):
                for key in ["data", "items", "records", "results"]:
                    if isinstance(data.get(key), list):
                        for item in data[key]:
                            yield item
                        return
                yield data
            return
    finally:
        try:
            pf.close()
        except Exception:
            pass


# -------------------------------------------------------------------------
# medical (TCGA) — 8 relational tables, streamed
# -------------------------------------------------------------------------

def convert_medical(medical_json, output_dir):
    if not medical_json.exists():
        print(f"Skipping medical: {medical_json.resolve()} not found")
        return

    print(f"\n=== medical dataset: {medical_json.resolve()} -> 8 relational tables ===")

    csv_files = []
    projects_f, projects_writer = open_csv_writer(
        output_dir, "projects.csv", ["project_id"])
    csv_files.append(projects_f)

    demographics_f, demographics_writer = open_csv_writer(
        output_dir, "demographics.csv",
        ["demographic_id", "case_id", "gender", "race", "ethnicity",
         "vital_status", "sex_at_birth", "age_at_index"])
    csv_files.append(demographics_f)

    cases_f, cases_writer = open_csv_writer(
        output_dir, "cases.csv",
        ["case_id", "primary_site", "disease_type", "submitter_id",
         "state", "project_id", "demographic_id"])
    csv_files.append(cases_f)

    diagnoses_f, diagnoses_writer = open_csv_writer(
        output_dir, "diagnoses.csv",
        ["diagnosis_id", "case_id", "primary_diagnosis", "vital_status",
         "age_at_diagnosis", "morphology", "classification_of_tumor",
         "tumor_grade", "tissue_or_organ_of_origin"])
    csv_files.append(diagnoses_f)

    samples_f, samples_writer = open_csv_writer(
        output_dir, "samples.csv",
        ["sample_id", "case_id", "sample_type", "tissue_type",
         "specimen_type", "tumor_descriptor", "preservation_method"])
    csv_files.append(samples_f)

    portions_f, portions_writer = open_csv_writer(
        output_dir, "portions.csv",
        ["portion_id", "sample_id", "portion_number", "is_ffpe"])
    csv_files.append(portions_f)

    analytes_f, analytes_writer = open_csv_writer(
        output_dir, "analytes.csv",
        ["analyte_id", "portion_id", "analyte_type", "concentration"])
    csv_files.append(analytes_f)

    aliquots_f, aliquots_writer = open_csv_writer(
        output_dir, "aliquots.csv",
        ["aliquot_id", "analyte_id", "submitter_id", "state",
         "concentration", "aliquot_quantity", "aliquot_volume"])
    csv_files.append(aliquots_f)

    seen_projects = set()
    counts = {k: 0 for k in [
        "cases", "projects", "demographics", "diagnoses",
        "samples", "portions", "analytes", "aliquots"]}

    pf = ProgressFile(medical_json, "db.json")
    try:
        for case in ijson.items(pf, "item"):
            case_id = case.get("case_id")
            if not case_id:
                continue

            project = case.get("project") or {}
            project_id = project.get("project_id")
            demographic = case.get("demographic") or {}
            demographic_id = demographic.get("demographic_id")

            if project_id and project_id not in seen_projects:
                projects_writer.writerow({"project_id": project_id})
                seen_projects.add(project_id)
                counts["projects"] += 1

            if demographic_id:
                demographics_writer.writerow({
                    "demographic_id": demographic_id,
                    "case_id": case_id,
                    "gender": demographic.get("gender"),
                    "race": demographic.get("race"),
                    "ethnicity": demographic.get("ethnicity"),
                    "vital_status": demographic.get("vital_status"),
                    "sex_at_birth": demographic.get("sex_at_birth"),
                    "age_at_index": demographic.get("age_at_index"),
                })
                counts["demographics"] += 1

            cases_writer.writerow({
                "case_id": case_id,
                "primary_site": case.get("primary_site"),
                "disease_type": case.get("disease_type"),
                "submitter_id": case.get("submitter_id"),
                "state": case.get("state"),
                "project_id": project_id,
                "demographic_id": demographic_id,
            })
            counts["cases"] += 1

            for diagnosis in case.get("diagnoses") or []:
                diagnosis_id = diagnosis.get("diagnosis_id")
                if not diagnosis_id:
                    continue
                diagnoses_writer.writerow({
                    "diagnosis_id": diagnosis_id,
                    "case_id": case_id,
                    "primary_diagnosis": diagnosis.get("primary_diagnosis"),
                    "vital_status": diagnosis.get("vital_status"),
                    "age_at_diagnosis": diagnosis.get("age_at_diagnosis"),
                    "morphology": diagnosis.get("morphology"),
                    "classification_of_tumor": diagnosis.get("classification_of_tumor"),
                    "tumor_grade": diagnosis.get("tumor_grade"),
                    "tissue_or_organ_of_origin": diagnosis.get("tissue_or_organ_of_origin"),
                })
                counts["diagnoses"] += 1

            for sample in case.get("samples") or []:
                sample_id = sample.get("sample_id")
                if not sample_id:
                    continue
                samples_writer.writerow({
                    "sample_id": sample_id,
                    "case_id": case_id,
                    "sample_type": sample.get("sample_type"),
                    "tissue_type": sample.get("tissue_type"),
                    "specimen_type": sample.get("specimen_type"),
                    "tumor_descriptor": sample.get("tumor_descriptor"),
                    "preservation_method": sample.get("preservation_method"),
                })
                counts["samples"] += 1

                for portion in sample.get("portions") or []:
                    portion_id = portion.get("portion_id")
                    if not portion_id:
                        continue
                    portions_writer.writerow({
                        "portion_id": portion_id,
                        "sample_id": sample_id,
                        "portion_number": portion.get("portion_number"),
                        "is_ffpe": portion.get("is_ffpe"),
                    })
                    counts["portions"] += 1

                    for analyte in portion.get("analytes") or []:
                        analyte_id = analyte.get("analyte_id")
                        if not analyte_id:
                            continue
                        analytes_writer.writerow({
                            "analyte_id": analyte_id,
                            "portion_id": portion_id,
                            "analyte_type": analyte.get("analyte_type"),
                            "concentration": safe_float(analyte.get("concentration")),
                        })
                        counts["analytes"] += 1

                        for aliquot in analyte.get("aliquots") or []:
                            aliquot_id = aliquot.get("aliquot_id")
                            if not aliquot_id:
                                continue
                            aliquots_writer.writerow({
                                "aliquot_id": aliquot_id,
                                "analyte_id": analyte_id,
                                "submitter_id": aliquot.get("submitter_id"),
                                "state": aliquot.get("state"),
                                "concentration": safe_float(aliquot.get("concentration")),
                                "aliquot_quantity": safe_float(aliquot.get("aliquot_quantity")),
                                "aliquot_volume": safe_float(aliquot.get("aliquot_volume")),
                            })
                            counts["aliquots"] += 1

            if counts["cases"] % 1000 == 0:
                for f in csv_files:
                    f.flush()
    finally:
        pf.close()
        for f in csv_files:
            f.close()

    print("medical conversion complete:")
    for k in ["cases", "projects", "demographics", "diagnoses",
              "samples", "portions", "analytes", "aliquots"]:
        print(f"  {k:13s} {counts[k]}")


# -------------------------------------------------------------------------
# material (organic-polymer) — 5 relational tables
# -------------------------------------------------------------------------

def parse_materials(writer, material_json):
    count = 0
    if not material_json.exists():
        print(f"Skipping: {material_json} not found")
        return count
    print(f"\nProcessing the base material property library: {material_json}")
    for index, item in enumerate(iter_json_items(material_json, "polyamide.json"), start=1):
        if not isinstance(item, dict):
            continue
        material_id = get_first(item, [
            "material_id", "id", "_id", "pid", "PID", '\u7f16\u53f7', '\u805a\u5408\u7269\u7f16\u53f7'
        ]) or make_id("mat", index)
        name = find_value_recursive(item, [
            "name", "Name", '\u5316\u5b66\u540d\u79f0', '\u540d\u79f0', "material_name", "polymer_name"])
        smiles = find_value_recursive(item, [
            "smiles", "SMILES", "repeatUnitSmiles", "repeat_unit_smiles",
            '\u91cd\u590d\u5355\u5143SMILES', '\u5316\u5b66\u7ed3\u6784'])
        repeat_unit_smiles = find_value_recursive(item, [
            "repeatUnitSmiles", "repeat_unit_smiles", '\u91cd\u590d\u5355\u5143SMILES'])
        pid = find_value_recursive(item, ["pid", "PID", "polymer_id", '\u805a\u5408\u7269\u7f16\u53f7'])
        category = find_value_recursive(item, [
            "category", '\u7c7b\u522b', '\u7c7b\u578b', "material_type", "polyamide_type"
        ]) or detect_category(item, material_json.name)
        writer.writerow({
            "material_id": safe_str(material_id),
            "name": safe_str(name),
            "smiles": safe_str(smiles),
            "repeat_unit_smiles": safe_str(repeat_unit_smiles),
            "pid": safe_str(pid),
            "category": safe_str(category),
            "average_mw": safe_float(find_value_recursive(item, [
                "averageMW", "average_mw", "Mn", "Mw", '\u5206\u5b50\u91cf', '\u6570\u5747\u5206\u5b50\u91cf'])),
            "tensile_modulus": safe_float(find_value_recursive(item, [
                "tensileModulus", "tensile_modulus", '\u62c9\u4f38\u6a21\u91cf'])),
            "tensile_strength": safe_float(find_value_recursive(item, [
                "tensileStrength", "tensile_strength", '\u62c9\u4f38\u5f3a\u5ea6'])),
            "thermal_decomposition": safe_float(find_value_recursive(item, [
                "thermalDecomposition", "thermal_decomposition", '\u70ed\u5206\u89e3\u6e29\u5ea6'])),
            "glass_temperature": safe_float(find_value_recursive(item, [
                "glassTemperature", "glass_temperature", "Tg", '\u73bb\u7483\u5316\u8f6c\u53d8\u6e29\u5ea6'])),
            "melting_temperature": safe_float(find_value_recursive(item, [
                "meltingTemperature", "melting_temperature", "Tm", '\u7194\u70b9', '\u7194\u878d\u6e29\u5ea6'])),
            "heat_deflection_temperature": safe_float(find_value_recursive(item, [
                "heatDeflectionTemperature", "heat_deflection_temperature", "HDT", '\u70ed\u53d8\u5f62\u6e29\u5ea6'])),
            "raw_source": material_json.name,
        })
        count += 1
    return count


def parse_processing(processing_writer, waxd_writer, performance_writer, processing_json):
    counts = {"processing_cases": 0, "waxd_results": 0, "performance_results": 0}
    if not processing_json.exists():
        print(f"Skipping: {processing_json} not found")
        return counts
    print(f"\nProcessing the processing-structure-performance data: {processing_json}")
    for index, item in enumerate(iter_json_items(processing_json, "processing.json"), start=1):
        if not isinstance(item, dict):
            continue
        process_id = get_first(item, [
            "process_id", "processing_id", "id", "_id", '\u7f16\u53f7', '\u5b9e\u9a8c\u7f16\u53f7'
        ]) or make_id("proc", index)
        sample_no = find_value_recursive(item, [
            "sample_no", "sampleNo", "sample_id", '\u6837\u54c1\u7f16\u53f7', '\u724c\u53f7', "number"])
        material_name = find_value_recursive(item, [
            "material_name", "material", "polymer", "name", '\u6750\u6599\u540d\u79f0', '\u6811\u8102\u540d\u79f0'])
        material_id = find_value_recursive(item, [
            "material_id", "pid", "PID", '\u805a\u5408\u7269\u7f16\u53f7'])
        formulation = find_value_recursive(item, [
            "formulation", "composition", '\u914d\u65b9', '\u7ec4\u6210', '\u914d\u6bd4'])

        processing_writer.writerow({
            "process_id": safe_str(process_id),
            "material_name": safe_str(material_name),
            "material_id": safe_str(material_id),
            "sample_no": safe_str(sample_no),
            "formulation": safe_str(formulation),
            "speed": safe_float(find_value_recursive(item, [
                "speed", '\u6ce8\u5c04\u901f\u5ea6', '\u5c04\u51fa\u901f\u5ea6'])),
            "pressure": safe_float(find_value_recursive(item, [
                "pressure", '\u4fdd\u538b\u538b\u529b', '\u538b\u529b'])),
            "pressure_time": safe_float(find_value_recursive(item, [
                "pressure_time", "holding_time", '\u4fdd\u538b\u65f6\u95f4'])),
            "cooling_temperature": safe_float(find_value_recursive(item, [
                "cooling_temperature", "mold_temperature", '\u51b7\u5374\u6e29\u5ea6', '\u6a21\u5177\u6e29\u5ea6'])),
            "cooling_time": safe_float(find_value_recursive(item, [
                "cooling_time", '\u51b7\u5374\u65f6\u95f4'])),
            "injection_rate": safe_float(find_value_recursive(item, [
                "injection_rate", "injectionRate", '\u6ce8\u5c04\u901f\u7387', '\u6ce8\u5c04\u901f\u5ea6', "speed"])),
            "processing_temperature": safe_float(find_value_recursive(item, [
                "processing_temperature", "processingTemperature", '\u52a0\u5de5\u6e29\u5ea6', '\u7194\u4f53\u6e29\u5ea6'])),
            "raw_source": processing_json.name,
        })
        counts["processing_cases"] += 1

        waxd_objects = find_objects_by_key_keyword(item, [
            "waxd", "wide-angle", "x-ray", '\u7ed3\u6676', '\u6676\u7c92', '\u884d\u5c04'])
        if not waxd_objects:
            waxd_objects = [item]

        written_waxd = False
        for waxd_index, waxd in enumerate(waxd_objects, start=1):
            quality_value = find_value_recursive(waxd, [
                "quality_value", "qualityValue", "value", '\u6570\u503c', '\u8d28\u91cf\u6570\u503c', '\u7ed3\u6676\u5ea6'])
            crystallinity = find_value_recursive(waxd, ["crystallinity", '\u7ed3\u6676\u5ea6'])
            if quality_value is None and crystallinity is None and not written_waxd:
                quality_value = find_value_recursive(item, [
                    "quality_value", "qualityValue", "value", '\u6570\u503c', '\u8d28\u91cf\u6570\u503c'])
            if quality_value is None and crystallinity is None:
                continue
            waxd_writer.writerow({
                "waxd_id": f"{process_id}_waxd_{waxd_index}",
                "process_id": safe_str(process_id),
                "sample_no": safe_str(sample_no),
                "pa_content": safe_float(find_value_recursive(waxd, [
                    'PA6T\u542b\u91cf', "pa6t_content", "PA6T_content", '\u542b\u91cf'])),
                "waxd_peak": safe_str(find_value_recursive(waxd, [
                    "waxd_peak", "peak", '\u5cf0', '\u884d\u5c04\u5cf0'])),
                "crystallinity": safe_float(crystallinity),
                "crystal_size": safe_float(find_value_recursive(waxd, [
                    "crystal_size", '\u6676\u7c92\u5c3a\u5bf8'])),
                "orientation": safe_float(find_value_recursive(waxd, [
                    "orientation", '\u53d6\u5411\u5ea6', '\u53d6\u5411'])),
                "quality_value": safe_float(quality_value),
                "raw_value": safe_str(quality_value),
            })
            counts["waxd_results"] += 1
            written_waxd = True

        performance_writer.writerow({
            "performance_id": f"{process_id}_perf",
            "process_id": safe_str(process_id),
            "sample_no": safe_str(sample_no),
            "tensile_strength": safe_float(find_value_recursive(item, [
                "tensileStrength", "tensile_strength", '\u62c9\u4f38\u5f3a\u5ea6'])),
            "tensile_modulus": safe_float(find_value_recursive(item, [
                "tensileModulus", "tensile_modulus", '\u62c9\u4f38\u6a21\u91cf'])),
            "elongation": safe_float(find_value_recursive(item, [
                "elongation", '\u65ad\u88c2\u4f38\u957f\u7387', '\u4f38\u957f\u7387'])),
            "impact_strength": safe_float(find_value_recursive(item, [
                "impactStrength", "impact_strength", '\u51b2\u51fb\u5f3a\u5ea6'])),
            "composite_mechanical_property": safe_float(find_value_recursive(item, [
                "compositeMechanicalProperty", '\u590d\u5408\u6750\u6599\u529b\u5b66\u6027\u80fd', '\u529b\u5b66\u6027\u80fd'])),
            "raw_source": processing_json.name,
        })
        counts["performance_results"] += 1
    return counts


def parse_pa6t(writer, pa6t_json):
    count = 0
    if not pa6t_json.exists():
        print(f"Skipping: {pa6t_json} not found")
        return count
    print(f"\nProcessing the PA6T micromechanics data: {pa6t_json}")
    for index, item in enumerate(iter_json_items(pa6t_json, "pa6t.json"), start=1):
        if not isinstance(item, dict):
            continue
        simulation_id = get_first(item, [
            "simulation_id", "id", "_id", '\u7f16\u53f7', '\u5b9e\u9a8c\u7f16\u53f7'
        ]) or make_id("sim", index)
        writer.writerow({
            "simulation_id": safe_str(simulation_id),
            "pa6t_content": safe_float(find_value_recursive(item, [
                "pa6t_content", 'PA6T\u542b\u91cf', "PA6T_content", '\u542b\u91cf'])),
            "temperature": safe_float(find_value_recursive(item, [
                "temperature", "Temperature", '\u6e29\u5ea6', "T"])),
            "density": safe_float(find_value_recursive(item, [
                "density", "Density", '\u5bc6\u5ea6'])),
            "energy": safe_float(find_value_recursive(item, [
                "energy", "Energy", '\u80fd\u91cf'])),
            "transition_temperature": safe_float(find_value_recursive(item, [
                "transition_temperature", "Tg", '\u73bb\u7483\u5316\u8f6c\u53d8\u6e29\u5ea6', '\u8f6c\u53d8\u6e29\u5ea6'])),
            "raw_source": pa6t_json.name,
        })
        count += 1
    return count


def convert_material(material_json, processing_json, pa6t_json, output_dir):
    print("\n=== material dataset -> 5 relational tables ===")

    csv_files = []
    materials_f, materials_writer = open_csv_writer(
        output_dir, "materials.csv",
        ["material_id", "name", "smiles", "repeat_unit_smiles", "pid",
         "category", "average_mw", "tensile_modulus", "tensile_strength",
         "thermal_decomposition", "glass_temperature", "melting_temperature",
         "heat_deflection_temperature", "raw_source"])
    csv_files.append(materials_f)

    processing_f, processing_writer = open_csv_writer(
        output_dir, "processing_cases.csv",
        ["process_id", "material_name", "material_id", "sample_no",
         "formulation", "speed", "pressure", "pressure_time",
         "cooling_temperature", "cooling_time", "injection_rate",
         "processing_temperature", "raw_source"])
    csv_files.append(processing_f)

    waxd_f, waxd_writer = open_csv_writer(
        output_dir, "waxd_results.csv",
        ["waxd_id", "process_id", "sample_no", "pa_content", "waxd_peak",
         "crystallinity", "crystal_size", "orientation", "quality_value",
         "raw_value"])
    csv_files.append(waxd_f)

    performance_f, performance_writer = open_csv_writer(
        output_dir, "performance_results.csv",
        ["performance_id", "process_id", "sample_no", "tensile_strength",
         "tensile_modulus", "elongation", "impact_strength",
         "composite_mechanical_property", "raw_source"])
    csv_files.append(performance_f)

    pa6t_f, pa6t_writer = open_csv_writer(
        output_dir, "pa6t_simulations.csv",
        ["simulation_id", "pa6t_content", "temperature", "density",
         "energy", "transition_temperature", "raw_source"])
    csv_files.append(pa6t_f)

    try:
        material_count = parse_materials(materials_writer, material_json)
        processing_counts = parse_processing(
            processing_writer, waxd_writer, performance_writer, processing_json)
        pa6t_count = parse_pa6t(pa6t_writer, pa6t_json) if pa6t_json is not None else 0
    finally:
        for f in csv_files:
            f.close()

    print("material conversion complete:")
    print(f"  materials           {material_count}")
    print(f"  processing_cases    {processing_counts['processing_cases']}")
    print(f"  waxd_results        {processing_counts['waxd_results']}")
    print(f"  performance_results {processing_counts['performance_results']}")
    print(f"  pa6t_simulations    {pa6t_count}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dataset", choices=("all", "biomedical", "organic-polymer"),
                        default="all", help="Dataset to process (default: all)")
    parser.add_argument("--biomedical-json", type=Path, help="Merged TCGA JSON")
    parser.add_argument("--materials-json", type=Path, help="Organic-polymer material JSON")
    parser.add_argument("--processing-json", type=Path, help="Organic-polymer processing JSON")
    parser.add_argument("--pa6t-json", type=Path, help="Optional PA6T simulation JSON")
    parser.add_argument("--output", type=Path, default=Path("csv_output"))
    args = parser.parse_args()
    biomedical = args.dataset != "organic-polymer"
    polymer = args.dataset != "biomedical"
    inputs = [(biomedical, "biomedical", args.biomedical_json),
              (polymer, "materials", args.materials_json), (polymer, "processing", args.processing_json),
              (polymer and args.pa6t_json is not None, "pa6t", args.pa6t_json)]
    for needed, name, path in inputs:
        if needed and (path is None or not path.is_file()):
            parser.error(f"supply an existing --{name}-json file")

    args.output.mkdir(parents=True, exist_ok=True)
    print(f"Output directory: {args.output.resolve()}")
    if biomedical:
        convert_medical(args.biomedical_json, args.output)
    if polymer:
        convert_material(args.materials_json, args.processing_json, args.pa6t_json, args.output)


if __name__ == "__main__":
    main()
