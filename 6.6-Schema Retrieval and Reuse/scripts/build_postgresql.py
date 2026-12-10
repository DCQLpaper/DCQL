from collections import Counter
import json
from pathlib import Path
import sys


DRAFT = "https://json-schema.org/draft/2020-12/schema"
ORDER = {"Table": "_head", "Container": "_ord", "Generator": "_opt"}


def ordered_nodes(group, order_key):
    names = group[order_key]
    assert len(names) == len(set(names))
    assert set(names) == {key for key, val in group.items() if isinstance(val, dict) and "type" in val}
    return [(name, group[name]) for name in names]


def object_schema(group, key, alternative=False):
    nodes = ordered_nodes(group, key)
    schema = {
        "type": "object",
        "properties": {name: field_schema(node) for name, node in nodes},
        "additionalProperties": False,
    }
    if alternative:
        schema["oneOf"] = [{"required": [name]} for name, _ in nodes]
    else:
        required = [name for name, node in nodes if node["r"]]
        if required:
            schema["required"] = required
    return schema


def field_schema(node):
    kind, misc = node["type"], node["misc"]
    if kind == "String":
        return {"type": "string"}
    if kind == "Number":
        schema = {"type": "number"}
        if misc.get("unit"):
            schema["description"] = f"Unit: {misc['unit']}"
        return schema
    if kind == "Range":
        unit = misc.get("unit")
        return {
            "type": "array",
            "prefixItems": [{"type": "number"}, {"type": "number"}],
            "items": False,
            "minItems": 2,
            "description": f"Numeric interval ({unit})" if unit else "Numeric interval",
        }
    if kind == "Choice":
        choices = [*misc["opt"], *(item for group in misc["grp"] for item in group["items"])]
        return {"type": "string", "enum": list(dict.fromkeys(choices))}
    if kind in ("Image", "File"):
        reference = {"type": "string", "format": "uri-reference", "description": f"{kind} reference"}
        return {"type": "array", "items": reference} if misc["multi"] else reference
    if kind == "Array":
        return {"type": "array", "items": field_schema(misc)}
    if kind == "Table":
        return {"type": "array", "items": object_schema(misc, ORDER[kind])}
    if kind in ("Container", "Generator"):
        return object_schema(misc, ORDER[kind], alternative=(kind == "Generator"))
    raise ValueError(f"Unknown template declaration type: {kind!r}")


def source_paths(group, key, parents=()):
    for name, node in ordered_nodes(group, key):
        path = parents + (name,)
        yield path, node["type"]
        while node["type"] == "Array":
            node = node["misc"]
        if node["type"] in ORDER:
            yield from source_paths(node["misc"], ORDER[node["type"]], path)


def jsonschema_paths(schema, parents=()):
    for name, field in schema.get("properties", {}).items():
        path = parents + (name,)
        yield path, field["type"]
        yield from jsonschema_paths(field, path)
    child = schema.get("items")
    if isinstance(child, dict):
        yield from jsonschema_paths(child, parents)


def build(cohort):
    rows = []
    named_fields = numbers = 0
    for item in cohort:
        fields = item["fields"]
        content = fields["content"]
        schema = {
            "$schema": DRAFT, "title": fields["title"], "description": fields["abstract"],
            **object_schema(content, "_ord"),
        }
        source = dict(source_paths(content, "_ord"))
        target = dict(jsonschema_paths(schema))
        assert source.keys() == target.keys()
        assert {path for path, kind in source.items() if kind == "Number"} == {
            path for path, kind in target.items() if kind == "number"
        }
        named_fields += len(source)
        numbers += sum(kind == "Number" for kind in source.values())
        rows.append({
            "template_id": item["template_id"], "domain": item["domain"],
            "category": fields["category"], "schema_doc": schema, "schema_constraints": fields["constraints"],
        })
    assert (named_fields, numbers) == (2972, 979)
    assert len({row["template_id"] for row in rows}) == 60
    assert Counter(row["domain"] for row in rows) == {"stainless-steel": 30, "organic-polymer": 30}
    return rows


if __name__ == "__main__":
    source, output = (Path(path) for path in sys.argv[1:])
    cohort = json.loads(source.read_bytes())
    rows = build(cohort)
    payload = json.dumps(rows, indent=2, ensure_ascii=False, allow_nan=False) + "\n"
    delimiter = "$rq4_jsonschema$"
    assert delimiter not in payload
    sql = (
        "\\set ON_ERROR_STOP on\nSET client_encoding = 'UTF8';\nBEGIN;\n"
        "CREATE TEMP TABLE rq4_jsonschema_input ON COMMIT DROP AS\n"
        "SELECT value AS item FROM jsonb_array_elements(" + delimiter + "\n" + payload + delimiter + "::jsonb);\n\n"
        + Path(__file__).with_name("postgres_jsonschema_layout.sql").read_text(encoding="utf-8") + "\nCOMMIT;\n"
    )
    output.mkdir(exist_ok=True)
    (output / "templates.json").write_bytes(payload.encode("utf-8"))
    (output / "load.sql").write_bytes(sql.encode("utf-8"))
    print("Built 60 JSON Schema documents and a load script. Verified 2972 named paths and 979 number declarations.")
