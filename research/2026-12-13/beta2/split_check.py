"""Rational interval checks for SPLIT.md using the signed sine polynomials."""
from fractions import Fraction as F

from descent_check import sign_bounds


def box(l, r, den):
    prices = sign_bounds(l, r, den, range(-6, 8))
    if prices is None:
        return False
    # Upper bound on D - slope * (end - ratio).
    bound = 1-2*F(l, den)**2-F(131, 25)*max(0, F(3353, 5000)-F(r, den))
    if min(prices[0], prices[3])*(1+2*F(l, den)) <= bound:
        return False
    if min(prices[2], prices[1])*(2+F(l, den)) <= bound:
        return False
    for n in (0, 1):
        for m in range(5):
            x = [n-1+(1-F(t, den))*m for t in (l, r)]
            y = [-n*F(t, den)+(1-F(t, den))*m for t in (l, r)]
            p = list(prices)
            if (n, m) == (1, 2):
                p[3] = F(2, 5)
            total = sum(max(0, min(z))*p[i] + max(0, -max(z))*p[i+2]
                        for i, z in enumerate((x, y)))
            if total <= bound:
                return False
    return True


def certify(l, r, den, levels=20):
    if box(l, r, den):
        return 1
    if levels == 0:
        raise ValueError((l, r, den))
    return (certify(2*l, l+r, 2*den, levels-1)
            + certify(l+r, 2*r, 2*den, levels-1))


def window():
    # WINDOW.md. Use the lower endpoint for u unless the slope is negative.
    u, a, b = F(329, 1000), F(1358, 10000), F(9, 100)
    c, d, cap = F(278, 1000), F(185, 1000), F(1, 9)
    assert 1-F(33547, 50000) > u
    assert min((c+2*b)/3, 4*b*u, 2*d/3, 3*a*u, F(1795, 10000)*u+d/3,
               a*(F(4, 9)+u)+d/3, (a+b)*u+d/3, F(418, 3000)) > cap
    assert 2*a/3 > b and F(2, 5) > 2*a/3 and F(4, 9) > a+b
    assert cap-b < min((1+c)/60, (a+c)*F(52, 1000))
    assert 2*u-F(52, 1000) > F(5, 9)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    left, right, den = 200000, 201282, 300000
    I = set(range(-6, 8))
    prices = sign_bounds(left, right, den, I)
    assert all(10000*p > v for p, v in zip(prices, (1358, 900, 2780, 1850), strict=True))
    assert sign_bounds(left, right, den, I - {-4})[3] > F(418, 1000)
    assert sign_bounds(left, right, den, I - {2})[0] > F(1795, 10000)
    assert min(sign_bounds(left, right, den, range(-1, 3), positive_only=True)) > 0
    assert F(1278, 1000) > F(131, 25)*F(1219, 5000)
    window()
    print(certify(left, right, den), "rational subintervals passed.")
