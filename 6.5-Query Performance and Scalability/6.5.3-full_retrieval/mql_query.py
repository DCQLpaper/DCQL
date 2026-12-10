"""Parse the repository's MongoDB find and aggregate statements."""

import json
import re


def _strip_comments(text):
    # remove // line comments and /* */ block comments
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    text = re.sub(r"//[^\n]*", "", text)
    return text


def _split_top_level_args(s):
    """Split the top-level comma-separated arguments of a call's (...) body."""
    args, depth, start, in_str, quote = [], 0, 0, False, ""
    for i, ch in enumerate(s):
        if in_str:
            if ch == quote and s[i - 1] != "\\":
                in_str = False
            continue
        if ch in "\"'":
            in_str, quote = True, ch
        elif ch in "([{":
            depth += 1
        elif ch in ")]}":
            depth -= 1
        elif ch == "," and depth == 0:
            args.append(s[start:i])
            start = i + 1
    tail = s[start:]
    if tail.strip():
        args.append(tail)
    return args


def _js_to_json(expr):
    """Best-effort convert a Mongo JS object/array literal to a Python value.

    Handles: unquoted keys ($-prefixed and bare), single quotes, trailing commas.
    The query files use only plain literals (numbers, strings, $-operators), so this is
    sufficient and keeps the published query text as the single source of truth.
    """
    s = expr.strip()
    if not s:
        return {}
    # single -> double quotes (no escaped single quotes appear in the query files)
    s = re.sub(r"'([^']*)'", r'"\1"', s)
    # quote unquoted object keys, including $operators: { $gt: 1 } / { foo: 1 }
    s = re.sub(r'([{,]\s*)([$A-Za-z_][\w$.]*)\s*:', r'\1"\2":', s)
    # remove trailing commas before } or ]
    s = re.sub(r",(\s*[}\]])", r"\1", s)
    return json.loads(s)


CALL_RE = re.compile(r"db\.(\w+)\.(find|aggregate)\s*\((.*)\)\s*;?\s*$", re.S)


def parse_query_file(path):
    """Return (collection, op, payload) where payload is the explain command body
    (minus the leading find/aggregate verb)."""
    raw = _strip_comments(open(path, encoding="utf-8").read()).strip()
    m = CALL_RE.search(raw)
    if not m:
        raise ValueError(f"Could not parse a db.<coll>.find/aggregate(...) call in {path}")
    coll, op, body = m.group(1), m.group(2), m.group(3).strip()

    if op == "find":
        args = _split_top_level_args(body)
        filt = _js_to_json(args[0]) if args else {}
        cmd = {"find": coll, "filter": filt}
        if len(args) >= 2 and args[1].strip():
            cmd["projection"] = _js_to_json(args[1])
        return coll, op, cmd

    # aggregate -- body is a single array literal (the pipeline)
    pipeline = _js_to_json(body)
    return coll, op, {"aggregate": coll, "pipeline": pipeline, "cursor": {}}
