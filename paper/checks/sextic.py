"""Exact arithmetic for the 14 one-side equations in EP634.Fan.

Run with Python 3.10+ and no third-party packages.

    python3 sextic.py
    python3 sextic.py --gate 2875 theta 0 70 0 --at 9/14
    python3 sextic.py --gate 3 e120 0 0 1
    python3 sextic.py --count 5
    python3 sextic.py --count 8 --kind fold

Coefficient arrays are in increasing degree. The census counts equations,
not tilings. In particular a real root does not certify a dissection.
"""
from __future__ import annotations

import argparse
from fractions import Fraction as F
from functools import lru_cache
from math import comb, gcd

KINDS = ("e60", "e120", "f1", "i120", "f2", "f3", "f4",
         "w", "beta", "theta", "alpha", "other", "dbl", "fold")
TEST = (2, 0, F(1, 3), F(1, 3), 0, F(1, 4), F(-1, 4),
        2, 2, 2, F(5, 4), F(3, 2), 0, 0)

ZERO = (0,)
ONE = (1,)


def trim(a):
    a = tuple(a)
    i = len(a)
    while i and not a[i - 1]:
        i -= 1
    return a[:i] if i else ZERO


def scale(a, c):
    return trim(x*c for x in a)


def add(a, b):
    return trim(x+y for x, y in zip(a+(0,)*len(b), b+(0,)*len(a)))


def mul(a, b):
    out = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return trim(out)


def sq(a):
    return mul(a, a)


def at(a, t):
    value = 0
    for x in reversed(a):
        value = value*t+x
    return value


