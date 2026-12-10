"""Compute MET and apply the T3-2 threshold to exported DCQL group results."""

import argparse
import json
import math
from pathlib import Path


def finish_met(groups):
    for group in groups:
        components = (group["sum_px"], group["sum_py"])
        if any(type(component) not in (int, float) or not math.isfinite(component)
               for component in components):
            raise ValueError(f"Expected finite numeric sums for event {group['event_number']}")
        met = math.hypot(*components)
        if met > 50_000:
            yield {"event_number": group["event_number"], "met": met}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("group_results", type=Path, help="JSON array of exported groups")
    args = parser.parse_args()
    groups = json.loads(args.group_results.read_text(encoding="utf-8"))
    print(json.dumps(list(finish_met(groups)), indent=2, allow_nan=False))


if __name__ == "__main__":
    main()
