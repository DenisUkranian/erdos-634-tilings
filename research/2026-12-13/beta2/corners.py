"""Exact coordinates for the residual polygons and tests of the corner reduction."""
from fractions import Fraction as F
from math import gcd
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "w-beta-caps"))
from generate import mul, add, sub
from verify import area2, contained, lengths, disjoint, polygon, norm2


def cases(e, f):
    """Yield (shift or None, residual, triangle, strip) in metric diag(1,4f²−e²)."""
    if not (f < 3*e < 3*f and gcd(e, f) == 1):
        raise ValueError("expected coprime f/3 < e < f")
    a, b, c, P = e*f, f*f-e*e, f*f, 3*f*f-e*e
    O, D, E = (e*P, b), (0, 0), (2*e*P, 0)
    L = mul(F(1, 2*f*c), sub(D, O))
    p = mul(c, L)
    q = add(p, (a, 0))
    Y, B = add(O, mul(f, p)), add(O, mul(f, q))
    yield None, [Y, D, E, O, B], [O, Y, B], []
    for j in range(e+1):
        T = add(O, mul(f*c-j*a, L))
        J, X, U = add(T, mul(f, p)), add(T, mul(f, q)), (f*a, 0)
        yield j, [O, T, X]+([U] if j else [])+[E], [T, J, X], [J, X, U, D] if j else []


def audit(e, f):
    a, b, c, P, metric = e*f, f*f-e*e, f*f, 3*f*f-e*e, 4*f*f-e*e
    tile = sorted([a*a, b*b, c*c])
    target = polygon([(e*P, b), (0, 0), (2*e*P, 0)])
    unit = F(e*b, 2)   # double area in the displayed coordinates
    assert area2(target) == 4*P*unit
    count = 0
    for j, rest, tri, strip in cases(e, f):
        grid = polygon(tri)
        assert contained(grid, target)
        assert lengths(tri, metric) == [f*f*s for s in tile]
        assert area2(grid) == f*f*unit
        if strip:
            J, X, U, D = strip
            assert add(J, U) == add(X, D)
            x, y = mul(F(1, e), sub(U, D)), mul(F(1, j), sub(J, D))
            assert sorted(norm2(v, metric) for v in (x, y, sub(x, y))) == tile
            region = polygon(strip)
            assert contained(region, target) and disjoint(region, grid)
            assert area2(region) == 2*e*j*unit
        assert len(set(rest)) == len(rest)
        assert abs(area2(rest)) == (4*P-f*f-2*e*(j or 0))*unit
        count += 1
    return count


if __name__ == "__main__":
    if not __debug__:
        sys.exit("assertions must be enabled")
    import generate
    import verify
    from row_cut import geometry
    tiles, _ = geometry(1, 2, 2, generate, verify)
    _, rest, tri, _ = next(cases(1, 2))
    patch = polygon(tri)
    inside = 0
    for tile in tiles:
        vertices = polygon([x for _, _, x, _ in tile.values()])
        if contained(vertices, patch):
            inside += 1
        else:
            assert disjoint(vertices, patch)
    assert inside == 4 and len(tiles)-inside == 40
    print("The positive 44-tile control contains the predicted four-tile corner.")
    pairs = [(e, f) for f in range(2, 32) for e in range(f//3+1, f) if gcd(e, f) == 1]
    n = sum(audit(e, f) for e, f in pairs)
    print(f"{n} residual polygons and removed regions checked for {len(pairs)} pairs.")
