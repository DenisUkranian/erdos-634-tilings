"""Replay the two-orientation projection on exact tilings. Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from pathlib import Path
import argparse
import sys


def cycles(points):
    return zip(points, points[1:]+points[:1])


def geometry(e, f, M, generate, verify):
    data = generate.generate(e, f, M, "beta")
    verify.check(data)
    a, b, c = e*f, f*f-e*e, f*f
    s, P, D = M*e, 3*f*f-e*e, 4*f*f-e*e
    w = F(e, 2*f), -F(1, 2*f)
    conjugate = lambda z: (z[0], -z[1])
    mul = lambda u, v: (u[0]*v[0]-D*u[1]*v[1], u[0]*v[1]+u[1]*v[0])
    scale = generate.mul
    sub = generate.sub
    det = verify.cross
    norm = lambda u: verify.norm2(u, D)
    target = verify.polygon([verify.decode(z) for z in data["target"]])
    (origin, end), = [(p, q) for p, q in cycles(target) if norm(sub(q, p)) == (s*P)**2]
    rotation = scale(F(1, s*P), conjugate(sub(end, origin)))
    align = lambda p: mul(rotation, sub(p, origin))
    Z = {0: (F(1), F(0))}
    for h in range(1, 13):
        Z[h] = mul(Z[h-1], w)
        Z[-h] = conjugate(Z[h])
    vectors = {scale(sign*l, Z[j]): (j, l, sign)
               for j in Z for l in (a, b, c) for sign in (-1, 1)}
    polygons = []
    for tri in verify.expand(data):
        aligned = [align(p) for p in verify.polygon(tri)]
        sides = {l: (j, sign, p, q) for p, q in cycles(aligned)
                 for j, l, sign in [vectors[sub(q, p)]]}
        polygons.append(sides)
    return polygons, Z


def test(e, f, M, generate, verify):
    polygons, Z = geometry(e, f, M, generate, verify)
    a, b, c = e*f, f*f-e*e, f*f
    s, P = M*e, 3*f*f-e*e
    sub, scale, det = generate.sub, generate.mul, verify.cross
    counts, signed = Counter(), Counter()
    tiles = []
    for sides in polygons:
        h, sign, p, q = sides[b]
        assert sides[a][1] == sides[c][1] == sign
        chirality = sides[a][0]-h
        assert abs(chirality) == 1 and sides[c][0] == h-2*chirality
        tiles.append((h, sign, p, q, chirality, sides[c]))
        counts[h] += 1
        signed[h] += sign
    assert len(tiles) == M*M*P and all((counts[h]-f*signed[h]) % (2*f) == 0
                                      for h in counts if h)
    tested = 0
    moment = [F(0), F(0)]
    for j in range(min(-4, min(counts)-1), max(4, max(counts)+1)+1):
        Y = lambda p: det(p, Z[j])/det(Z[j-1], Z[j])
        row = lambda p: Y(p) % f
        values = defaultdict(Counter)
        lines = defaultdict(Counter)
        for h, sg, x, z, ch, (cj, _, cp, cq) in tiles:
            if h == j:
                assert Y(x) == Y(z)
                values[row(x)]["g"] += sg
                lines[Y(x)]["g"] += sg
            if cj == j:
                assert Y(cp) == Y(cq)
                values[row(cp)]["C"] += sg
                lines[Y(cp)]["C"] += sg
            if h not in (j-1, j+1):
                continue
            low = h == j-1
            key = ("R" if low else "U") + ("A" if ch == 1 else "B")
            idx = row(x if low else z)
            values[idx][key] += sg
            if sg == 1:
                values[idx]["plus"] += 1
            else:
                values[(idx-b) % f]["minus"] += 1
        base, right, apex = (F(0), F(0)), (F(s*P), F(0)), scale(-M*f**3, Z[-3])
        assert sub(apex, right) == scale(M*f**3, Z[3])
        for exponent, edge, length in ((0, base, s*P), (3, right, M*f**3), (-3, apex, M*f**3)):
            if exponent == j:
                values[row(edge)]["E"] = length
                lines[Y(edge)]["g"] -= s if j == 0 else 0
                lines[Y(edge)]["C"] -= 2*s if j == 0 else M*f
        for y, v in lines.items():
            k, kr = divmod(v["g"], f)
            m, mr = divmod(-v["C"]-v["g"], e)
            assert kr == mr == 0
            moment[j%2] -= 2*f*m*y
            moment[1-j%2] += 2*e*k*y
        if -3 < j <= 3:
            start = base if j <= 0 else right
            assert row(start) == row(apex)
            values[row(start)]["W"] += Y(sub(apex, start))
        charge = signed[j-1]+signed[j+1]
        if abs(j) != 1 and charge:
            assert counts[j-1]+counts[j+1] >= f*f
        first = (-s*b if j == -1 else 0) % f
        projected = Counter((first+i*b) % f for i in range(s) if abs(j) == 1)
        rows = {r % 1 for r in values} | {F(0)}
        for part in rows:
            start = first if part == 0 else part
            orbit = [(start+b*i) % f for i in range(f)]
            ks = set()
            for y in orbit:
                v = values[y]
                assert a*(v["RA"]+v["UB"])+b*v["g"]+c*v["C"] == v["E"]
                assert -c*(v["RB"]+v["UA"])-a*v["g"] == v["W"]
                jump = s if abs(j) == 1 and y == (first+s*b) % f else 0
                k = v["plus"]-v["minus"]-projected[y]
                ks.add(k)
                assert (v["plus"]-values[(y-b) % f]["minus"]-jump) % f == 0
                tested += 1
            assert len(ks) == 1
            if abs(j) != 1 and next(iter(ks)):
                assert sum(values[y]["plus"]+values[y]["minus"] for y in orbit) >= f*f
    n_even = sum(v for h, v in counts.items() if h % 2 == 0)
    assert moment[1] == b*(n_even+s*s), (moment[1], b*(n_even+s*s))
    assert moment[0] == b*(s*s-n_even), (moment[0], b*(s*s-n_even))
    return len(tiles), tested


def check_even():
    """Minimize the aggregate central recurrence for every starting residue."""
    from math import gcd
    tested = 0
    for f in range(2, 48):
        for e in range(1, f):
            if gcd(e, f) != 1:
                continue
            s = 2*e
            I = Counter(t % f for t in range(s))
            bound = 4*e*(f-e)+2*f*max(0, s-f-f//2)
            best = None
            for start in range(f):
                q = start
                cost = s
                for j in range(f):
                    q = (q-I[j]+s*(j == s % f)) % f
                    cost += 2*q
                assert q == start and (cost+s*s) % (2*f) == 0
                best = cost if best is None else min(best, cost)
            assert best == bound
            tested += 1
    print(f"Even population bound verified for {tested} coprime pairs.")


SAMPLES = [(1, 2, 2), (1, 2, 3), (1, 3, 4), (2, 3, 3), (2, 3, 5),
           (3, 4, 4), (3, 4, 7), (2, 5, 7), (4, 5, 5)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[3])
    args = parser.parse_args()
    if not __debug__:
        parser.error("assertions must be enabled")
    sys.path.insert(0, str(args.root / "research/w-beta-caps"))
    check_even()
    import generate
    import verify
    counts = [test(*s, generate, verify) for s in SAMPLES]
    print(f"Checked {len(SAMPLES)} tilings, {sum(x for x,y in counts)} tiles, "
          f"{sum(y for x,y in counts)} projected rows.")


if __name__ == "__main__":
    main()
