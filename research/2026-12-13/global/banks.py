"""Whole-side certificates, conversion in both directions and exact controls.

Python 3.10+. A side is an integer 3*i+j. Each seam is a pair of lists
following the positive boundaries of the two banks, so their directions
are opposite. No atom lengths or coordinates occur in a certificate.
The small enumeration deliberately does not implement separator DP.
"""
from collections import defaultdict
from itertools import combinations, product
import json
from pathlib import Path

from cycles import accepts, corner, heron, require, valid_angle


def next_side(d):
    return d - d % 3 + (d + 1) % 3


def length(faces, d):
    return faces[d // 3][d % 3]


def check(faces, seams):
    """Last face is the cap. Return False on an invalid certificate."""
    n = len(faces) - 1
    if n < 1 or any(len(t) != 3 for t in faces):
        return False
    if any(sorted(t) != sorted(faces[0]) for t in faces[:-1]):
        return False
    H = heron(faces[0])
    if heron(faces[-1]) != H*n*n:
        return False
    if any(len(pair) != 2 or not all(pair) for pair in seams):
        return False
    ids = [d for pair in seams for bank in pair for d in bank]
    if sorted(ids) != list(range(3*n + 3)):
        return False
    S, flat = {}, set()
    for a, b in seams:
        if sum(length(faces, d) for d in a) != sum(length(faces, d) for d in b):
            return False
        for bank in (a, b):
            flat.update(bank[1:])
        word = a[::-1] + b[::-1]
        S.update(zip(word, word[1:] + word[:1]))
    seen = set()
    for d in ids:
        if d in seen:
            continue
        ordinary, cap = [], []
        u = d
        while u not in seen:
            seen.add(u)
            i, j = divmod(u, 3)
            if u in flat:
                ordinary.append((-1, 0))
            if i < n:
                ordinary.append(corner(faces[i], j, 1))
            else:
                cap.append(corner(faces[i], j, n))
            u = next_side(S[u])
        if u != d or not valid_angle(H, ordinary, cap):
            return False
    return True


def expand(faces, seams):
    """Overlay banks. Verify the resulting ordinary dart certificate independently."""
    n = len(faces) - 1
    marks, F, J = [], [], []
    parts = [[] for _ in range(3*n + 3)]
    ties = 0
    for a, b in seams:
        left, right = list(reversed(a)), list(b)
        x = y = 0
        while left and right:
            i, j = left[-1], right[-1]
            x = x or length(faces, i)
            y = y or length(faces, j)
            h = min(x, y)
            d = len(J)
            J.extend([d + 1, d])
            parts[i].append((d, h))
            parts[j].append((d + 1, h))
            x, y = x - h, y - h
            if x == 0:
                left.pop()
            if y == 0:
                right.pop()
            if x == y == 0 and left and right:
                ties += 1
        require(not left and not right)
        for j in b:
            parts[j].reverse()
    F = [-1]*len(J)
    marks = [None]*len(J)
    for i, chain in enumerate(parts):
        k, r = divmod(i, 3)
        require(sum(h for _, h in chain) == length(faces, i))
        for j, (d, _) in enumerate(chain):
            F[d] = chain[j + 1][0] if j + 1 < len(chain) else parts[next_side(i)][0][0]
            mark = (-1, 0) if j else corner(faces[k], r, n if k == n else 1)
            marks[d] = (int(k == n), mark)
    return len(J), ties, accepts(heron(faces[0]), marks, F, J)


def compress(doc):
    """Forget geometry and all intermediate cut positions in an incidence disk."""
    faces, chains, boundary = [], [], {}

    def record(sides, paths):
        faces.append(tuple(sides))
        for path in paths:
            chains.append(path)
            for u, v in zip(path, path[1:]):
                if (v, u) in boundary:
                    del boundary[v, u]
                else:
                    require((u, v) not in boundary)
                    boundary[u, v] = True

    for face in doc["faces"]:
        record(face["side_lengths"], face["side_vertices"])
    prev = {v: u for u, v in boundary}
    require(len(prev) == len(boundary))
    a, b, c = doc["target_corners"]
    paths = []
    for x, y in ((a, c), (c, b), (b, a)):
        path = [x]
        while path[-1] != y:
            require(len(path) <= len(prev))
            path.append(prev[path[-1]])
        paths.append(path)
    record(doc["target_side_lengths"][::-1], paths)
    require(not boundary)
    owner = {(u, v): d for d, path in enumerate(chains)
             for u, v in zip(path, path[1:])}
    adj = defaultdict(set)
    for (u, v), d in owner.items():
        adj[d].add(owner[v, u])
    seen, seams = set(), []
    for root in range(len(chains)):
        if root in seen:
            continue
        bank = {root: 0}
        todo = [root]
        while todo:
            d = todo.pop()
            seen.add(d)
            for e in adj[d]:
                if e not in bank:
                    bank[e] = 1 - bank[d]
                    todo.append(e)
                require(bank[d] != bank[e])
        pair = []
        for t in (0, 1):
            links = {chains[d][0]: d for d in bank if bank[d] == t}
            start, = links.keys() - {chains[d][-1] for d in links.values()}
            word = []
            while start in links:
                d = links.pop(start)
                word.append(d)
                start = chains[d][-1]
            require(not links)
            pair.append(word)
        seams.append(pair)
    return faces, seams


def partitions(faces, pool):
    """Anchor the smallest unused side on the first bank. Never split a side."""
    if not pool:
        yield []
        return
    p = min(pool)

    def grow(a, b, gap, rest):
        if gap == 0 and a:
            if p in a:
                for tail in partitions(faces, rest):
                    yield [(a, b)] + tail
            # Continuing here also allows accidental ties in a longer seam.
        for d in sorted(rest):
            if gap <= 0:
                if p in rest or p in a:
                    yield from grow(a + [d], b, gap + length(faces, d), rest - {d})
            elif d != p:
                yield from grow(a, [d] + b, gap - length(faces, d), rest - {d})

    yield from grow([], [], 0, pool)


def controls():
    for R, T, n, expected in [
            ((3, 4, 5), (3, 4, 5), 1, True),
            ((1, 4, 4), (2, 2, 3), 1, False),
            ((3, 4, 5), (5, 5, 6), 2, True),
            ((2, 5, 5), (4, 5, 7), 2, False)]:
        trials = hits = 0
        for order in product((R, R[::-1]), repeat=n):
            faces = list(order) + [T]
            for seams in partitions(faces, set(range(3*n + 3))):
                trials += 1
                if check(faces, seams):
                    require(expand(faces, seams)[2])
                    hits += 1
        require(bool(hits) == expected)
        print(f"{R} -> {T}, N={n}, {trials} bank partitions, {hits} valid")

    path = Path(__file__).resolve().parents[2] / "disk-certificates/disk-322.json"
    faces, seams = compress(json.loads(path.read_text()))
    require(check(faces, seams))
    darts, ties, valid = expand(faces, seams)
    require(valid and not ties)
    print(f"322 tiles, {len(seams)} seams, {3*len(faces)} whole sides, {darts} darts")
    swaps = rejects = 0
    for k, pair in enumerate(seams):
        for side, word in enumerate(pair):
            for i, j in combinations(range(len(word)), 2):
                word[i], word[j] = word[j], word[i]
                swaps += 1
                ok = check(faces, seams)
                if ok:
                    require(expand(faces, seams)[2])
                else:
                    rejects += 1
                word[i], word[j] = word[j], word[i]
    require(rejects > 0)
    print(f"{rejects} of {swaps} same-total bank transpositions rejected")


if __name__ == "__main__":
    controls()
