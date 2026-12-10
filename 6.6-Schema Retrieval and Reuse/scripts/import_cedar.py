import argparse
from collections import Counter
import csv
import json
import os
from pathlib import Path
from tempfile import NamedTemporaryFile
from time import sleep
from urllib.error import HTTPError, URLError
from urllib.parse import quote, urlencode, urlsplit
from urllib.request import Request, urlopen


def load_artifacts(root):
    with (root / "data" / "template_manifest.csv").open(encoding="utf-8-sig", newline="") as manifest:
        rows = list(csv.DictReader(manifest))
    if Counter(row["domain"] for row in rows) != {"stainless-steel": 30, "organic-polymer": 30}:
        raise ValueError("The manifest must contain 30 templates per domain.")
    if len({row["experiment_id"] for row in rows}) != 60:
        raise ValueError("Experiment IDs are not unique.")
    for row in rows:
        relative = Path(row["cedar_artifact"])
        path = (root / relative).resolve(strict=True)
        if not path.is_relative_to(root / "baselines" / "CEDAR" / "templates"):
            raise ValueError(f"Artifact outside CEDAR directory: {relative}")
        data = path.read_bytes()
        artifact = json.loads(data)
        if artifact.get("schema:identifier") != row["cedar_schema_identifier"]:
            raise ValueError(f"Unexpected schema identifier in {relative}")
        yield row["experiment_id"], artifact["schema:identifier"], data


def save_state(path, state):
    data = json.dumps(state, indent=2, ensure_ascii=False) + "\n"
    with NamedTemporaryFile(mode="w", encoding="utf-8", dir=path.parent, delete=False) as handle:
        handle.write(data)
        staged = Path(handle.name)
    try:
        staged.replace(path)
    finally:
        staged.unlink(missing_ok=True)


def cedar_request(url, api_key, data=None):
    headers = {"Authorization": f"apiKey {api_key}", "Accept": "application/json"}
    if data is not None:
        headers["Content-Type"] = "application/json"
    request = Request(url, data=data, headers=headers)
    attempts = 4 if data is None else 1
    for attempt in range(attempts):
        try:
            with urlopen(request, timeout=60) as response:
                body = response.read()
                return json.loads(body) if body else {}
        except HTTPError as exc:
            message = f"CEDAR returned HTTP {exc.code}"
            transient = exc.code in {429, 500, 502, 503, 504}
        except (URLError, OSError) as exc:
            message = f"Could not reach CEDAR: {getattr(exc, 'reason', exc)}"
            transient = True
        if not transient or attempt + 1 == attempts:
            raise RuntimeError(message)
        sleep(2 ** attempt)


def import_artifacts(api, folder, path, artifacts, api_key, *, reuse_read_back=False):
    state = {"api": api, "folder_id": folder, "templates": {}}
    if path.exists():
        state = json.loads(path.read_bytes())
        if (state["api"], state["folder_id"]) != (api, folder):
            raise ValueError("The saved import state belongs to another destination.")
    records = state["templates"]
    pending = [key for key, record in records.items() if not record.get("cedar_id")]
    if pending:
        raise ValueError("Previous create not verified. Check the target folder for " + ", ".join(pending))

    for experiment_id, identifier, payload in artifacts:
        if experiment_id not in records:
            records[experiment_id] = {"schema_identifier": identifier, "cedar_id": None}
            save_state(path, state)
            created = cedar_request(api + "/templates?" + urlencode({"folder_id": folder}), api_key, payload)
            cedar_id = created.get("@id")
            if not isinstance(cedar_id, str) or not cedar_id:
                raise ValueError(f"Creation response lacked a CEDAR ID for {experiment_id}.")
            records[experiment_id]["cedar_id"] = cedar_id
            save_state(path, state)
        cedar_id = records[experiment_id]["cedar_id"]
        if reuse_read_back and records[experiment_id].get("verified"):
            continue
        result = cedar_request(f"{api}/templates/{quote(cedar_id, safe='')}", api_key)
        if result.get("@id") != cedar_id or result.get("schema:identifier") != identifier:
            raise ValueError(f"CEDAR read-back did not match {experiment_id}.")
        records[experiment_id]["verified"] = True
        save_state(path, state)
        print(f"Verified {experiment_id}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Check or import the DCQL RQ4 CEDAR library.")
    parser.add_argument("--api", help="Base URL for the private CEDAR REST API")
    parser.add_argument("--folder-id", help="Repository ID of the target CEDAR folder")
    parser.add_argument("--state", type=Path, help="Where to save actual repository IDs")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    artifacts = list(load_artifacts(root))
    if not (args.api or args.folder_id or args.state):
        print(f"Local check passed for {len(artifacts)} CEDAR templates.")
    else:
        key = os.environ.get("CEDAR_API_KEY")
        if not args.api or not args.folder_id or not key:
            parser.error("Import requires --api, --folder-id and CEDAR_API_KEY.")
        api = urlsplit(args.api)
        if api.scheme not in {"http", "https"} or not api.netloc or api.username or api.password or api.query or api.fragment:
            parser.error("Use a CEDAR API base URL without credentials, a query or a fragment.")
        state = args.state or root / ".run" / "cedar_ids.json"
        state.parent.mkdir(parents=True, exist_ok=True)
        import_artifacts(args.api.rstrip("/"), args.folder_id, state, artifacts, key)
