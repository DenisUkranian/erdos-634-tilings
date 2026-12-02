"""Check the gate endpoint boundary in the ordinary chart from physical 143 coordinates."""
from collections import Counter, defaultdict
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "2026-11-26/semiprimes/joint-cell-tree"))
from controls import geom, reconstruct, cell, step


def check(which):
    g = geom.Geometry(5,3,7)
    tiles,_ = geom.read_tiles(g,which)
    polygons,*_ = geom.check_full_tiling(g,tiles)
    lifts,spine = reconstruct(g,tiles,polygons)
    B = spine[:-1]
    origin = next(tile[0] for i,tile in enumerate(tiles) if lifts[i]==B)
    def reduced(point):
        p = g.mult(g.unit(-1,0),g.sub(point,origin))
        assert p[2] == 0
        return tuple(x % g.c for x in p[:2])
    banks = defaultdict(Counter)
    shapes = defaultdict(set)
    for i,tile in enumerate(tiles):
        if lifts[i] != B:
            continue
        ends = g.vertices(tile)
        gate = step(B,cell(g,tile[1]+tile[3],ends[-1]))
        banks[gate][reduced(ends[0])] += 1
        banks[gate][reduced(ends[-1])] -= 1
        shapes[gate].add(tile[2:])
    assert all(not any(row.values()) for row in banks.values())
    print(which, "143 ordinary banks",len(banks),"distinct oriented shapes",
          len(set.union(*shapes.values())), "nonempty endpoint imbalances",0)


if __name__ == "__main__":
    check("known")
    check("macro")
