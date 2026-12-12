"""Arithmetic replay for GROUP1.md. Python 3.9+, standard library only."""
from fractions import Fraction as F
from math import gcd, isqrt


def require(condition):
    if not condition:
        raise ArithmeticError("identity failed")


def passes(D, X, Y, M):
    L = (D - 1) * (M - 1) + 1
    return (Y * (L * L + D) >= 2 * L * X
            and (X - D * Y) * (M * L + 1) >= (L + D * M) * (X - Y))


def replay():
    samples = 0
    for f in range(2, 101):
        for e in range(1, f):
            if gcd(e, f) != 1:
                continue
            a, b, c = e * f, f * f - e * e, f * f
            require(c*c - b*c == a*a)
            for g in range(1, 5):
                total = ((g+1)*b)**2 - (g*b)**2
                for n in range(g*f, (g+1)*f):
                    G = (f-e)*n
                    require(G >= e)
                    total += (f+G)**2 - (G-e)**2
                require(total == (2*g+1)*b*(b+c))
                samples += 1
    print("Alpha collar arithmetic:", samples, "samples")
    for D, p, X, Y, first in ((2, 7, 9, 4, 15), (2, 17, 19, 6, 6),
                              (2, 47, 51, 14, 7), (2, 113, 129, 44, 7),
                              (3, 13, 14, 3, 6)):
        require(all(p % i for i in range(2, isqrt(p)+1)))
        require(X*X - D*Y*Y == p*p and X > D*Y > 0)
        require(any(x*x % p == D for x in range(p)))
        require(next(m for m in range(3, 3*p+1) if passes(D, X, Y, m)) == first)
        print("Split-prime test D, p, first passing M:", D, p, first)
    for D, p, X, Y in ((2, 17, 19, 6), (3, 13, 14, 3)):
        K = 4*p
        points = (F(0), F(1, K), F(K-2, K-1), F(1))
        ratios = [(X*r - D*Y)/(X - Y*r) for r in points]
        require(ratios[1] < 0 < ratios[2])
        require(all(F(1,4) <= abs(r) <= F(2,3) for r in ratios))
        print("Even multiplier", K, "ratios", *(abs(r) for r in ratios))


if __name__ == "__main__":
    replay()
