"""Extract the two rational row spaces defining all tile shapes for one map.

Side labels 0,1,2 name a,b,c. The same labels on angles are opposite those
sides. The last triangular face is a cap with no prescribed measurements.
This checks completed systems, not the asymptotic separator algorithm.
"""
from math import gcd
from pathlib import Path
import json

from banks import check, compress, expand, next_side
from cycles import require


def cross(x, y):
    return tuple(x[i-2]*y[i-1] - x[i-1]*y[i-2] for i in range(3))


def primitive(x):
    g = gcd(*x)
    if not g:
        return tuple(x)
    if next(a for a in x if a) < 0:
        g = -g
    return tuple(a//g for a in x)


def basis(rows):
    a = b = None
    for r in rows:
        if any(r):
            if a is None:
                a = primitive(r)
            elif b is None:
                if any(cross(a, r)):
                    b = primitive(r)
            else:
                require(sum(t*u for t, u in zip(cross(a, b), r)) == 0)
    if a is None:
        return ()
    if b is None:
        require(min(a) < 0 < max(a))
        return (a,)
    require(min(primitive(cross(a, b))) > 0)
    return (a, b)


def extract(orders, seams):
    n = len(orders)
    require(n > 0 and all(sorted(row) == [0, 1, 2] for row in orders))
    ids = [d for pair in seams for bank in pair for d in bank]
    require(sorted(ids) == list(range(3*n + 3)))
    S, flat = {}, set()
    lengths, angles = [], []
    outer = [None]*3

    def name(d):
        return orders[d//3][d % 3]

    for pair in seams:
        require(len(pair) == 2 and all(pair))
        a, b = pair
        for bank in pair:
            flat.update(bank[1:])
        word = a[::-1] + b[::-1]
        S.update(zip(word, word[1:] + word[:1]))
        caps = [d for d in word if d >= 3*n]
        if caps:
            require(len(caps) == 1 and [caps[0]] in pair)
            row = [0]*3
            for d in word:
                if d < 3*n:
                    row[name(d)] += 1
            outer[caps[0] % 3] = tuple(row)
        else:
            row = [0]*3
            for d in a:
                row[name(d)] += 1
            for d in b:
                row[name(d)] -= 1
            lengths.append(row)
    # Connectivity of the oriented surface.
    todo, visited = [0], set()
    while todo:
        d = todo.pop()
        if d not in visited:
            visited.add(d)
            todo.extend((S[d], next_side(d)))
    require(len(visited) == len(ids))
    vertices = 0
    seen = set()
    for d in ids:
        if d in seen:
            continue
        vertices += 1
        row = [0]*3
        cap = straight = 0
        u = d
        while u not in seen:
            seen.add(u)
            straight += int(u in flat)
            if u >= 3*n:
                cap += 1
            else:
                row[name(next_side(u))] += 1
            u = next_side(S[u])
        require(u == d and cap <= 1 and straight <= 1 and sum(row) > 0)
        if cap:
            require(straight == 0)
        else:
            angles.append([v + straight - 2 for v in row])
    require(vertices + len(seams) == 2*n + 4)
    return basis(lengths), basis(angles), tuple(outer)


def grid(k, ties):
    """The barycentric k by k dilation. Optionally join collinear seams."""
    store, centers = {}, []
    for i in range(k):
        for j in range(k-i):
            a, b, c, d = (i, j), (i+1, j), (i, j+1), (i+1, j+1)
            centers.append((a, b, c))
            if i+j+2 <= k:
                centers.append((d, c, b))
    for h, tri in enumerate(centers):
        for s, x in enumerate(tri):
            y = tri[(s+1) % 3]
            store[x, y] = 3*h + s
    groups = {}
    for (x, y), h in store.items():
        if (y, x) not in store:
            continue
        typ = h % 3
        level = (x[1], sum(x), x[0])[typ]
        if h > store[y, x]:
            continue
        a, b = (h, store[y, x]) if (y[0]-x[0], y[1]-x[1]) in (
            (1, 0), (-1, 1), (0, -1)) else (store[y, x], h)
        groups.setdefault((typ, level, -1 if ties and typ == 0 else a), []).append(
            ((x[0]+y[0], x[1]+y[1], -x[1]-y[1])[typ], a, b))
    pairs = []
    for group in groups.values():
        group.sort()
        pairs.append([[a for _, a, _ in group], [b for _, _, b in group[::-1]]])
    cap = 3*k*k
    pairs += [
        [[cap], [store[(0, j+1), (0, j)] for j in reversed(range(k))]],
        [[cap+1], [store[(k-j, j), (k-j-1, j+1)] for j in range(k)]],
        [[cap+2], [store[(i, 0), (i+1, 0)] for i in range(k)]]]
    return [(0, 1, 2)]*(k*k), pairs


def test():
    for k in (1, 2, 3, 4, 7):
        for ties in (False, True):
            orders, seams = grid(k, ties)
            L, A, target = extract(orders, seams)
            require(L == A == () and target == ((0, 0, k), (0, k, 0), (k, 0, 0)))
            for tile in ((4, 5, 7), (3, 4, 5), (1, 8, 8), (1, 1, 1)):
                faces = [tile]*(k*k) + [tuple(k*x for x in tile[::-1])]
                require(check(faces, seams))
                size, hits, valid = expand(faces, seams)
                require(valid and size == 3*k*k + 3*k)
                require(hits == ((k-1)*(k-2)//2 if ties else 0))
    print("40 grid controls passed, including ties and unrestricted shapes")
    path = Path(__file__).resolve().parents[2] / "disk-certificates/disk-322.json"
    doc = json.loads(path.read_text())
    faces, seams = compress(doc)
    abc = tuple(sorted(faces[0]))
    orders = [tuple(abc.index(s) for s in t) for t in faces[:-1]]
    L, A, target = extract(orders, seams)
    require(tuple(sum(c*r for c, r in zip(row, abc)) for row in target) == faces[-1])
    require(all(sum(c*r for c, r in zip(row, abc)) == 0 for row in L))
    require(check(faces, seams))
    if len(L) == 2:
        require(primitive(cross(*L)) == abc)
    print("322 tiles, length rows", L, "angle rows", A, "cap", target)


if __name__ == "__main__":
    test()
