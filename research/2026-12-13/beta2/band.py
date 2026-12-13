"""Compare the apex exclusion to the unchanged 13-family census."""
from collections import Counter, defaultdict
from hashlib import sha256
from math import gcd, isqrt
import sys
from d_one import A, B, G, PI, fans, rem
from impact import census, decision, norm_rows, old_rule


def reject(row):
    family, e, f, _, scale = row
    return family == "beta" and scale*(f*f-e*e) < f*(e+1)


def local_checks():
    # A displaced strip at Y. A preceding gamma leaves a negative
    # coefficient. The other angles leave no gamma neighbor.
    assert fans(rem(PI, A, A, A)) == {(0, 2, 0)}
    assert fans(rem(PI, A, A, B)) == {(1, 1, 0)}
    assert not fans(rem(PI, A, A, G))
    # A C2 followed by C2 does allow a gamma. Do not forbid this
    # configuration by angles alone.
    assert (0, 0, 1) in fans(rem(PI, A, B))
    assert fans(rem(PI, A, G)) == {(0, 1, 0)}
    for e in range(1, 31):
        for f in range(e+1, 32):
            if gcd(e, f) != 1:
                continue
            a, b, c = e*f, f*f-e*e, f*f
            # Enumerate all bank inventories at lengths wc+lb.
            top = (e-1)*c+(f-1)*b
            targets = {w*c+l*b: (0, l, w) for w in range(e) for l in range(f)}
            assert len(targets) == e*f
            for i in range(top//a+1):
                for j in range((top-i*a)//b+1):
                    for k in range((top-i*a-j*b)//c+1):
                        value = i*a+j*b+k*c
                        if value in targets:
                            assert targets[value] == (i, j, k)


def scales(e, f):
    d = f-e
    b = d*(f+e)
    lower = max(2, (f+3*e-1)//(2*e), (f*(e+1)+b-1)//b)
    upper = min(f, max((f+e-1)//e, 1+(f+d-1)//d))
    z = min(e, d)
    assert 3*f-2*z < 6*lower*z
    assert lower <= upper <= min(2*lower+2, (f+z-1)//z+1)
    assert not reject(("beta", e, f, 0, lower))


def denominators(top):
    # Direct integer test and independent threshold in each column f.
    new = previous = 0
    for f in range(4, top+1):
        x = 17*f*f-8*f
        cutoff = (isqrt(x)-f)//4
        assert (4*cutoff+f)**2 <= x < (4*cutoff+4+f)**2
        hits = set()
        for e in range(1, f):
            if gcd(e, f) != 1:
                continue
            scales(e, f)
            b = f*f-e*e
            cap, rem = divmod(2*b, f)
            assert rem and (cap <= e) == (e > cutoff)
            if reject(("beta", e, f, 0, 2)):
                assert cap <= e and 3*e > f
                hits.add(e)
        assert hits == {e for e in range(cutoff+1, f) if gcd(e, f) == 1}
        assert f-1 in hits
        new += len(hits)
        previous += 1
        if f in (100, 500, 1000, 2000, top):
            print(f"4 <= f <= {f}: consecutive {previous}, band {new}, ratio {new/previous:.2f}")


def compare(limit):
    classic = census.classical(limit)
    targets = defaultdict(set)
    # 3f^2-e^2 > 2f^2. Include every positive scale retained in the census.
    for f in range(2, isqrt(limit//8)+1):
        for e in range(1, f):
            if gcd(e, f) != 1:
                continue
            d = 3*f*f-e*e
            for m in range(2, isqrt(limit//d)+1):
                row = ("beta", e, f, 0, m)
                if reject(row):
                    assert old_rule(row) == "pending"
                    targets[d*m*m].add(row)

    forward = defaultdict(set)
    for n, row in census.generate(limit, norm_rows):
        if n in targets:
            assert reject(row) == (census.beta_apex(row) == "reject")
            forward[n].add(row)
    assert targets.keys() == forward.keys()
    data = {}
    for n, marked in targets.items():
        rows = set(decision.residual_shapes(n, decision.factors(n)))
        assert rows == forward[n]
        assert marked == {r for r in rows if reject(r)}
        actions = {r: old_rule(r) for r in rows}
        data[n] = (n in classic or "yes" in actions.values(),
                   {r for r, status in actions.items() if status == "pending"})

    print(f"Through N = {limit}, forward enumeration and inversion agree on all affected counts.")
    print("Conditional on the manuscript proof and the inputs of the frozen census.")
    prior = set()
    for label, keep in [
            ("Consecutive, M = 2", lambda r: r[-1] == 2 and r[2]-r[1] == 1),
            ("Band, M = 2", lambda r: r[-1] == 2),
            ("Band, all M >= 2", lambda r: True)]:
        stats, removed = Counter(), set()
        for n, rows in targets.items():
            cut = {r for r in rows if keep(r)}
            if not cut:
                continue
            yes, pending = data[n]
            stats['rows'] += len(cut)
            stats['counts'] += 1
            if yes:
                stats['covered'] += 1
            elif pending-cut:
                stats['survive'] += 1
            else:
                removed.add(n)
        assert prior <= removed
        assert stats['counts'] == stats['covered']+stats['survive']+len(removed)
        print(label)
        print(f"  {stats['rows']} rows, {stats['counts']} counts, {stats['covered']} covered, "
              f"{stats['survive']} with another pending row")
        print(f"  {len(removed)} lose their last pending rows, {len(removed-prior)} beyond prior test")
        record = ' '.join(map(str, sorted(removed)))
        print(f"  SHA256 sorted exclusions (single spaces, no newline) {sha256(record.encode()).hexdigest()}")
        if "--list" in sys.argv:
            print(record)
        prior = removed


if __name__ == "__main__":
    if not __debug__:
        sys.exit("assertions must be enabled")
    local_checks()
    scales(1, 2)
    scales(1, 3)
    scales(2, 3)
    denominators(2000)
    compare(1_000_000)
