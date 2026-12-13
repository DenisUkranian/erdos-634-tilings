"""Finite checks for TWO_THIRDS and THREE_INDICES. Geometry is proved separately."""
from fractions import Fraction as F
from itertools import product
from math import gcd

from descent_check import sign_bounds


def weight(lo, hi):
    return (hi-lo+4)//3


def check_intervals():
    # At most seven lower exponents in one class outside the root.
    # Clipping intervals to the relevant points cannot increase their weight.
    trials = 0
    for l in range(-20, -7, 3):
        for v in (-2, 1, 4, 7, 10):
            if v-l > 18:
                continue
            for lo in range(l-1, max(v+3, 4)):
                for hi in range(lo, max(v+3, 4)):
                    g = sum(lo < t+3 and t < hi for t in range(l, v, 3))
                    h = v == -2 and lo <= 1 and hi >= -1
                    j = v <= 1 and hi >= 3
                    assert weight(lo, hi) >= g+h+j+(lo < l)
                    trials += 1
    for h, j in product((None, 0, 1), (None, 3)):
        marks = [-8, -5, -2] + [x for x in (h, j) if x is not None]
        for i, lo in enumerate(marks):
            for k, hi in enumerate(marks[i:], 1):
                assert weight(lo, hi) >= k
    return trials


def check_costs():
    # A and B are lower bounds in pairs of units b.
    cases = 0
    for p, q, h, j in product(range(7), range(7), range(2), range(2)):
        if p+q > 6 or (q < 2 and p < 4):
            continue
        a = 1+p+q-(p >= 1)-h*(q >= 1)+(1-j)*(q >= 2)
        if p >= 4:
            assert a+4 >= 8
        else:
            assert a >= 2 and (a != 2 or q == 2)
            assert a+3+h+j+(p <= 1) >= 8
        cases += 1
    return cases


def check_moments():
    # Check both reductions to mod d in THREE_INDICES including even b.
    tested = 0
    for f in range(3, 120):
        for e in range(2*f//3+1, f):
            if gcd(e, f) != 1:
                continue
            d, L = f-e, f+e
            b = d*L
            mod = b if b % 2 else 2*b
            for s in range(1, d//2+1):
                # Both expressions are affine in q and x. Compare coefficients.
                for q, x in [(0, 0), (0, 1), (1, 0)]:
                    y, n = f*s-L*x, 2*L*q+2*s*f
                    assert (n-2*y-2*L*(q+x)) % mod == 0
                    assert (f*n+2*e*y-2*f*L*(q+s-x)) % mod == 0
                assert mod//gcd(mod, 2*L) == d
                assert gcd(f, mod) == 1
                assert 0 < s <= d-s < d
                tested += 1
    return tested


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    assert min(sign_bounds(200000, 201282, 300000, range(-3, 3), positive_only=True)) > 0
    assert F(9, 100)*(1+F(329, 1000)) > F(1, 9)
    print(check_intervals(), "interval bounds,", check_costs(), "cost cases,",
          check_moments(), "moment checks passed.")
