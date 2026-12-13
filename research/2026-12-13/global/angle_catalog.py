"""Exact angular and corner tables for INFINITE.md. Standard library only."""
from itertools import combinations_with_replacement, product
from math import gcd

from forms import cross, primitive, require


def dot(r, x):
    return sum(i*j for i, j in zip(r, x))


def canonical(p):
    return min(tuple(sorted(p)), tuple(sorted(-x for x in p)))


def rank_one():
    lines = {canonical(p) for p in product(range(-2, 3), repeat=3)
             if min(p) < 0 < max(p) and gcd(*p) == 1}
    expected = {(-2, -2, 1), (-2, -1, 1), (-2, -1, 2), (-2, 0, 1),
                (-1, -1, 1), (-1, 0, 1), (-1, -1, 2)}
    require(lines == {canonical(p) for p in expected})
    corners = set()
    for p in sorted(expected):
        for m in range(-1, 2):
            C = tuple(1 + m*x for x in p)
            if min(C) < 0 or sum(C) < 3:
                continue
            if sum(C) == 3 and C != (0, 0, 3):
                require(C == (1, 1, 1) or p == (-1, 0, 1))
            else:
                corners.add(C)
    require(corners == {(3, 3, 0), (3, 2, 0), (3, 1, 0), (2, 2, 0), (0, 0, 3)})
    for a, b in ((3, 3), (3, 2), (3, 1), (2, 2)):
        items = [(i, j) for i in range(a+1) for j in range(b+1) if i or j]
        choices = [part for part in combinations_with_replacement(items, 3)
                   if tuple(map(sum, zip(*part))) == (a, b)]
        if (a, b) == (3, 2):
            slopes = {tuple(sorted(abs(2*i-3*j) for i, j in p)) for p in choices}
            require(slopes == {(3, 3, 6), (1, 2, 3), (1, 3, 4),
                               (2, 4, 6), (2, 2, 4), (1, 1, 2)})
        if (a, b) == (3, 3):
            admissible = [part for part in choices
                          if all((i == j or (i-j == 1 and j in (0, 2))
                                  or (j-i == 1 and i in (0, 2))) for i, j in part)
                          and any(i != j for i, j in part)]
            require(admissible == [((0, 1), (1, 0), (2, 2))])
        if (a, b) in ((3, 1), (2, 2)):
            require(len(choices) == (2 if a == 3 else 3))
    print("rank one: 7 lines, 5 exceptional exterior totals")


def balanced(x):
    a, b, c = x
    rows = []
    for i in range(-2, 2*sum(x)//a - 1):
        for j in range(-2, 2*sum(x)//b - 1):
            z = -i*a-j*b
            if z % c == 0 and z >= -2*c and (i or j):
                rows.append((i, j))
    for i, j in rows:
        signs = [i*h-j*g for g, h in rows]
        if min(signs) >= 0 or max(signs) <= 0:
            return False
    return bool(rows)


def rank_two():
    tests = {(-2, -2, 1): (1, 1, 4), (-2, -2, 2): (1, 1, 2),
             (-2, -2, 3): (1, 2, 2), (-2, -1, 1): (1, 1, 3),
             (-2, -1, 2): (1, 2, 2), (-2, 0, 1): (1, 1, 2),
             (-1, -1, 1): (1, 1, 2)}
    require(set(tests) == {p for p in combinations_with_replacement(range(-2, 4), 3)
                           if sum(p) < 0 < max(p)})
    candidates = {(1, 1, 1)}
    for p, w in tests.items():
        require(dot(p, w) == 0 and min(w) > 0)
        candidates.add(tuple(sorted(primitive(w))))
        for q in product(*(range(-2, (2*sum(w)-1)//c - 1) for c in w)):
            if dot(w, q) >= 0:
                continue
            x = tuple(sorted(primitive(cross(p, q))))
            if min(x) > 0:
                candidates.add(x)
    kept = sorted((x for x in candidates if balanced(x)), key=lambda t: (sum(t), t))
    require((len(candidates), len(kept), max(map(sum, kept))) == (61, 48, 33))
    require(max(sum(t) - 21*t[0] for t in kept) == 0)
    print("rank two: 61 candidates, 48 after the balance test, maximum sum 33")
    print(*kept)


if __name__ == "__main__":
    rank_one()
    rank_two()
