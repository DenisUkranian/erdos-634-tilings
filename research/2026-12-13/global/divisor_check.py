"""Check the single-divisor interval against the census through the refined scale-five exclusion.

Counts are of distinct integers. Passing the interval gives no geometric verdict.
Run with Python 3.10+ and assertions enabled.
"""
from collections import defaultdict
from math import gcd, isqrt

from criterion import census, decision
from check_rows import norm_rows


def pair_scale(D, R):
    """Recover the unique scale of a passing factor pair D < R, else zero."""
    if not 0 < D < R or (D + R) % 2:
        return 0
    t = gcd((R-D)//2, (R+D)//2)
    if t < 5 or (t+2)*D > (t-2)*R or R > (5 if t == 5 else 2*t-1)*D:
        return 0
    return t


def scales(n):
    """All passing scales of n > 0, using one pass over the divisors."""
    if n <= 0:
        raise ValueError("positive count required")
    return {t for D in decision.divisors(decision.factors(n))
            if D*D < n and (t := pair_scale(D, n//D))}


def direct(limit):
    # Sieve the same factor pairs, skipping opposite parities.
    hits = defaultdict(set)
    for D in range(1, isqrt(limit)+1):
        for R in range(D+2, limit//D+1, 2):
            t = pair_scale(D, R)
            if t:
                hits[D*R].add((t, D))
    return hits


def forward(limit):
    # Independent primitive-pair enumeration, before any acceptances.
    hits = defaultdict(set)
    both_five = set()
    exceptions = set()
    for n, row in census.generate(limit, norm_rows):
        name, e, f, _, t = row
        if name not in ("theta", "double"):
            continue
        if any(test(row) == "reject" for test in
               (census.boundary, census.double_three, census.double_four, census.double_five,
                census.double_five_cut)):
            continue
        if t < 5:
            exceptions.add((n, t, e, f))
            continue
        key = (t, t*(f-e))
        if t == 5 and key in hits[n]:
            both_five.add(n)
        hits[n].add(key)
    assert exceptions == {(48, 4, 1, 2)}
    return hits, both_five


def main():
    if not __debug__:
        raise RuntimeError("assertions required")
    limit = 1_000_000
    hits = direct(limit)
    rows, both = forward(limit)
    assert hits == rows
    assert pair_scale(5, 25) == 5 and pair_scale(10, 60) == 0 and pair_scale(15, 95) == 0
    assert pair_scale(15, 35) == 5 and pair_scale(15, 25) == 0
    assert pair_scale(6, 66) == 6 and pair_scale(6, 78) == 0
    assert pair_scale(10, 70) == 10  # Reducing before halving would miss the parity change.
    assert not pair_scale(5, 30) and not pair_scale(12, 12)
    for n in range(1, 4097):
        assert scales(n) == {t for t, _ in hits.get(n, ())}
    print(f"Through {limit}, all {sum(map(len, hits.values()))} passing factor pairs agree.")
    print("The only extra primitive pair below scale five gives 48 at scale four.")

    views, _, _ = census.census(limit, norm_rows, decision)
    table = views[-1]
    residual = {n for n, mask in enumerate(table) if census.status(mask) == "residual"}
    iso = census.BIT["theta"] | census.BIT["double"]
    common = residual.intersection(hits)
    assert common == {n for n in residual if table[n] & iso}
    assert all(table[n] & census.YES for n in hits.keys() - residual)
    print(f"Divisor set {len(hits)}, residual {len(residual)}, intersection {len(common)}")
    print(f"Divisor set only {len(hits)-len(common)}, residual only {len(residual)-len(common)}")
    kept = {n: {t for t, _ in hits[n]} for n in common}
    print("Residual integers by scale. A count can occur at more than one scale.")
    print("   T    at T    only T    some t>T    all t>T")
    for T in (5, 6, 7, 8, 10, 15, 20, 30, 50):
        print(f"{T:4d}{sum(T in s for s in kept.values()):8d}"
              f"{sum(s == {T} for s in kept.values()):10d}"
              f"{sum(max(s) > T for s in kept.values()):12d}"
              f"{sum(min(s) > T for s in kept.values()):11d}")
    selected = {n for n in both & common if n % 2 and table[n] == iso and
                all(k == 1 for k in decision.factors(n//25).values())}
    assert all(kept[n] == {5} for n in selected)
    print(f"At five, both rows at one pair, no other surviving family, odd squarefree N/25: {len(selected)}")


if __name__ == "__main__":
    main()
