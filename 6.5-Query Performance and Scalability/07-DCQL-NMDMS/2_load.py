#!/usr/bin/env python3
"""DCQL (NMDMS) — index creation + data import (read-path engine).

Creates one index per collection on the NMDMS read engine and bulk-loads the converted
documents from 1_convert.py. Nested arrays (diagnoses, samples, …; samples, …) are mapped
as `nested` so the path predicates in the queries evaluate per-element.

  biomedical:      cases
  organic-polymer: materials_library, processing_logs, pa6t_library
"""
import json, os, glob
from elasticsearch import Elasticsearch, helpers

HOST = os.environ.get("DCQL_HOST", "http://localhost:9200")
HERE = os.path.dirname(os.path.abspath(__file__))
DOC = os.path.join(HERE, "document")

# Mapping for the repository reproduction. Each nested layer queried by the
# submitted biomedical T3 request must be declared as nested before loading.
BIOMEDICAL_FIELDS = {
    "case_id": {"type": "keyword"},
    "project": {"properties": {"project_id": {"type": "keyword"}}},
    "demographic": {"properties": {"vital_status": {"type": "keyword"}}},
    "diagnoses": {"type": "nested", "properties": {
        "vital_status": {"type": "keyword"},
        "primary_diagnosis": {"type": "text"},
    }},
    "samples": {"type": "nested", "properties": {
        "sample_type": {"type": "keyword"},
        "preservation_method": {"type": "keyword"},
        "portions": {"type": "nested", "properties": {
            "analytes": {"type": "nested", "properties": {
                "analyte_type": {"type": "keyword"},
                "aliquots": {"type": "nested", "properties": {
                    "concentration": {"type": "double"},
                }},
            }},
        }},
    }},
}

# (index, source file, _id field, mapped properties)
INDICES = [
    ("cases", "biomedical/cases.json", "case_id", BIOMEDICAL_FIELDS),
    ("materials_library", "organic-polymer/materials_library.json", None,
     {"samples": {"type": "nested"}}),
    ("processing_logs", "organic-polymer/processing_logs.json", None, {
        "meta": {"properties": {"data_id": {"type": "long"}}},
        "WAXD_result": {"properties": {"alpha_crystallinity": {"type": "double"}}},
    }),
    ("pa6t_library", "organic-polymer/pa6t_library.json", None, {}),
]

def connect():
    es = Elasticsearch(HOST, request_timeout=180,
                       basic_auth=(os.environ.get("DCQL_USER"), os.environ.get("DCQL_PASSWORD"))
                       if os.environ.get("DCQL_PASSWORD") else None)
    if not es.ping():
        raise RuntimeError("Cannot reach the NMDMS read engine; is it running?")
    return es


def create_index(es, name, properties):
    if es.indices.exists(index=name):
        es.indices.delete(index=name)
    es.indices.create(index=name, mappings={"properties": properties} if properties else None)


def load(es, name, src, id_field):
    docs = json.load(open(os.path.join(DOC, src), encoding="utf-8"))
    actions = ({"_op_type": "create", "_index": name,
                **({"_id": d.get(id_field)} if id_field else {}), "_source": d} for d in docs)
    ok, _ = helpers.bulk(es, actions, chunk_size=2000, request_timeout=180)
    print(f"index {name}: loaded {ok} documents")


def main():
    es = connect()
    for name, src, id_field, nested in INDICES:
        create_index(es, name, nested)
        load(es, name, src, id_field)
    for name, *_ in INDICES:
        es.indices.refresh(index=name)


if __name__ == "__main__":
    main()
