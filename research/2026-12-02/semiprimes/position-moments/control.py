"""Check volume moments directly by barycentric integration on complete 143 tilings."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import json
import sys

RESEARCH = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(RESEARCH / "2026-11-26/semiprimes/joint-cell-tree"))
from controls import geom, reconstruct, cell, step


def partitions(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for rest in partitions(n-i, k-1):
                yield (i, *rest)


def powers(verts, axis, degree):
    for exps in partitions(degree, len(verts)):
        coeff = factorial(degree)
        value = 1
        for v, e in zip(verts, exps):
            coeff //= factorial(e)
            value *= v[axis] ** e
        yield exps, coeff * value


def average(verts, i, j):
    # Uniform average on the actual simplex.
    k = len(verts) - 1
    total = 0
    for x, vx in powers(verts, 0, i):
        for y, vy in powers(verts, 1, j):
            value = vx * vy
            for a, b in zip(x, y):
                value *= factorial(a+b)
            total += value
    return F(total * factorial(k), factorial(i+j+k))


def residue(q, c):
    return q.numerator * pow(q.denominator, -1, c) % c


def verify_143(which):
    g = geom.Geometry(5, 3, 7)
    tiles, _ = geom.read_tiles(g, which)
    polys, *_ = geom.check_full_tiling(g, tiles)
    lifts, spine = reconstruct(g, tiles, polys)
    mid = spine[:-1]
    long_lifts = [step(lifts[i], cell(g, tile[1]+tile[3], g.vertices(tile)[-1]))
                  for i, tile in enumerate(tiles)]
    native = []
    for marker in (spine[:1], spine):
        axial = len(marker) == 1
        inside = [tile for i,tile in enumerate(tiles)
                  if (lifts[i][:2] != mid if axial else lifts[i][:3] == spine)]
        even = sum(geom.eps(t) for t in inside if t[1] % 2 == 0)
        odd = sum(geom.eps(t) for t in inside if t[1] % 2)
        current = sum(geom.eps(t) for i,t in enumerate(tiles)
                      if lifts[i] == mid and long_lifts[i] == marker)
        d = g.a-g.b
        correction = (2*g.c*g.c - d*d) if axial else -g.c*g.c
        assert g.c*current == d*even - g.c*odd - correction
        native.append(current)
    print(which, "standard native middle currents", native,
          "middle shapes", len({t[2:] for i,t in enumerate(tiles) if lifts[i] == mid}))
    groups = defaultdict(list)
    for i,tile in enumerate(tiles):
        groups[lifts[i]].append(tile)
    outer = [(0,0), (g.A,0), (0,g.B)]
    for lift, group in groups.items():
        root = len(lift) == 1
        origins = (0,0,0) if root else group[0][0]
        def chart(p):
            vec = g.mult(g.unit(-lift[-1][0],0), g.sub(p,origins))
            assert vec[2] == 0
            return vec[:2]
        triangles = []
        endpoints = [Counter(), Counter(), Counter()]
        apices = Counter()
        for tile in group:
            poly = tuple(map(chart,g.vertices(tile)))
            _, _, j, hand = tile
            start, apex, end = poly if hand == 1 else poly[::-1]
            sign = geom.eps(tile)
            triangles.append((poly, (start,apex), (apex,end), sign))
            apices[sign] += apex[0]
            for axis, p, q in [(j,start,apex), (j+hand,apex,end)]:
                endpoints[axis%3][tuple(v % g.c for v in q)] += hand
                endpoints[axis%3][tuple(v % g.c for v in p)] -= hand
        if root:
            for axis,p,q in [(0,outer[0],outer[1]), (1,outer[2],outer[0])]:
                endpoints[axis][tuple(v % g.c for v in q)] -= 1
                endpoints[axis][tuple(v % g.c for v in p)] += 1
        assert not any(any(row.values()) for row in endpoints)
        for i in range(g.c-2):
            for j in range(g.c-2-i):
                area = sum(g.a*g.b*average(poly,i,j) for poly,_,_,_ in triangles)
                short = sum(s*(g.a*average(aa,i,j)-g.b*average(bb,i,j))
                            for _,aa,bb,s in triangles)
                if root:
                    area -= g.A*g.B*average(outer,i,j)
                    short -= g.A*average(outer[:2],i,j) + g.B*average((outer[2],outer[0]),i,j)
                assert residue(area, g.c) == residue(short, g.c) == 0
        print(which, "axial" if root else "ordinary", "tiles", len(group),
              "moment rows", (g.c-2)*(g.c-1), "positive/negative apex x sums modulo 7",
              (apices[1] % g.c, apices[-1] % g.c))


def local_lines(N):
    path = RESEARCH / "2026-11-20/semiprimes/continuation/common-obstruction/boundary"
    data = json.loads((path / f"mixed_cycle_{N}.json").read_text())
    c = data["tile"][2]
    rows = defaultdict(list)
    for tile in data["placements"]:
        if tile["role"] == "interior":
            x,y,e = tile["q"]
            dx,dy,ee = data["shift"]
            assert ee == e and (x-dx)%c**e == (y-dy)%c**e == 0
            rows[tile["j"],tile["s"]].append(((x-dx)//c**e % c,(y-dy)//c**e % c))
    assert len(rows) == 2
    for pts in rows.values():
        assert len(pts) == len(set(pts)) == c and len({x for x,y in pts}) == 1
    print(N, "local balanced patch; distinct residues per orientation", [len(set(p)) for p in rows.values()])


if __name__ == "__main__":
    verify_143("known")
    verify_143("macro")
    local_lines(3431)
    local_lines(5063)
