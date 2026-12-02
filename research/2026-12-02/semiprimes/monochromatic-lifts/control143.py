"""Check both physical bank charts on the complete rational 143 certificates."""
from collections import Counter, defaultdict
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[3] /
                       "2026-11-26/semiprimes/joint-cell-tree"))
from controls import geom, reconstruct, cell, step


def verify(which):
    g = geom.Geometry(5, 3, 7)
    tiles, _ = geom.read_tiles(g, which)
    polygons, *_ = geom.check_full_tiling(g, tiles)
    lifts, spine = reconstruct(g, tiles, polygons)
    banks = defaultdict(list)
    children = set()
    signs = defaultdict(Counter)
    for i, tile in enumerate(tiles):
        _, height, _, hand = tile
        vertices = g.vertices(tile)
        short = lifts[i]
        long = step(short, cell(g, height + hand, vertices[-1]))
        banks[short, long].append(i)
        signs[short][geom.eps(tile)] += 1
        children.add(max((short, long), key=len))

    def vector(indices, chart):
        x = y = 0
        for i in indices:
            v = g.vertices(tiles[i])
            p, q = [geom.point(g, g.mult(g.unit(-chart, 0), v[j])) for j in (-1, 0)]
            dx, dy = geom.sub(q, p)
            x += dx / g.c
            y += dy / g.c
        return x, y

    checks = native = 0
    for (v, w), indices in list(banks.items()):
        chart = v[-1][0]
        x, y = vector(indices, chart)
        if len(v) > 1:
            assert x.denominator == y.denominator == 1
            checks += 1
        X, Y = vector(indices, w[-1][0])
        assert X.denominator == Y.denominator == 1
        headings = Counter()
        for i in indices:
            unit = vector([i], w[-1][0])
            j = g.U.index(unit)
            assert (-1)**j == -geom.eps(tiles[i])
            headings[j] += 1
        character = sum((-1)**j * count for j, count in headings.items())
        t = (character - X + Y) / 3
        assert t.denominator == 1
        assert (X+t, Y-t, t) == tuple(headings[j]-headings[j+3] for j in range(3))
        assert abs(X+t) + abs(Y-t) + abs(t) <= len(indices)
        if v in (spine[:1], spine[:2], spine) and w in (spine[:1], spine[:2], spine):
            native += 1

    # A second derivation directly in physical coordinates includes the full wall.
    for v in children:
        w = v[:-1]
        xv, yv = vector(banks[v, w], 0)
        xw, yw = vector(banks[w, v], 0)
        wall = (0, 0)
        if spine[:len(v)] == v:
            p, q, _, _ = g.walls()[1]
            wall = geom.sub(geom.point(g, q), geom.point(g, p))
        assert (g.c*(xw-xv), g.c*(yw-yv)) == wall
    ordinary = [s for v,s in signs.items() if len(v)>1]
    assert all(len(s)==2 for s in ordinary)
    print(which, "tiles", len(tiles), "edges", len(children), "native banks", native,
          "ordinary bank divisibilities", checks, "ordinary sign counts",
          [(s[1],s[-1]) for s in ordinary])


if __name__ == "__main__":
    verify("known")
    verify("macro")
