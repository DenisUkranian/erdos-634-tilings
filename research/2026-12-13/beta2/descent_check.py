"""Exact rational interval proof for the signed descent in DESCENT.md."""
from fractions import Fraction as F
from math import comb


def linear(poly, left, right):
    return [left*x + right*y for x, y in zip(poly+[0], [0]+poly)]


def sign_bounds(left, right, den):
    """Least guaranteed cost of each signed step, divided by f^2."""
    coeff = {1: [1], 2: [left, right]}
    for k in range(3, 24):
        upper = linear(coeff[k-1], left, right)
        lower = linear(linear(coeff[k-2], den, den), den, den)
        coeff[k] = [p-q for p, q in zip(upper, lower, strict=True)]
    cost = [None]*4
    for h in range(-7, 8):
        v = 3*h-1
        k = abs(v)
        sign = 1 if coeff[k][0] > 0 else -1
        if any(sign*x <= 0 for x in coeff[k]):
            return None
        # The normalized polynomial is a convex combination of these ratios.
        value = min(F(sign*x, comb(k-1, i)*den**(k-1))
                    for i, x in enumerate(coeff[k]))
        sign *= -1 if v > 0 else 1
        if h % 2:
            sign *= -1
        for typ in (0, 1):
            idx = typ if sign == 1 else typ+2
            price = value*F(left, den) if (h+typ) % 2 else value
            if cost[idx] is None or price < cost[idx]:
                cost[idx] = price
    assert all(x is not None and x > 0 for x in cost)
    return cost


def box(l, r, den, margin=False):
    price = sign_bounds(l, r, den)
    if price is None:
        return False
    # Coordinates here are multiples of 1/den.
    bound = F(den*den-2*l*l, den)
    if margin:
        # Upper bound for den*(1-2*x*x - 4.88*(0.67094-x)) on this interval.
        bound -= F(122, 25)*(F(33547, 50000)*den-r)
    if min(price[0], price[3]) * (den+2*l) <= bound:
        return False
    if min(price[2], price[1]) * (2*den+l) <= bound:
        return False
    for n in (0, 1):
        for m in range(5):
            x = [(n-1)*den+(den-t)*m for t in (l, r)]
            y = [-n*t+(den-t)*m for t in (l, r)]
            total = sum(max(0, min(z))*price[i] + max(0, -max(z))*price[i+2]
                        for i, z in enumerate((x, y)))
            if total <= bound:
                return False
    return True


def certify(left, right, den, levels=18, margin=False):
    if box(left, right, den, margin):
        return 1
    if not levels:
        raise ArithmeticError((left, right, den))
    return (certify(2*left, left+right, 2*den, levels-1, margin)
            + certify(left+right, 2*right, 2*den, levels-1, margin))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    assert 2*70711**2 > 100000**2
    for lo, hi in [(67094, 70711)]:
        print(lo, hi, "over 100000:", certify(lo, hi, 100000), "boxes passed")
    assert F(201282, 300000) == F(33547, 50000)
    prices = sign_bounds(200000, 201282, 300000)
    assert min(prices) > F(2, 25) and prices[2] > F(1, 5)
    assert 1-2*F(2, 3)**2 < F(4, 25)
    assert 2*(1-F(33547, 50000)**2) > F(122, 25)*F(9, 40)
    print("Margin on [2/3, 33547/50000]:",
          certify(200000, 201282, 300000, 24, True), "boxes passed")