def primitive(a):
    """Identify nonzero polynomials that differ by a rational scalar."""
    if a == ZERO:
        return a
    factor = gcd(*a) * (1 if a[-1] > 0 else -1)
    return tuple(c//factor for c in a)


@lru_cache(None)
def data(kind):
    """Return the chart P, the pair (g,h), and the open parameter interval."""
    u, v = (-1, 2), (1, 0, -1)
    d, e = add(scale(u, 2), v), add(scale(v, 2), u)
    w = add(u, v)
    if kind == "e60":
        P = ((1, 2), v, (1, 1, 1))
        interval = (F(-1, 2), F(1))
    elif kind in KINDS[1:7]:
        P = (u, v, (1, -1, 1))
        interval = (F(1, 2), F(1))
    elif kind in KINDS[7:12]:
        P = ((0, 1), v, ONE)
        interval = (F(0), F(1))
    elif kind == "dbl":
        P = (ONE, (-1, 0, 1), (0, 1))
        interval = (F(1), F(2))
    elif kind == "fold":
        P = ((0, 2), v, (1, 0, 1))
        interval = (F(0), F(1))
    else:
        raise ValueError("Unknown kind")
    gh = {
        "e60": (mul((1, 2), v), ONE),
        "e120": (mul(u, v), ONE),
        "f1": (mul(u, w), ONE),
        "i120": (mul(u, d), ONE),
        "f2": (mul(sq(u), e), d),
        "f3": (scale(mul(sq(u), w), 3), d),
        "f4": (mul(sq(u), e), w),
        "w": (ONE, (2, 0, -1)),
        "beta": (ONE, (3, 0, -1)),
        "theta": (v, ONE),
        "alpha": (v, (2, 0, -1)),
        "other": ((2, 0, -1), (3, 0, -1)),
        "dbl": ((-1, 0, 1), ONE),
        "fold": (sq((1, 0, 1)), (2,)),
    }[kind]
    return P, gh, interval


def gate(n, kind, m):
    if n <= 0 or len(m) != 3 or min(m) < 0:
        raise ValueError("Use a positive count and three nonnegative integers")
    P, (g, h), _ = data(kind)
    L = ZERO
    for c, p in zip(m, P):
        L = add(L, scale(p, c))
    return add(mul(h, sq(L)), scale(g, -n))


def divrem(a, b):
    """Euclidean division over the rationals."""
    if b == ZERO:
        raise ZeroDivisionError
    q = [F(0)]*max(1, len(a)-len(b)+1)
    while a != ZERO and len(a) >= len(b):
        i = len(a)-len(b)
        q[i] = F(a[-1], b[-1])
        a = add(a, scale((0,)*i+b, -q[i]))
    return trim(q), a


def variations(seq, t):
    signs = [v > 0 for p in seq if (v := at(p, t)) != 0]
    return sum(x != y for x, y in zip(signs, signs[1:]))


def roots_inside(p, interval):
    """Distinct real roots in an open interval by Sturm's theorem."""
    if p == ZERO:
        return None
    left, right = interval
    for t in (left, right):
        while at(p, t) == 0:
            p, rem = divrem(p, (-t, 1))
            assert rem == ZERO
    if len(p) == 1:
        return 0
    seq = [p, tuple(i*c for i, c in enumerate(p) if i)]
    while True:
        _, rem = divrem(seq[-2], seq[-1])
        if rem == ZERO:
            break
        seq.append(scale(rem, -1))
    return variations(seq, left)-variations(seq, right)


def rows(n):
    for a in range(n+1):
        for b in range(n+1-a):
            for c in range(n+1-a-b):
                if a+b+c:
                    yield (a, b, c)


def census(n, kind):
    """Check each nonempty row of total at most n, without the layout test."""
    if n <= 0:
        raise ValueError("A positive count is required")
    _, _, interval = data(kind)
    polys = set()
    identities = 0
    count = 0
    for m in rows(n):
        count += 1
        p = primitive(gate(n, kind, m))
        if p == ZERO:
            identities += 1
        else:
            polys.add(p)
    assert count == comb(n+3, 3)-1
    productive = sum(roots_inside(p, interval) > 0 for p in polys)
    return count, identities, len(polys), productive


def examples():
    if not __debug__:
        raise SystemExit("Run without -O to execute all assertions.")
    for k, t in zip(KINDS[:-1], TEST[:-1]):
        _, (g, h), _ = data(k)
        assert at(g, t)*at(h, t) < 0
    for k in KINDS:
        P, (g, h), domain = data(k)
        assert max(map(len, P)) <= 3 and len(g) <= 5 and len(h) <= 3
        for t in (sum(domain)/2, (2*domain[0]+domain[1])/3):
            a, b, c = (at(p, t) for p in P)
            assert min(a, b, c, a+b-c, a+c-b, b+c-a, at(g, t), at(h, t)) > 0
            for m in rows(3):
                gate_poly = gate(3, k, m)
                assert len(gate_poly) <= 7
                assert at(gate_poly, t) == at(h, t)*(m[0]*a+m[1]*b+m[2]*c)**2-3*at(g, t)
    print("All 14 rows passed degree, chart and exact evaluation checks.")
    print("All 13 nonfold test points give g*h < 0.")
    # An equilateral triangle joined to its centroid gives three congruent
    # tiles. Here a=b and c is one outer side. The accepted root is sqrt(3)-1.
    p = gate(3, "e120", (0, 0, 1))
    assert p == sq((-2, 2, 1)) and roots_inside(p, data("e120")[2]) == 1
    print("N=3 E120, realized by the centroid split. Gate =", list(p))
    # In contrast, N=7 and the boundary word consisting solely of a force a=7b.
    # A triangle of diameter a cannot contain the tile's longer side c.
    p = gate(7, "e120", (1, 0, 0))
    assert p == mul((-1, 2), (-8, 2, 7))
    assert roots_inside(p, data("e120")[2]) == 1
    print("N=7 E120, one root but this row fails the diameter test. Gate =", list(p))
    p = gate(2875, "theta", (0, 70, 0))
    assert p == scale(mul((1, 0, -1), (81, 0, -196)), 25)
    assert at(p, F(9, 14)) == 0 and roots_inside(p, data("theta")[2]) == 1
    print("N=2875 theta, root 9/14. Gate =", list(p))
    p = gate(2875, "dbl", (0, 45, 0))
    assert p == scale(mul((-1, 0, 1), (-196, 0, 81)), 25)
    assert at(p, F(14, 9)) == 0 and roots_inside(p, data("dbl")[2]) == 1
    print("N=2875 double, root 14/9. Gate =", list(p))
    assert gate(2, "fold", (0, 0, 1)) == ZERO
    assert gate(8, "fold", (0, 0, 2)) == ZERO
    print("The fold identity occurs at N=2 and N=8 with the indicated rows.")
    print("The one-side test alone does not decide N=2875.")


def main():
    parser = argparse.ArgumentParser(description=__doc__,
              formatter_class=argparse.RawDescriptionHelpFormatter)
    action = parser.add_mutually_exclusive_group()
    action.add_argument("--gate", nargs=5, metavar=("N", "KIND", "M0", "M1", "M2"))
    action.add_argument("--count", type=int, help="small N. Tests binom(N+3,3)-1 rows per kind")
    parser.add_argument("--at", type=F, help="rational evaluation point for --gate")
    parser.add_argument("--kind", choices=KINDS, help="restrict --count to one family")
    args = parser.parse_args()
    if args.at is not None and args.gate is None:
        parser.error("--at needs --gate")
    if args.kind is not None and args.count is None:
        parser.error("--kind needs --count")
    if args.gate:
        n, k, *raw = args.gate
        try:
            n, m = int(n), tuple(map(int, raw))
        except ValueError:
            parser.error("Use integers for N and the three row entries")
        if k not in KINDS or min(m) < 0 or not 1 <= sum(m) <= n:
            parser.error("Choose a listed kind and a nonnegative row of sum from 1 to N")
        p = gate(n, k, m)
        domain = data(k)[2]
        print("Coefficients from degree zero upwards =", list(p))
        print("Open parameter interval =", tuple(map(str, domain)))
        if p == ZERO:
            print("Identically zero")
        else:
            print("Distinct roots in this interval =", roots_inside(p, domain))
        if args.at is not None:
            print("Value at", args.at, "=", at(p, args.at))
            print("In parameter interval =", domain[0] < args.at < domain[1])
    elif args.count is not None:
        if args.count <= 0:
            parser.error("N must be positive")
        print("kind rows identity_rows distinct_nonzero_up_to_scale with_interior_root")
        for k in ((args.kind,) if args.kind else KINDS):
            print(k, *census(args.count, k))
    else:
        examples()


if __name__ == "__main__":
    main()
