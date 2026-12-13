"""Check one count with the manuscript tests, optionally expanding the residue.

The default is intentionally incomplete. --expand applies the exhaustive
direct version of the local criterion. Even small expansions can be enormous.
A resource failure is never a NO. Python 3.10+, standard library only.
"""
import argparse
from dataclasses import asdict
import json
from pathlib import Path
import sys

import census
import theta_frame
import cycles

RESEARCH = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(RESEARCH / "uniform-reduction"))
sys.path.insert(0, str(RESEARCH / "2026-11-19/nov19/global"))
import candidates
import decision

LABELS = dict(zip(
    ("G1-W", "G1-beta", "G1-theta", "double-angle", "G1-alpha",
     "G1-other-scalene", "E60", "E120", "F1-120", "I120", "F2-120",
     "F3-120", "F4-120"), census.FAMILIES, strict=True))


def row(obj):
    name = LABELS[obj.branch]
    a, b = obj.parameters
    c = 0 if obj.branch.startswith("G1-") or name == "double" else obj.tile[2]
    return name, a, b, c, obj.multiplier


def test(n, expand=False):
    classic = candidates.classical(n)
    if classic:
        return dict(n=n, status="YES", classical=classic)
    pending = []
    for obj in candidates.enumerate_candidates(n, remove_scale_one=False):
        shape = row(obj)
        if shape[0] in ("W", "beta", "theta", "double") and shape[-1] == 1:
            continue
        for name, rule in census.STAGES:
            outcome = rule(shape) if rule else ("yes" if decision.realizes(shape) else None)
            if outcome == "yes":
                result = dict(n=n, status="YES", stage=name, witness=asdict(obj))
                if rule is theta_frame.construction:
                    family, e, f, _, t = shape
                    scale = t if family == "theta" else t*f
                    result["theta_band_parameters"] = theta_frame.certificate(e, f, scale)
                return result
            if outcome == "reject":
                break
        else:
            pending.append(obj)
    if pending and not expand:
        return dict(n=n, status="RESIDUAL", candidates=[asdict(x) for x in pending])
    checked = 0
    for obj in pending:
        trials, hits = cycles.count(obj.tile, obj.target, n)
        checked += trials
        if hits:
            return dict(n=n, status="YES", witness=asdict(obj), accepted_pairings=hits)
    return dict(n=n, status="NO", expanded_rows=len(pending), checked_pairings=checked)


def controls():
    from check_rows import norm_rows
    tables, _, end = census.census(4096, norm_rows, decision)
    for n in range(1, end+1):
        actual = test(n)["status"]
        if actual != census.status(tables[-1][n]).upper():
            raise ValueError((n, actual, tables[-1][n]))
    for n, expected in [(2695, "YES"), (238, "NO"), (11662, "YES"), (49742, "NO"),
                        (68588, "NO"), (180584, "YES"), (90156, "RESIDUAL"),
                        (3431, "RESIDUAL"), (5063, "RESIDUAL")]:
        if test(n)["status"] != expected:
            raise ValueError((n, expected))
    print(f"Single-count test agrees through {end}. Nine additional controls passed.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("n", type=int, nargs="?")
    group.add_argument("--check", action="store_true")
    parser.add_argument("--expand", action="store_true",
                        help="run all remaining pairings, potentially impractical")
    args = parser.parse_args()
    if not __debug__ or (args.n is not None and args.n < 1):
        parser.error("use positive counts and Python without -O")
    if args.check:
        controls()
    else:
        print(json.dumps(test(args.n, args.expand), indent=2))
