"""Rational certificates for the folded norm gaps. Run python3 -B gap_check.py."""
from fractions import Fraction as F
from math import isqrt

SCALE = 10**20
TERMS = 80


def root(x):
    """Outward square-root bounds, with x a nonnegative rational."""
    k = isqrt((x * SCALE**2) // 1)
    return F(k, SCALE), F(k + 1, SCALE)


def atanh(x):
    """Bound the discarded positive tail by a geometric progression."""
    assert 0 < x < 1
    y = x
    total = F(0)
    for j in range(TERMS):
        total += y / (2*j + 1)
        y *= x*x
    tail = y / ((2*TERMS + 1) * (1 - x*x))
    return F((total * SCALE) // 1, SCALE), F(((total + tail) * SCALE) // 1 + 1, SCALE)


def angle(D, low, high=None):
    """Enclose atanh(r/sqrt(D))/(2 atanh(1/sqrt(D))) for low <= r <= high."""
    if high is None:
        high = low
    s, t = root(F(D))
    return (atanh(low / t)[0] / (2 * atanh(1 / s)[1]),
            atanh(high / s)[1] / (2 * atanh(1 / t)[0]))


def gap(a, b, q):
    """Gap outside the q-fold images of (a,b) and its reflection.

    The two centers are separated modulo one by q(a+b). Subtract the
    common length q(b-a) from each circular spacing and take positive parts.
    """
    n = (q * (a[0] + b[0])) // 1
    assert n == (q * (a[1] + b[1])) // 1
    return (max(0, 2*q*a[0] - n, n + 1 - 2*q*b[1]),
            max(0, 2*q*a[1] - n, n + 1 - 2*q*b[0]))


def certify(name, a, b, last, best, digits, excluded=()):
    # All higher frequencies cover the full circle even for one open arc.
    assert last * (b[1] - a[0]) < 1 < (last + 1) * (b[0] - a[1])
    gaps = {q: gap(a, b, q) for q in range(1, last + 1) if q not in excluded}
    lo, hi = gaps[best]
    assert all(v[1] < lo for q, v in gaps.items() if q != best)
    assert F(digits, 10**10) < lo <= hi < F(digits + 1, 10**10)
    print(f"{name:18} q={best}  0.{digits:010d} < gap < 0.{digits + 1:010d}")
    return gaps


def finite_counts():
    from criterion import census, decision
    from check_rows import norm_rows
    limit = 1_000_000
    views, _, _ = census.census(limit, norm_rows, decision)
    views = views[:len(census.QUARTIC_STAGES)]
    old, new = views[-2:]
    assert census.QUARTIC_STAGES[-1][1] is census.beta_quartic
    lost = sum(census.status(a) == "residual" and not b for a, b in zip(old, new))
    direct = {n for n in range(9, limit+1, 9) if new[n] == census.BIT["W"]
              and all(v == 1 for v in decision.factors(n//9).values())}
    # Independent W generation, then check all alternatives by divisor inversion.
    possible, accepted = set(), set()
    for f in range(2, isqrt(limit//9)+1):
        for e in range((f+2)//3, 2*f//3+1):
            d = 2*f*f-e*e
            if 9*d > limit or any(v > 1 for v in decision.factors(d).values()):
                continue
            (accepted if 2*e <= f or f <= 3 else possible).add(9*d)
    inverted = set()
    classics = census.classical(limit)
    for n in possible - accepted - classics:
        live = set()
        for row in decision.residual_shapes(n, decision.factors(n)):
            for _, rule in census.QUARTIC_STAGES:
                outcome = rule(row) if rule else ("yes" if decision.realizes(row) else None)
                if outcome == "yes":
                    live.add("YES")
                    break
                if outcome == "reject":
                    break
            else:
                live.add(row[0])
        if live == {"W"}:
            inverted.add(n)
    assert direct == inverted
    counts = lost, len(direct), sum(n % 4 == 2 for n in direct)
    assert counts == (208, 1618, 592)
    print("E, U and U2 through one million:", *counts)


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    w_a, w_b, w_c = (angle(2, r) for r in (F(1, 3), F(1, 2), F(2, 3)))
    b_a, b_b, b_c = (angle(3, r) for r in (F(1, 3), F(1, 2), F(2, 3)))
    w3 = certify("W at 3", w_a, w_b, 13, 3, 7423075389)
    assert w3[3] == (2 - 6*w_b[1], 2 - 6*w_b[0])
    assert all(y < F(65, 100) for q, (_, y) in w3.items() if q != 3)
    certify("Beta at 3", b_a, b_b, 12, 3, 6463332547)
    certify("W from 4", angle(2, F(1, 4)), w_c, 5, 1, 4192308203)
    certify("W at 3 necessary", w_a, w_c, 6, 2, 5451006266)

    # The scale-two beta cutoff is rho = sqrt((11-sqrt(57))/8).
    u, v = root(F(57))
    beta = angle(3, root((11-v)/8)[0], root((11-u)/8)[1])
    # For every lost-row anchor t in [beta-0.001, b_c], the indicated
    # translate hits the reflected forbidden arc with margin > 0.001.
    shifts = {2: 1, 4: 2, 5: 2, 6: 3}
    eps = F(1, 1000)
    for q, j in shifts.items():
        assert 1 - beta[0] + eps < beta[0] - eps + F(j, q)
        assert b_c[1] + F(j, q) < 1 - b_a[1] - eps
    b2 = certify("Beta at 2 anchored", b_a, beta, 6, 1, 3939518916, shifts)
    assert b2[1] == (1 - 2*beta[1], 1 - 2*beta[0])
    assert b2[3][1] < F(19, 100)
    print("Beta at 2: q=2,4,5,6 excluded by anchor, q=3 gap < 0.19.")


if __name__ == "__main__":
    main()
    finite_counts()
