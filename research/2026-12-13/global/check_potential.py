"""Exact checks for DOUBLE_MOMENT and the scale-four budgets. No geometry."""
from fractions import Fraction
from itertools import combinations_with_replacement
from math import gcd


def check_pair(u, v):
    d, length = v-u, u+v
    b = d*length
    mu = -v*pow(u, -1, b) % b
    inv = pow(u, -1, length)
    phase = [x*inv % length for x in range(b)]
    # Scale the potential by d so all comparisons are integral.
    g = [0]*b
    square = set()
    for x in range(d+1):
        for y in range(d+1):
            z = (-u*x-v*y) % b
            value = 2*length*min(x, y)*(d-max(x, y))
            assert z not in square or g[z] == value
            square.add(z)
            g[z] = value
            assert phase[z] == (y-x) % length
    f = [d*t*(length-t)+g[i] for i, t in enumerate(phase)]
    for z, value in enumerate(f):
        assert f[-z] == value == f[mu*z % b]
        for step in (u, v):
            assert f[(z+step) % b]+f[(z-step) % b]-2*value >= -2*d
        s = (-phase[z]) % length
        if not 1 <= s < d:
            continue
        x = (z+u*s)//length % d
        assert (1 <= x < s) == (z not in square)
        if z in square:
            gain = v*(g[(z+u) % b]-g[z])+u*(g[(z-v) % b]-g[z])
            assert gain >= 2*length*u*(d-s)
        for current in (-3, 0, 1, 4):
            q = (-x-u*current) % d
            n = current*length**2+2*length*q+2*s*u
            mod = b if b % 2 else 2*b
            assert ((n+2*z)*u*u+current*b) % mod == 0
            assert ((n+2*length+2*z)*u*u+current*b) % mod
    return b


def check_budget():
    def minimum(r, p):
        return next(k for k in range(1, 100) if k % 2 == r % 2 and k*(p+1) > 3*r)

    charge = [min(minimum(r, p)+2*p for p in range(6)) for r in range(8)]
    assert charge[:7] == [2, 5, 6, 7, 10, 11, 12]
    assert all(minimum(r, p)+2*p > 12 for r in (7, 8) for p in range(6))
    sets = {w for count in range(1, 4)
            for w in combinations_with_replacement(range(1, 7), count)
            if sum(w) >= 4 and sum(w) % 2 == 0 and sum(charge[r]-2 for r in w) <= 10}
    assert sets == {(6,), (3, 3), (4,), (1, 3), (2, 2), (1, 1, 2)}
    for r, p in ((6, 1), (6, 2), (6, 3), (6, 4), (3, 1)):
        assert Fraction(3, r)*((r-p)**2+p) >= charge[r]-2*p


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("assertions required")
    check_budget()
    total = sum(check_pair(u, v) for u in range(2, 65)
                for v in range(u+1, 2*u) if gcd(u, v) == 1)
    assert total == 3479803
    print(f"Scale-four budgets and {total} refined labels checked.")
