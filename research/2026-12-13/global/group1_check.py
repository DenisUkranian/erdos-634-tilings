"""Arithmetic replay for GROUP1.md and both direction bounds. Python 3.9+, standard library only."""
from fractions import Fraction as F
from math import gcd, isqrt


def require(condition):
    if not condition:
        raise ArithmeticError("identity failed")


def passes(D, X, Y, M):
    L = (D - 1) * (M - 1) + 1
    return (Y * (L * L + D) >= 2 * L * X
            and (X - D * Y) * (M * L + 1) >= (L + D * M) * (X - Y))


def direction_costs():
    """Check the signed triples and orientation charges in DIRECTIONS.md."""
    count = 0
    for f in range(2, 65):
        for e in range(1, 2*f):
            if gcd(e, f) != 1:
                continue
            a, b, c = e*f, abs(f*f-e*e), f*f
            eta = 1 if e < f else -1
            x = F(e, f)
            power = {0: (F(1), F(0)), 1: (F(0), F(1))}
            for k in range(2, 7):
                power[k] = tuple(x*y-z for y, z in zip(power[k-1], power[k-2]))
            for k in range(1, 4):
                power[-k] = tuple(x*y-z for y, z in zip(power[1-k], power[2-k]))
            rows = [((eta*b, c, a), (2, 0, 3), 1),
                    ((eta*b, a, c), (1, 0, 3), 1),
                    ((e*b, -f*b, -f*b), (0, 1, -1), 0)]
            if e < f:
                q, p = b+c, b+2*c
                rows.extend([((f**3, e*q, -f*b), (0, 3, 4), 1),
                             ((e*p, f**3, f**3), (0, 3, -3), 2),
                             ((b*q, b*c, b*c), (0, 2, -2), 0),
                             ((c*c, -c*q, -b*p), (0, 6, 4), 2)])
            for lengths, indices, expected in rows:
                for j in (0, 1):
                    require(sum(t*power[k][j] for t, k in zip(lengths, indices)) == 0)
                groups = [[k for k in indices if k % 3 == i] for i in range(3)]
                require(sum((max(g)-min(g))//3 for g in groups if g) == expected)
                count += 1
    print("Signed triples and exterior charges checked:", count)


def norm_directions():
    """Replay the exterior identities, ideal generators and line-count basis."""
    def multiply(v, w):
        x, y = v
        t, u = w
        return x*t-y*u, x*u+y*t+y*u

    def vector(length, unit, height):
        x, y = units[unit % 6]
        t, u = multiply((x, y), powers[height])
        require(length % c**abs(height) == 0)
        return length*t, length*u

    units = [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]
    totals = {-1: 0, 1: 0}
    composite = triples = samples = 0
    for a in range(1, 401):
        for b in range(1, 401):
            if gcd(a, b) != 1:
                continue
            for s in (-1, 1):
                norm = a*a + s*a*b + b*b
                c = isqrt(norm)
                if c <= 1 or c*c != norm:
                    continue
                totals[s] += 1
                composite += int(any(c % k == 0 for k in range(2, isqrt(c)+1)))
                require(gcd(c, 6*a*b*(a-s*b)) == 1)
                z = F(a, c), F(s*b, c)
                inv = z[0]+z[1], -z[1]
                require(multiply(z, inv) == (1, 0))
                powers = {0: (1, 0), 1: z, -1: inv, -2: multiply(inv, inv)}
                p, q, w = a+2*b, 2*a+b, a+b
                rows = [((a*b, 0, 0), (a*b, 2, 0), (-a*b, 1, 0))]
                if s == 1:
                    rows.extend([((b*w, 0, 0), (-a*b, 1, 0), (-b*c, -1, 1)),
                                 ((b*p, 0, 0), (b*c, 2, 1), (-b*c, 1, -1)),
                                 ((c*c, 0, -2), (b*q, 1, 0), (-a*p, 0, 0)),
                                 ((c*c, 0, -2), (3*b*w, 1, 0), (-c*p, 0, 1)),
                                 ((c*w, 0, 1), (-a*c, 0, -1), (-b*q, 1, 0))])
                for row in rows:
                    vecs = [vector(*data) for data in row]
                    require(all(sum(coords) == 0 for coords in zip(*vecs)))
                    triples += 1
                for r in (-s*a*pow(b, -1, c), -s*b*pow(a, -1, c)):
                    require((r*r-r+1) % c == 0)
                gen = [(u, v) for u in range(1, isqrt(c)+1)
                       for v in range(1, isqrt(c)+1)
                       if u*u+u*v+v*v == c and (a*u-s*b*v) % c == 0]
                require(len(gen) == 1)
                u, v = gen[0]
                swap = u < v
                if swap:
                    u, v = v, u
                require(u > v > 0)
                for l in range(1, c+1):
                    m = s*b*pow(a, -1, c)*l % c
                    x, y = (l, m) if swap else (m, l)
                    i, j = (u+v)*x+v*y, u*y-v*x
                    require(i % c == j % c == 0 and i >= c)
                    require((i*u-j*v, i*v+j*(u+v)) == (c*x, c*y))
                    require(j <= 0 or y >= u+2*v)
                    samples += 1
    require(composite > 0 and min(totals.values()) > 0)
    print("Norm tiles by sign:", totals, "including composite c:", composite)
    print("Norm exterior triples:", triples, "line residues:", samples)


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
    direction_costs()
    norm_directions()
