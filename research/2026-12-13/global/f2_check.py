"""Replay the F2 scale constructions in F2.md using exact integer arithmetic."""
from math import gcd
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("This check requires assertions enabled.")

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "2026-11-20/semiprimes/controls"))
from profiles import make
from verify_grids import check, norm, sub


def exact(n, d):
    q, r = divmod(n, d)
    assert not r
    return q


def tile(u, v):
    assert u > v > 0 and gcd(u, v) == 1
    g = gcd(u-v, 3)
    a = exact(u*u - v*v, g)
    b = exact(v*(2*u+v), g)
    c = exact(u*u + u*v + v*v, g)
    assert a > b and gcd(a, b) == 1 and a*a + a*b + b*b == c*c
    assert (a+c)*v == b*u
    return a, b, c


def recipe(u, v, h):
    """Return initial depth and moves (r, s, new depth). None means no claim."""
    a, b, c = tile(u, v)
    g = gcd(u-v, 3)
    assert h >= 2
    if c <= (h+1)*b:
        return h, [(c-b, c-a, h)] * h
    if h == 2 and v == 1 and g == 3 and u >= 28:
        return None
    if h >= 4:
        depth = 3
    elif h == 3:
        depth = 1 if (v, g) == (1, 3) else 2
    else:
        depth = 2 if u < 7*v else 1
    length = (h-depth)*u + 2*h*v
    total = h*u - (h+depth)*v
    assert total >= length > 0
    excess = exact(total-length, g)
    initial = depth
    drop = 0
    if depth == 1 and excess and (v, g) in ((1, 1), (1, 3), (2, 3)):
        if g == 1:
            high = [3]*(excess//2) + [2]*(excess % 2)
        else:
            high = [4]*excess
        drop = len(high)
        initial = 3 if (v, g) == (1, 3) else 2
        entries = high + [1]*(length-drop)
    else:
        lo, rem = divmod(excess, length)
        entries = [1+g*lo]*(length-rem) + [1+g*(lo+1)]*rem
    assert len(entries) == length and sum(entries) == total
    result = []
    for i, j in enumerate(entries, 1):
        effective = exact(v+(u+v)*j, g)
        s = exact(u-v*j, g)
        r = effective - ((initial-depth)*b if i == drop else 0)
        result.append((r, s, initial if i < drop else depth))
    return initial, result


def verify_moves(u, v, h, layout):
    """Check the actual depth and coordinate equations without using j, L or M."""
    a, b, c = tile(u, v)
    p, q = a+2*b, 2*a+b
    d, moves = layout
    x, y = b*(h*q-d*c), 0
    i, j = d*b, 0
    assert x >= 0
    for r, s, next_d in moves:
        assert 0 < r <= next_d*b and 0 < s <= d*a and j+s <= i
        t = exact(a*(r-(next_d-d)*b)-b*s, c)
        assert t >= 0
        x, y = x-r*c+t*a, y+s*c+t*b
        assert x >= 0 and x % b == 0 and y % a == 0
        i, j, d = i+r, j+s, next_d
    assert (x, y) == (0, a*(h*p-d*c))
    assert (i, j+d*a) == (h*c, h*c)
    return len(moves)


def geometry(u, v, h):
    """Feed the profile to a pre-existing constructor and an independent checker."""
    a, b, c = tile(u, v)
    data = make(a, b, c, h, *recipe(u, v, h))
    stats = check(data)
    # The F3 attachments lie on the opposite side of the common coordinate axis.
    for x, y in ((a, b), (b, a)):
        p, q = x+2*y, 2*x+y
        old = (h*y*q, 0)
        base = (0, h*x*p)
        apex = (-h*y*p, 0)
        assert apex[0] < 0 < old[0] and base[1] > 0
        assert norm(sub(apex, base)) == (h*c*p)**2
        assert norm(sub(old, base)) == (h*c*c)**2
        assert norm(sub(old, apex)) == (3*h*y*(x+y))**2
        assert stats["count"] + (h*p)**2 == 3*h*h*(x+y)*p
    return stats["pairs"]


def main():
    passed = moves = omitted = 0
    for u in range(3, 121):
        for v in range(1, u):
            if gcd(u, v) != 1 or u*u-v*v <= v*(2*u+v):
                continue
            for h in range(2, 13):
                layout = recipe(u, v, h)
                if layout is None:
                    assert v == 1 and u % 3 == 1 and u >= 28 and h == 2
                    omitted += 1
                    continue
                moves += verify_moves(u, v, h, layout)
                passed += 1
    print(f"Profiles verified {passed}, moves {moves}, omitted {omitted}")
    samples = [(4, 1, 2), (6, 1, 2), (8, 1, 2), (9, 1, 2), (18, 1, 2),
               (25, 1, 2), (11, 2, 2), (17, 2, 2), (29, 2, 2), (15, 2, 2),
               (32, 5, 2), (40, 7, 2), (37, 4, 2), (10, 1, 3), (13, 1, 3),
               (28, 1, 3), (19, 2, 3), (12, 1, 3), (13, 1, 4), (18, 1, 6)]
    pairs = sum(geometry(*case) for case in samples)
    print(f"Geometric checks {len(samples)}, macroregion pairs {pairs}")


if __name__ == "__main__":
    main()
