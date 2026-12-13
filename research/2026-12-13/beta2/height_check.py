"""Exact finite checks supplementing HEIGHT_BOUND.md and SCALES.md.

Assertions check the stated inventories, angle identities and integer ranges.
They do not verify geometric induction or decide a residual case.
"""
from math import gcd
from d_one import A, B, G, PI, fans, rem


def angle_checks():
    full = (6, 4)
    # A reversed terminal C1 at the left of the horizontal cover.
    assert not fans(rem(full, G, B, B, PI))
    assert fans(rem(full, G, B, B, G)) == {(2, 0, 0)}
    assert fans(rem(full, G, B, B, B)) == {(4, 0, 0)}
    # An aligned C2 leaves 3 alpha plus beta. Both possible slant
    # matches leave a fan consisting entirely of alpha angles.
    gap = rem(full, G, B, B, A)
    assert gap == (3, 1)
    assert fans(rem(gap, B)) == {(3, 0, 0)}
    assert fans(rem(gap, G)) == {(1, 0, 0)}
    # A second gamma in the opposite half-plane at a special end.
    for theta in ((0, 0), A, B):
        assert rem(PI, theta, G) in ((1, 1), A, B)
    # Transposed strip and the two possibilities at its far end.
    assert fans(rem(full, G, G, G)) == {(0, 1, 0)}
    assert fans(rem(full, G, G, A)) == {(1, 2, 0)}
    assert fans(rem((1, 1), A)) == {(0, 1, 0)}
    assert fans(rem((1, 2), A)) == {(0, 2, 0)}
    assert fans(rem((1, 2), B, B)) == {(1, 0, 0)}
    # End of a shortened row at the diagonal straddle.
    assert fans(rem(PI, G, A)) == {(0, 1, 0)}


def inventories(top):
    pairs = 0
    for f in range(2, top+1):
        for e in range(f//2+1, f):
            if gcd(e, f) > 1:
                continue
            pairs += 1
            a, b, c = e*f, f*f-e*e, f*f
            expected = {}
            for w in range(f):
                for l in range(f):
                    length = w*c+l*b
                    expected[length] = {(0, l, w)}
                    if w >= e:
                        expected[length].add((f, l, w-e))
            assert len(expected) == f*f
            end = max(expected)
            for x in range(end//a+1):
                for y in range((end-x*a)//b+1):
                    start = x*a+y*b
                    for z in range((end-start)//c+1):
                        length = start+z*c
                        if length in expected:
                            expected[length].remove((x, y, z))
            assert not any(expected.values())
    return pairs


def border_check(top):
    # Row counts when the known grid is removed. AXIS_GRID, Section 3.
    for f in range(2, top+1):
        positive = [f-i for i in range(f)]
        negative = [f-i-1 for i in range(f)]
        assert sum(positive)+sum(negative) == f*f
        for i in range(f):
            assert positive[i]-negative[i] == 1
            assert (positive[i]-negative[i-1]) % f == 0
        for e in range(1, f):
            if gcd(e, f) != 1:
                continue
            a, b, c = e*f, f*f-e*e, f*f
            if 2*b//f == f:
                assert e*e+e*f > f*f and 2*e*e < f*f
                assert 0 < 2*f*b-f*c < c < 2*min(a, b)
                assert f-e >= 2 or (e, f) == (2, 3)
                assert 2*f*b-f*c not in (a, b)
            if 2*e > f and 2*e*e < f*f:
                assert (4*(3*c-e*e)-c)//(2*b) <= 8
                assert 16*b+2*c > 4*(3*c-e*e)


def scale_bounds(top):
    pairs = 0
    for f in range(2, top+1):
        for e in range(1, f):
            if gcd(e, f) > 1:
                continue
            d, b = f-e, f*f-e*e
            height = (f*f+b-1)//b
            lower = max(2, (f+3*e-1)//(2*e), height)
            upper = min(f, max((f+e-1)//e, 1+(f+d-1)//d))
            small = min(e, d)
            assert (4*lower-1)*small > 2*f
            assert lower <= upper <= min(2*lower+1, (f+small-1)//small+1)
            assert (height > 2) == (2*e*e > f*f)
            if height > 2:
                assert (height-1)*b < f*f and ((height-1)*b) % f
                pairs += 1
    return pairs


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    angle_checks()
    border_check(750)
    print(f"Angle checks passed. Mixed inventories checked for {inventories(24)} pairs.")
    print(f"Scale bounds through f=1500 passed. {scale_bounds(1500)} pairs above 1/sqrt(2).")
