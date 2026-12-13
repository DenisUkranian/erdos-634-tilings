"""Finite checks of the arithmetic in ROOT_CURRENT and ONE_RUN."""
from itertools import product
from math import gcd


def root_bound(e, f, n):
    L, d = f+e, f-e
    if abs(n) == 1:
        return L*L-2*L*d+2*d*d
    if abs(n) <= 2:
        return L*L-L*d+2*d*d
    return (15*L*L+15)//16


def check_phases(e, f):
    # Minimize integer pair counts subject to the residue and current,
    # imposing just the up cells from the known grid for n = 0.
    L, d = f+e, f-e
    for n in range(-7, 8):
        best = None
        for q in range(L):
            cost = 0
            for t in range(L):
                jump = n+(t < d)-(t >= L-d)
                p = (q-n*t-min(t, d, L-t)) % L
                floor = max(jump, f-t if not n else 0)
                if p < floor:
                    p += L*((floor-p+L-1)//L)
                cost += 2*p-jump
            best = cost if best is None else min(best, cost)
        assert best >= root_bound(e, f, n), (e, f, n, best)


def check_jumps(e, f):
    d = f-e
    for h, expected in ((1, [(-d, -f), (0, -f)]), (2, [(-f, 0), (-f, -d)])):
        z = dict(enumerate((f, d, d, f), start=h))
        counts = [(-z.get(j+2, 0), -z.get(j+1, 0)) for j in (0, 3)]
        assert counts == expected
        p = sum(max(a, 0)+max(-b, 0) for a, b in counts)
        q = sum(max(-a, 0)+max(b, 0) for a, b in counts)
        assert min(p, q) == d and abs(p-q) == f+e


def check_budgets():
    # Disjoint contributions of F, each nonfinal column and the last run.
    for bound, mid, end, cap in ((13, 6, 2, 2), (15, 8, 6, 1)):
        best = max(s for k, s, col, last in product(range(2, bound+1), range(1, 9),
                                                   range(mid, bound+1), range(end, bound+1))
                   if k+(s-1)*col+last <= bound)
        assert best == cap


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    check_budgets()
    checked = 0
    for f in range(2, 501):
        for e in range(f//2+1, f):
            if gcd(e, f) != 1 or 2*e*e >= f*f or 3*e == 2*f:
                continue
            checked += 1
            if f <= 32:
                check_phases(e, f)
            b = f*f-e*e
            N = 4*(3*f*f-e*e)
            for n in (0, 1, 2, 3, 4):
                k = (N-root_bound(e, f, n))//b
                k -= (k-n) % 2
                assert k <= (15 if 3*e > 2*f else 13)
            if e*e+e*f > f*f:
                check_jumps(e, f)
                assert (f+e)**2 > 4*b
                if 3*e > 2*f:
                    assert (f+e)**2 > 5*b
                    assert (2*e-f)*e*e > f*(f*f-2*e*e)
                    H = 3*e*e*f*f - e**4 - f**4
                    assert H*(4*b-f*f) > (f*f-2*e*e)*f**4
    print(f"Checked root and branch inequalities for {checked} pairs and the two run budgets.")
