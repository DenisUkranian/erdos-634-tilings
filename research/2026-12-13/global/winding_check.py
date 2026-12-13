"""Independent arithmetic controls on the new exclusions. No geometric verifier."""
from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
from math import gcd, isqrt
import sys

from criterion import census, decision
from check_rows import norm_rows


def tree_bounds():
    # Lower bounds from cost, parity, active labels and the cost-two minimum.
    # Keep every possible (total cost, total unsigned winding) for a subtree.
    for ratio, budget, size in [(3, 9, 3), (4, 16, 4), (Fraction(7, 2), 16, 4), (Fraction(37, 11), 16, 4), (7, 25, 5)]:
        cap = budget-4
        trees = defaultdict(set)
        forests = {(0, 0, 0)}
        for cost in range(1, cap+1):
            for amount, count, turns in list(forests):
                if amount >= cost:
                    continue
                k = cost-amount
                # The number of active labels is at most the number of children.
                for r in range(k % 2, k*(count+1)//ratio+1, 2):
                    if k*(count+1) > ratio*r:
                        trees[cost].add(r+turns)
            for _ in range(cap//cost):
                forests.update({(cost+c, count+1, t+w) for c, count, t in forests
                                if c+cost <= budget for w in trees[cost]})
        possible = {w for c, n, w in forests if c == budget and n >= 3 and
                    w >= size and (w-size) % 2 == 0}
        if size == 3:
            assert possible == set()
        elif size == 5:
            assert possible == {5, 7, 9}
            assert [min(k for k in trees if w in trees[k])
                    for w in range(10)] == [2, 7, 10, 13, 14, 15, 18, 19, 20, 21]
            for h, k in [(1, 13), (2, 11)]:
                q = Fraction(4, 7)
                assert Fraction(7, 5)*(h*q*q + (5-h*q)**2/2) > k
        elif ratio in (Fraction(7, 2), Fraction(37, 11)):
            assert possible == {4, 6}
            assert [min(k for k in trees if w in trees[k])
                    for w in range(7)] == [2, 5, 6, 9, 10, 11, 12]
            for r in (2, 3, 4):
                for count in range(1, r+1):
                    bound = r*ratio-count-ratio/r*sum(
                        max(0, r-n*(1+1/ratio)) for n in range(1, count+1))
                    if (ratio, r, count) == (Fraction(37, 11), 4, 2):
                        assert bound == 8
                    else:
                        assert bound > 3*r-2*count
            assert 9*ratio/4 > 7
            assert 3*ratio-Fraction(3, 2)-9/(16*ratio) > 8
            assert 5*ratio/2-Fraction(9, 4) > 6
            assert 5*ratio/2-Fraction(17, 4) > 4
        else:
            assert possible == {4}
            assert [min(k for k in trees if w in trees[k])
                    for w in range(6)] == [2, 5, 8, 9, 10, 11]
            assert max(w for values in trees.values() for w in values) == 5
            q = Fraction(5, 8)
            assert q*q+(4-q)**2 > 10 and q*q+(4-q)**2/2 > 6
    print("Area and parity trees, costs through 9, 16 and 25, checked.")


def jump_checks():
    # Recover signed jumps directly from multiplication by -p.
    for u in range(2, 75):
        for v in range(u+1, 2*u):
            if gcd(u, v) != 1:
                continue
            L, d = u+v, v-u
            for h in range(6):
                sign = (-1)**h
                for winding, s in [(0, 1)] + [(1, m) for m in range(-3, 3)]:
                    z = defaultdict(int)
                    for j, coeff in [(h, sign*s), (h+1, sign*(s+winding))]:
                        for i, a in enumerate([-u, v, -u]):
                            z[i+j] += a*coeff
                    delta = {j: z[j+1]-z[j+2] for j in range(-3, 10, 3)}
                    assert sum(delta.values()) % L == 0
                    values = [(-1 if j % 2 else 1)*x for j, x in delta.items()]
                    if not winding:
                        assert abs(sum(values)) <= d
                        assert sum(max(x, 0) for x in values) <= v
                    else:
                        assert sum(values) == [-L, d*s-2*u, -d*s-L][h % 3]
                        if L > 4*d:
                            assert sum(values) <= 0
            # Both polynomial identities in the basis (1,w).
            a, b, c = u*u, v*v-u*u, u*v
            w2 = (-1, Fraction(v, u))
            w3 = (-Fraction(v, u), Fraction(b, a))
            assert (b*w2[0], b*w2[1]) == (a+c*w3[0], c*w3[1])
            assert (0, b) == (c+a*w3[0], a*w3[1])
    print("Two hands and descendant jump formulas checked for u through 74.")


def effects(limit):
    """Enumerate affected pairs directly, then invert every affected count."""
    rules = census.EXCLUSION_STAGES[len(census.APEX_STAGES):]
    marked = {key: defaultdict(set) for key, _ in rules}
    # At m=3,4,5 retain the earlier necessary (m-1)d >= u. This gives
    # (2u+d)d >= (2m-1)u^2/(m-1)^2. The loose bound below is sufficient.
    for m in (3, 4, 5):
        for u in range(2, isqrt(limit)+1):
            for d in range((u+m-2)//(m-1), u):
                n = m*m*d*(2*u+d)
                if n > limit:
                    break
                if gcd(u, d) == 1 and (m in (3, 4) or 5*d < 2*u):
                    marked[f"Double {m}"][n].add(("double", u, u+d, 0, m))
    for f in range(4, isqrt(limit//8)+1):
        for e in range(1, f):
            if gcd(e, f) > 1 or 2*e*e <= f*f:
                continue
            b = f*f-e*e
            # Exactly the new scale interval beyond the earlier apex rule.
            lo, hi = (f*(e+1)+b-1)//b, (f*f-1)//b
            for m in range(max(2, lo), min(hi, isqrt(limit//(3*f*f-e*e)))+1):
                n = m*m*(3*f*f-e*e)
                key = "Beta walk" if m == 2 and 2*b//f <= e+2 else "Beta height"
                marked[key][n].add(("beta", e, f, 0, m))

    for f in range(3, isqrt(limit//8)+1):
        e = isqrt(f*f//2)
        if gcd(e, f) == 1 and 0 < f*f-2*e*e < f:
            n = 4*(3*f*f-e*e)
            if n <= limit:
                marked["Beta border"][n].add(("beta", e, f, 0, 2))

    for f in range(3, isqrt(limit//8)+1):
        for e in range((67094*f+99999)//100000, isqrt(f*(f-1)//2)+1):
            if gcd(e, f) != 1:
                continue
            n = 4*(3*f*f-e*e)
            if n <= limit:
                marked["Beta descent"][n].add(("beta", e, f, 0, 2))

    for f in range(2, isqrt(limit//8)+1):
        # There is at most one integer in [0.67094*f - 9/40, 0.67094*f).
        e, r = divmod(67094*f-1, 100000)
        if r >= 22500 or gcd(e, f) != 1 or 2*e*e >= f*(f-1):
            continue
        n = 4*(3*f*f-e*e)
        if n <= limit:
            marked["Beta margin"][n].add(("beta", e, f, 0, 2))

    affected = set().union(*marked.values())
    classic = census.classical(limit)
    forward = defaultdict(set)
    for n, row in census.generate(limit, norm_rows):
        if n in affected:
            forward[n].add(row)
    assert forward.keys() == affected
    removed = defaultdict(set)
    for n, rows in forward.items():
        assert rows == set(decision.residual_shapes(n, decision.factors(n)))
        pending, covered = set(), n in classic
        for row in rows:
            for _, rule in census.APEX_STAGES:
                verdict = rule(row) if rule else ("yes" if decision.realizes(row) else None)
                if verdict:
                    covered |= verdict == "yes"
                    break
            else:
                pending.add(row)
        for key, rule in rules:
            drop = {r for r in pending if rule(r) == "reject"}
            assert drop == marked[key].get(n, set())
            pending -= drop
            if drop and not pending and not covered:
                removed[key].add(n)
    print(f"Forward and inverse enumeration agree on all {len(affected)} affected integers.")
    for key, _ in rules:
        out = sorted(removed[key])
        digest = sha256("".join(f"{n}\n" for n in out).encode("ascii")).hexdigest()
        print(f"{key}: {sum(map(len, marked[key].values()))} rows at {len(marked[key])} counts, "
              f"{len(out)} lose their last row.")
        print(f"  First ten: {out[:10]}")
        print(f"  SHA-256, increasing decimal with LF: {digest}")
        if "--list" in sys.argv:
            for n in out:
                print(key, n)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    tree_bounds()
    jump_checks()
    effects(10**6)
