#!/usr/bin/env python3
"""Count distinct integers reached by successive arithmetic tests for Erdős 634.

Python 3.10+, standard library and this checkout only. Run from any directory.
The counts assume the indicated mathematical inputs. No tiling search or proof
of those inputs is performed. A surviving row asserts no existence. Reference
tables are consulted only after the census and cannot affect its decisions.

Paths in source references are relative to research/.
"""
import argparse
from array import array
from collections import defaultdict
from hashlib import sha256
import json
from math import gcd, isqrt
from pathlib import Path
import sys

import theta_frame


FAMILIES = (
    "W", "beta", "theta", "double", "alpha", "Paliy",
    "equilateral60", "equilateral120", "F1", "iso120", "F2", "F3", "F4",
)
BIT = {name: 1 << i for i, name in enumerate(FAMILIES)}
YES = 1 << len(FAMILIES)


def classical(X):
    """Include the square case by allowing a zero summand."""
    numbers = {a*a + b*b for a in range(isqrt(X)+1)
               for b in range(a, isqrt(X-a*a)+1)}
    numbers.discard(0)
    for d in (3, 6):
        numbers.update(d*t*t for t in range(1, isqrt(X//d)+1))
    return numbers


def generate(X, norm_rows):
    """Forward enumeration of the rows used in nov19/global/decision.py.

    The nine product rows include their primitive scales. The other four
    require t >= 2 by the inputs of 2026-11-19/continuation/RESULTS.md §1.
    No bound on vertex coordinates or numbers of distinct rotations is used.
    """
    for d, rows in norm_rows(X).items():
        for family, a, b, c in rows:
            for t in range(1, isqrt(X//d)+1):
                yield d*t*t, (family, a, b, c, t)
    # For W/beta, d = Dv² - u² > v² and d <= X/4.
    top = X//4
    for v in range(2, isqrt(top)+1):
        for u in range(1, v):
            if gcd(u, v) == 1:
                for family, D in (("W", 2), ("beta", 3)):
                    d = D*v*v - u*u
                    for t in range(2, isqrt(X//d)+1):
                        yield d*t*t, (family, u, v, 0, t)
    # For theta/double, 2v-1 <= d = v²-u² <= X/4.
    for v in range(2, (top+1)//2+1):
        first = 1 if v*v <= top else 1 + isqrt(v*v-top-1)
        for u in range(first, v):
            if gcd(u, v) == 1:
                d = v*v - u*u
                for t in range(2, isqrt(X//d)+1):
                    yield d*t*t, ("theta", u, v, 0, t)
                    if v < 2*u:
                        yield d*t*t, ("double", u, v, 0, t)


def boundary(row):
    """Bonfioli's necessary conditions, then his six-piece construction.

    See 2026-11-19/{continuation/RESULTS.md §5, next/norm91/RESULT.md,
    next/global/NORM_ROTATION.md}. A rejection concerns this row only.
    """
    family, u, v, _, t = row
    if family == "theta" and (t*u//v)*(v-u) < v:
        return "reject"
    if family == "double" and (t-1)*(v-u) < u:
        return "reject"
    if family == "W" and (t*u < v or (2*u >= v and t*(v-u) < v)):
        return "reject"
    if family == "beta" and 2*t*u < v:
        return "reject"
    if family in ("W", "beta") and t*u >= v and (t-1)*(v-u) >= v:
        return "yes"


def parameters(a, b, c):
    a, b = max(a, b), min(a, b)
    h = gcd(a+c, b)
    u, v = (a+c)//h, b//h
    return u, v, gcd(3, u-v)


def staircase(a, b, c):
    u, v, g = parameters(a, b, c)
    return u <= 4*v*(v-1 if g == 3 and v % 3 == 2 else v)


def unit(row):
    """Earlier unit tilings extend to all multipliers by grid refinement."""
    family, a, b, c, _ = row
    # 2026-11-20/semiprimes/staircase/SHARP_STAIRCASE.md
    if family == "F2" and staircase(a, b, c):
        return "yes"
    # universal-closure-oct8/global/F3_UNIFORM_CONE.md (ordered a,b)
    if family == "F3" and 1139*a < 2725*b:
        return "yes"


def large(row):
    """Evaluate the additional F2/F3 t >= 3 implication separately."""
    family, _, _, _, t = row
    if family in ("F2", "F3") and t >= 3:
        return "yes"


def small(row):
    """Additional F2/F3 implications at t=2 and for the F3 unit transfer."""
    family, a, b, c, t = row
    if family not in ("F2", "F3"):
        return
    if t == 2:
        u, v, g = parameters(a, b, c)
        if not (v == 1 and g == 3 and u >= 28):
            return "yes"
    if family == "F3" and staircase(a, b, c):
        return "yes"


def beta_band(row):
    """Bonfioli's band theorem and the e = 1 equality case. See EXTERNAL.md."""
    family, e, f, _, t = row
    if family == "beta" and (2*t-1)*e < f:
        return "reject"


def beta_apex(row):
    """Necessary scale from ../beta2/BAND.md, with strict integer rejection."""
    family, e, f, _, scale = row
    if family == "beta" and scale*(f*f-e*e) < f*(e+1):
        return "reject"


def double_three(row):
    """Double-angle winding obstruction. See DOUBLE_THREE.md."""
    family, _, _, _, scale = row
    if family == "double" and scale <= 3:
        return "reject"


def double_four(row):
    """Double-angle scale four. See DOUBLE_FOUR_FINISH.md."""
    family, u, v, _, scale = row
    if family == "double" and scale == 4:
        return "reject"


def double_five(row):
    """Double-angle scale five. See DOUBLE_FIVE_BAND.md."""
    family, u, v, _, scale = row
    if family == "double" and scale == 5 and 5*v < 7*u:
        return "reject"


def double_five_cut(row):
    """Refined scale-five condition. See DOUBLE_FIVE_CUT.md."""
    family, u, v, _, scale = row
    if family == "double" and scale == 5 and 2*v < 3*u:
        return "reject"


def beta_height(row):
    """A full walk through prefix f-1. See ../beta2/HEIGHT_BOUND.md."""
    family, e, f, _, scale = row
    if family == "beta" and scale*(f*f-e*e) < f*f:
        return "reject"


def beta_border(row):
    """Exclude floor(2b/f)=f. See ../beta2/EXACT_HEIGHT.md."""
    family, e, f, _, scale = row
    if family == "beta" and scale == 2 and f*f <= 2*(f*f-e*e) < f*(f+1):
        return "reject"


def beta_descent(row):
    """Rational exclusions proved in ../beta2/DESCENT.md."""
    family, e, f, _, scale = row
    if family == "beta" and scale == 2 and 50000*e >= 33547*f:
        return "reject"


def beta_margin(row):
    """A lower bound for the excess descent cost. See ../beta2/MARGIN.md."""
    family, e, f, _, scale = row
    if family == "beta" and scale == 2 and 50000*e+11250 >= 33547*f:
        return "reject"


def beta_split(row):
    """Separate contributions from all prefix components. See ../beta2/SPLIT.md."""
    family, e, f, _, scale = row
    if family == "beta" and scale == 2 and 5000*e+1219 >= 3353*f:
        return "reject"


def beta_two_thirds(row):
    """Opposite axial signs require more than the available area. See TWO_THIRDS.md."""
    family, e, f, _, scale = row
    if family == "beta" and scale == 2 and 3*e >= 2*f:
        return "reject"


def beta_quartic(row):
    """A strict condition from the phase counts in ../beta2/QUARTIC.md."""
    family, e, f, _, scale = row
    if (family == "beta" and scale == 2 and
            4*e**4 - 11*e*e*f*f + 4*f**4 <= f*(2*f*f-e*e)):
        return "reject"


def beta_walk(row):
    """Refined walk in the upper beta sector. See ../beta2/LONG_RUN.md."""
    family, e, f, _, scale = row
    if family == "beta" and scale == 2 and 2*e*e > f*f and 2*(f*f-e*e) < f*(e+3):
        return "reject"


# Each stage adds a row test. Return 'yes', 'reject' or None. The first
# decisive answer on one row persists. Different rows for N are alternatives.
BASE_STAGES = (
    ("Base", None),
    ("Boundary", boundary),
    ("Earlier units", unit),
    ("F2/F3 t >= 3", large),
    ("F2/F3 small", small),
    ("Beta band", beta_band),
)
APEX_STAGES = BASE_STAGES + (("Beta apex", beta_apex),)
EXCLUSION_STAGES = APEX_STAGES + (("Double 3", double_three), ("Double 4", double_four),
                        ("Double 5", double_five), ("Beta walk", beta_walk),
                        ("Beta height", beta_height), ("Beta border", beta_border),
                        ("Beta descent", beta_descent), ("Beta margin", beta_margin))
QUARTIC_STAGES = EXCLUSION_STAGES + (("Theta frame", theta_frame.construction),
                             ("Beta split", beta_split),
                             ("Beta two thirds", beta_two_thirds),
                             ("Beta quartic", beta_quartic))
STAGES = QUARTIC_STAGES + (("Double 5 cut", double_five_cut),)


def census(X, norm_rows, decision):
    # Each array encodes the union of surviving family bits, with YES
    # overriding all those bits. Zero means no row survived this stage.
    views = [array("H", [0]) * (X+1) for _ in STAGES]
    simple = classical(X)
    for n in simple:
        for table in views:
            table[n] = YES

    # Check a prefix against independent divisor inversion for every row,
    # including rows for integers already decided by a classical construction.
    test_end = min(4096, X)
    samples = defaultdict(set)
    for n, row in generate(X, norm_rows):
        if n <= test_end:
            samples[n].add(row)
        if n in simple:
            continue
        # decision.realizes is the November constructive test only.
        # Deliberately avoid decision.classify and all point lookups.
        yes = decision.realizes(row)
        for (_, rule), table in zip(STAGES, views):
            if not yes and rule is not None:
                result = rule(row)
                if result == "reject":
                    break
                yes = result == "yes"
            table[n] |= YES if yes else BIT[row[0]]
    for n in range(1, test_end+1):
        inverse = set(decision.residual_shapes(n, decision.factors(n)))
        if inverse != samples[n]:
            raise ValueError(("enumeration mismatch", n, inverse ^ samples[n]))
    return views, len(simple), test_end


def status(mask):
    if mask & YES:
        return "YES"
    return "residual" if mask else "NO"


def controls(root, table):
    """Contradictions alone are errors. A reference may resolve a residual."""
    old = root / "research/2026-11-19/next/global/census279.json"
    count, reproduced = 0, 0

    def compare(n, reference):
        nonlocal count, reproduced
        if n >= len(table):
            return
        observed = status(table[n])
        count += 1
        if observed == reference:
            reproduced += 1
        elif observed != "residual":
            raise ValueError(("reference conflict", n, reference, observed))

    for entry in json.loads(old.read_text())["entries"]:
        if entry["status"] in ("YES", "NO"):
            compare(entry["n"], entry["status"])
    print(f"Small census controls: {count} compared, {reproduced} decided, no conflicts")
    count, reproduced = 0, 0
    sys.path.insert(0, str(root / "research/2026-11-20/semiprimes/continuation/global-endpoints"))
    import audit_semiprimes as audit

    bound = min(1_000_000, len(table)-1)
    primes = audit.primes_through(bound)
    skipped = 0
    for i, p in enumerate(primes):
        if p*p > bound:
            break
        for q in primes[i:]:
            if p*q > bound:
                break
            verdict, _ = audit.classify(p, q)
            if verdict.startswith(("YES_", "NO_")):
                compare(p*q, verdict.split("_")[0])
            else:
                # The BQ/I120 manuscript-dependent rows and the seven
                # still-open mixed F2 boards provide no reference verdict.
                skipped += 1
    print(f"Semiprime controls: {count} compared, {reproduced} decided, "
          f"{skipped} unlabelled, no conflicts")


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--limit", type=int, default=1_000_000)
    ap.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[3],
                    help="repository root, when running the script outside its directory")
    args = ap.parse_args()
    if args.limit < 1 or not __debug__:
        ap.error("choose a positive limit and use Python without -O")
    root = args.root.resolve()
    sys.path.insert(0, str(root / "research/2026-11-19/nov19/global"))
    import decision
    from check_rows import norm_rows

    views, classical_count, test_end = census(args.limit, norm_rows, decision)
    print(f"Counts 1 through {args.limit} inclusive, classical union {classical_count}")
    print("YES = covered by a construction, NO = outside the retained overlist")
    print("Residual = undecided by these tests. All deductions assume the cited inputs.")
    print(f"{'Cumulative test':<19}{'YES':>10}{'NO':>10}{'Residual':>10}")
    for (name, _), table in zip(STAGES, views):
        yes = sum(bool(v & YES) for v in table)
        no = table.count(0) - 1  # index zero
        print(f"{name:<19}{yes:>10}{no:>10}{args.limit-yes-no:>10}")
    last = views[-1]
    residual = [n for n, v in enumerate(last) if v and not v & YES]
    print("Final residual by family. Present counts can overlap.")
    print(f"{'Family':<19}{'Present':>10}{'Sole':>10}")
    for family, bit in BIT.items():
        present = sum(bool(last[n] & bit) for n in residual)
        sole = sum(last[n] == bit for n in residual)
        print(f"{family:<19}{present:>10}{sole:>10}")
    # Reconstruct the surviving beta records by divisor inversion, allowing
    # several pairs and several scales per integer. No point exclusions.
    pure_two = single = 0
    difference = {n for n in residual if last[n] & (BIT["theta"] | BIT["double"])}
    beta_two = set()
    forward_beta = defaultdict(set)
    for f in range(2, isqrt(args.limit//8)+1):
        for e in range(1, f):
            if gcd(e, f) != 1:
                continue
            coeff = 3*f*f-e*e
            for scale in range(2, isqrt(args.limit//coeff)+1):
                n = coeff*scale*scale
                if not last[n] & BIT["beta"] or last[n] & YES:
                    continue
                row = ("beta", e, f, 0, scale)
                if not decision.realizes(row) and all(rule(row) is None
                                                       for _, rule in STAGES if rule):
                    forward_beta[n].add(row)
    # Include all later exclusions even when another pair kept the family bit.
    for n in residual:
        if not last[n] & BIT["beta"]:
            continue
        rows = [r for r in decision.residual_shapes(n, decision.factors(n))
                if r[0] == "beta" and not decision.realizes(r)
                and all(rule(r) is None for _, rule in STAGES if rule)]
        if not rows or set(rows) != forward_beta[n]:
            raise ValueError(("beta record mismatch", n, rows, forward_beta[n]))
        if any(r[-1] == 2 for r in rows):
            beta_two.add(n)
        if last[n] == BIT["beta"] and all(r[-1] == 2 for r in rows):
            pure_two += 1
            single += len(rows) == 1
    print(f"Beta only, exclusively scale 2: {pure_two}, including {single} with one pair")
    if pure_two > len(beta_two):
        raise ValueError("scale-two count mismatch")
    print(f"Beta at scale 2: {len(beta_two)}, theta or double: {len(difference)}, "
          f"both: {len(beta_two & difference)}")
    print(f"Union: {len(beta_two | difference)}, outside both: {len(residual)-len(beta_two | difference)}")
    print("First residuals:", *residual[:12])
    digest = sha256("".join(f"{n}\n" for n in residual).encode("ascii")).hexdigest()
    print("SHA-256 of increasing residuals, decimal with LF per entry:", digest)
    print(f"Forward rows match divisor inversion through {test_end}")
    controls(root, last)


if __name__ == "__main__":
    main()
