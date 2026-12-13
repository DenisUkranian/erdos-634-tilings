"""Exact arithmetic for QUARTIC and SATURATION. The geometric inputs are separate."""
from fractions import Fraction as F
from itertools import product
from math import gcd, isqrt
from pathlib import Path
import sys

from descent_check import sign_bounds

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "global"))
from criterion import census, decision
from check_rows import norm_rows


def signs():
    # Independent of f. Rational interval proof via the coefficients of DESCENT.
    lo, hi = F(13, 20), F(2, 3)
    main = sign_bounds(195, 200, 300, set(range(-5, 7)) - {-3, 2})
    inner = sign_bounds(195, 200, 300, range(-2, 2), positive_only=True)
    assert min(sign_bounds(195, 200, 300, range(-3, 3), positive_only=True)) > 0
    assert all(1000*x > y for x, y in zip(main, [422, 466, 282, 200], strict=True))
    assert inner[0] > F(422, 1000) and inner[1] > F(466, 1000)
    assert 0 < 3*lo**2-lo**4 < 3*hi**2-hi**4 == 1+F(11, 81)
    # h=-3 has magnitude 2*cos(5 delta)*H, and 2r*cos(5 delta)>1.
    assert hi**4 - 4*lo**2 + 1 < 0
    assert all(x > y for x, y in zip(main, [F(11, 81), F(22, 243),
                                           F(22, 81), F(44, 243)], strict=True))
    assert min(F(466, 1000), 2*F(422, 1000))*(1-hi) > 1-2*lo**2
    assert min(lo*(1+2*lo), 6*lo-2-2*lo**2, 1-3*lo+4*lo**2) > 2-3*lo**2
    # Polynomial identities of degrees at most 6, checked at seven points.
    for r in range(7):
        H, lam = 3*r*r-r**4-1, 1-r*r
        assert 1-H == lam*(2-r*r)
        assert 1-2*r*r-(4*lam-1)*H == lam*(4*r**4-11*r*r+4)
        assert r*(r**5-5*r**3+5*r)-1 == (r*r-1)*(r**4-4*r*r+1)
    assert 4*lo**4-11*lo**2+4 == F(2661, 40000) > F(2, 31)
    for f in range(2, 31):
        for e in range(1, f):
            if gcd(e, f) == 1 and 20*e < 13*f:
                assert not census.beta_quartic(("beta", e, f, 0, 2))


def weight(l, r):
    return (r-l+4)//3


def ledger():
    cases = 0
    for p, q, i, j in product(range(6), range(6), range(2), range(2)):
        if p+q > 5 or (p < 4 and q < 2):
            continue
        a = 1+p+q-(p >= 1)-i*(q >= 1)+(1-j)*(q >= 2)
        b = max(3, 2+i+j)
        if a+b <= 6:
            assert p <= 1 and q == 2 and a == 4-i-j and b == 2+i+j
        cases += 1
    for marks in ([-5, -2, 0, 3], [-5, -2, 1, 3], [-2, 1, 4, 7],
                  [-2, 0, 3], [-2, 1, 3]):
        for i, l in enumerate(marks):
            for k, r in enumerate(marks[i:], 1):
                assert weight(l, r) >= k
    # Signed hand table at the first nonempty slot at a drop. Normalize d=1.
    # The first two slots have no mixed-sign comparisons depending on f/d > 2.
    for f in (3, 4, 7, 20):
        rows = [(0, 0, 0, 0)]
        for s in (1, -1):
            rows += [(-s, -s*f, 0, -s*f), (-s*f, 0, -s*f, -s)]
        viable = []
        for a, b, c, d in rows[1:]:
            for g, h, _, _ in rows:
                if a <= 0 <= b and c+g <= 0 <= d+h:
                    viable.append((a, b, c+g, d+h))
        assert viable == [(-f, 0, 1-f, f-1)]
    for f in range(3, 140):
        for e in range(f//2+1, f):
            if gcd(e, f) != 1:
                continue
            L, d, b = f+e, f-e, f*f-e*e
            mod = b if b % 2 else 2*b
            assert mod//gcd(mod, 2*L*f*f) == d
            assert (-e*pow(f, -1, b)*(-f*e+e*e)-f*d) % b == 0
            assert 2*L > f+2*e > L > 3*d
    print(cases, "integer charge cases and arithmetic checks passed.")


def changes(limit=1_000_000):
    views, _, _ = census.census(limit, norm_rows, decision)
    views = views[:len(census.QUARTIC_STAGES)]
    before, after = views[-2:]
    assert census.QUARTIC_STAGES[-1][1] is census.beta_quartic
    hits = {}
    for f in range(2, isqrt(limit//8)+1):
        for e in range(1, f):
            n = 4*(3*f*f-e*e)
            if n > limit or gcd(e, f) != 1 or census.status(before[n]) != "residual":
                continue
            row = ("beta", e, f, 0, 2)
            if (census.beta_quartic(row) and not decision.realizes(row)
                    and all(rule(row) is None for _, rule in census.QUARTIC_STAGES[:-1] if rule)):
                hits.setdefault(n, []).append(row)
    lost = {n for n in hits if not after[n]}
    assert lost == {n for n in range(1, limit+1) if before[n] and not after[n]}
    primes = 0
    for n, changes_at_n in hits.items():
        factors = decision.factors(n)
        rows = [r for r in decision.residual_shapes(n, factors) if not decision.realizes(r)
                and all(rule(r) is None for _, rule in census.QUARTIC_STAGES[:-1] if rule)]
        assert set(changes_at_n) == {r for r in rows if census.beta_quartic(r)}
        assert (n in lost) == (set(rows) == set(changes_at_n))
        primes += decision.factors(n//4) == {n//4: 1}
    print("Changes through", limit)
    print("Removed pairs", sum(map(len, hits.values())), "distinct counts", len(hits))
    print("No remaining pair", len(lost), "alternative survives", len(hits)-len(lost))
    print("Of the affected counts, four times a prime", primes)
    print("Excluded counts in increasing order")
    print(*sorted(lost))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    signs()
    ledger()
    changes()
