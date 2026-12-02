"""Exact torus endpoint columns, their ranks and the extremal antipodal inventory."""
from collections import Counter
from itertools import combinations, product

UNITS = [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]


def dot(w, p):
    return w[0] * p[0] + w[1] * p[1]


def column(a, b, c, j, hand, w):
    rows = [Counter() for _ in range(3)]
    start = -a * dot(w, UNITS[j])
    end = b * dot(w, UNITS[(j + hand) % 6])
    rows[j % 3][0] += hand
    rows[j % 3][start % c] -= hand
    rows[(j + hand) % 3][end % c] += hand
    rows[(j + hand) % 3][0] -= hand
    return rows


def minor_nonzero(u, v, i, j, c):
    coeff = [0] * c
    for sign, left, right in [(1, u[i], v[j]), (-1, u[j], v[i])]:
        for x, m in left.items():
            for y, n in right.items():
                coeff[(x + y) % c] += sign * m * n
    return len(set(coeff)) != 1  # Phi_c = 1+X+...+X^(c-1)


def check_pairs(a, b, c):
    templates = list(product(range(6), (-1, 1)))
    frequencies = [(1, k) for k in range(c)] + [(0, 1)]
    ranks = Counter()
    axes = lambda t: {t[0] % 3, (t[0] + t[1]) % 3}
    for s, t in combinations(templates, 2):
        deficient = []
        for w in frequencies:
            u, v = [column(a, b, c, *i, w) for i in (s, t)]
            if not any(minor_nonzero(u, v, i, j, c) for i, j in combinations(range(3), 2)):
                deficient.append(w)
            for gate_template in (s, t):
                j, hand = gate_template
                zero_on_long = (a*dot(w, UNITS[j]) + b*dot(w, UNITS[(j+hand) % 6])) % c == 0
                if s[1] != t[1] and axes(s) == axes(t) and zero_on_long:
                    assert w not in deficient
        if axes(s) != axes(t):
            assert not deficient
            ranks["different axes"] += 1
        elif s[1] == t[1]:
            assert len(deficient) == 3
            ranks["antipodal"] += 1
        else:
            ranks["swapped"] += 1
    return dict(ranks)


def equality(c):
    # Coordinates in the two short-step vectors, with the majority defining the frame.
    pts = list(product(range(c), repeat=2))
    small = {(x,y): int(x + (-y) % c >= c) for x,y in pts}
    large = {(x,y): small[(x-1) % c,y] + int(y == 0) for x,y in pts}
    assert sum(large.values()) == c*(c+1)//2 and sum(small.values()) == c*(c-1)//2
    for x,y in pts:
        assert large[x,y] - small[(x-1) % c,y] == int(y == 0)
        assert large[x,y] - small[x,(y+1) % c] == int(x == 0)
    # Independently count the apices in the abstract c-by-c subdivision of a triangle
    # with vertices -A,0,B scaled by c. Index points by offsets from the obtuse corner.
    positive, negative = Counter(), Counter()
    for i in range(c):
        for j in range(c-i):
            positive[-i % c,j % c] += 1
            if i+j+1 < c:
                negative[-(i+1) % c,(j+1) % c] += 1
    assert all(positive[p] == large[p] and negative[p] == small[p] for p in pts)
    gate = Counter()
    for (x,y), n in large.items():
        gate[(x-y-1) % c] += n
    for (x,y), n in small.items():
        gate[(x-y+1) % c] -= n
    assert all(n % c == 0 for n in gate.values())
    return sum(small.values()), sum(large.values())


def current_costs(c):
    # Integrate current minus g around the cycle, then shift its least entry to zero.
    for gap in range(1, c):
        profile = [0]
        for t in range(1, c):
            profile.append(profile[-1] - 2 + (c if t == gap else 0))
        assert profile[-1] - 2 + c == profile[0]
        minimum_mass = sum(x - min(profile) for x in profile)
        assert 2*minimum_mass + 2*c == 2*c*max(gap, c-gap)
    for g in range(1, c):
        single = [g*(c-1-t) for t in range(c)]
        assert 2*sum(single) + c*g == g*c*c


if __name__ == "__main__":
    for a,b,c in [(5,3,7), (33,7,37), (35,13,43)]:
        current_costs(c)
        print(c, check_pairs(a,b,c), "equality sign counts", equality(c))
