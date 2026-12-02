"""Exact determinants at the long-gate character of the singleton hand."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, islice, permutations
import numpy as np
from orientation_check import column, minor_nonzero, UNITS


def determinant(cols, c):
    coeff = [0]*c
    for perm in permutations(range(3)):
        inversions = sum(perm[i]>perm[j] for i,j in combinations(range(3),2))
        sign = (-1)**inversions
        for x,u in cols[0][perm[0]].items():
            for y,v in cols[1][perm[1]].items():
                for z,w in cols[2][perm[2]].items():
                    coeff[(x+y+z)%c] += sign*u*v*w
    return len(set(coeff)) > 1


def census(a,b,c):
    counts = Counter()
    exceptional = []
    for hand in [-1,1]:
        for j in range(6):
            A,B = UNITS[j],UNITS[(j+hand)%6]
            w = a*A[1]+b*B[1], -a*A[0]-b*B[0]
            for k,l in combinations(range(6),2):
                ts = [(j,hand),(k,-hand),(l,-hand)]
                cols = [column(a,b,c,*t,w) for t in ts]
                full = determinant(cols,c)
                pair_rank = any(minor_nonzero(cols[1],cols[2],i,h,c)
                                for i,h in combinations(range(3),2))
                forced = full or not pair_rank
                counts[forced] += 1
                if not forced and j==0 and hand==1:
                    exceptional.append((k,l))
    assert counts == {True:168, False:12}
    assert exceptional == [(1,4)]
    print(c, "singleton forced uniform / exceptional:", counts[True], counts[False])


def projected_profiles(a, b, c, impulses):
    """Balance the two projected endpoint rows on the singleton-hand quotient."""
    m = a * pow(b, -1, c) % c
    n = b * pow(a, -1, c) % c
    y = -n * pow(m, -1, c) % c
    mass = sum(impulses.values())
    single = [c * impulses.get(t, 0) for t in range(c)]
    dx = [sum(single[(t-i) % c] for i in range(1, n+1)) - (n+1)*mass for t in range(c)]
    dy = [sum(single[(t+i*y) % c] for i in range(1, m+1)) - (m+1)*mass for t in range(c)]
    reverse = {0: 0}
    u = 0
    for _ in range(c-1):
        t = (u+1) % c
        v = (t+y) % c
        reverse[v] = reverse[u] + dx[t] - dy[t]
        u = v
    assert len(reverse) == c
    forward = [reverse[(t-1) % c] + dx[t] for t in range(c)]
    assert forward == [reverse[(t+y) % c] + dy[t] for t in range(c)]
    offset = min(min(forward), min(reverse.values()))
    F = [v-offset for v in forward]
    H = [reverse[t]-offset for t in range(c)]
    # Audit the unfactored directed short endpoints, using the axial-coordinate
    # columns instead of the geometric-series inversion used above.
    w = (pow(a, -1, c), y*pow(b, -1, c) % c)
    rows = [[0]*c for _ in range(3)]
    for tpl, profile in [((0,1),F), ((3,1),H), ((1,-1),single)]:
        for row, poly in zip(rows, column(a,b,c,*tpl,w)):
            for t in range(c):
                row[t] += sum(v*profile[(t-i) % c] for i,v in poly.items())
    assert not any(any(row) for row in rows)
    assert sum(F)+sum(single) == sum(H) and min(F+H) == 0
    return F, H, single


def projection_price(a,b,c,impulses):
    return sum(map(sum, projected_profiles(a,b,c,impulses)))


def unrestricted_prices(a,b,c):
    # Each component's unknown additive constant may now be chosen independently.
    f,h,_ = projected_profiles(a,b,c,{0:1})
    shifts_f = np.array([np.roll(f,i) for i in range(c)], dtype=np.int64)
    shifts_h = np.array([np.roll(h,i) for i in range(c)], dtype=np.int64)
    prices = []
    for size in range(1,6):
        positions = combinations_with_replacement(range(c),size-1)
        best = None
        while chunk := list(islice(positions,2000)):
            ids = np.array([(0,*row) for row in chunk])
            F = shifts_f[ids].sum(axis=1)
            H = shifts_h[ids].sum(axis=1)
            cost = c*size + F.sum(axis=1) + H.sum(axis=1) - c*(F.min(axis=1)+H.min(axis=1))
            candidate = int(cost.min())
            best = candidate if best is None else min(candidate,best)
        prices.append(best)
    return prices


if __name__ == "__main__":
    for a,b,c in [(5,3,7),(33,7,37),(35,13,43)]:
        census(a,b,c)
        print(c, "single label (one / two blocks), best two labels:",
              projection_price(a,b,c,{0:1}), projection_price(a,b,c,{0:2}),
              min(projection_price(a,b,c,{0:1,i:1}) for i in range(1,c)))
        print(c, "free sign totals; one to five singleton blocks", unrestricted_prices(a,b,c))
