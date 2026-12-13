"""Arithmetic tests for SPECTRUM.md. No numerical tests enter the proofs."""
from itertools import combinations
from math import fsum, gamma, isqrt, log1p, exp, pi, prod


UNITS = (1, 5, 7, 11, 13, 17, 19, 23)
H = {
    "A": {1, 5, 13, 17},
    "W": {1, 7, 17, 23},
    "B": {1, 11, 13, 23},
    "AW": {1, 17}, "AB": {1, 13}, "WB": {1, 23}, "AWB": {1}
}
WEIGHTS = {
    "A": (1.5, 0.5), "W": (1.5, 0.5), "B": (1., 1/3),
    "AW": (1.5, 0.5), "AB": (0.5, 0.5),
    "WB": (0.75, 0.25), "AWB": (0.5, 0.5)
}


def primes_through(n):
    sieve = bytearray(b"\1") * (n + 1)
    for p in range(2, isqrt(n)+1):
        if sieve[p]:
            sieve[p*p::p] = bytes((n-p*p)//p+1)
    return [p for p in range(2, n+1) if sieve[p]]


def residues(p):
    squares = {k*k % p for k in range(p)}
    return {l for l, a in zip("AWB", (-1, 2, 3)) if a % p in squares}


def check_arithmetic(limit=30000):
    # Independently recover signs and intersect the prime conditions.
    for p in primes_through(1000)[2:]:
        for name, group in H.items():
            assert (set(name) <= residues(p)) == (p % 24 in group)
    for name, group in H.items():
        assert group == set.intersection(*(H[c] for c in name))
        weights = [0., 0.]
        for r in (1, 2, 3, 6):
            if r % 3 == 0 and name != "B":
                continue
            for a in group:
                if "B" in name and ((r % 2 == 0) + (r % 3 == 0) + (a % 3 == 2)) % 2 == 0:
                    continue
                weights[0] += 1 / (r * len(group))
                if r % 2 == 0:
                    weights[1] += 1 / (r * len(group))
        assert all(abs(a-b) < 1e-10 for a, b in zip(weights, WEIGHTS[name]))

    # A squarefree negative norm can be folded by the unit and conjugation
    # into 0 <= x <= y. Enumerate that sector independently.
    found = {}
    for tag, D in (("W", 2), ("B", 3)):
        found[tag] = {D*y*y - x*x for y in range(1, isqrt(limit)+1)
                      for x in range(y+1) if D*y*y - x*x <= limit}
    found["A"] = {x*x + y*y for x in range(isqrt(limit)+1)
                  for y in range(isqrt(limit-x*x)+1)}
    factors = [[] for _ in range(limit+1)]
    for p in primes_through(limit):
        for n in range(p, limit+1, p):
            factors[n].append(p)
    checked = 0
    for d, ps in enumerate(factors):
        if prod(ps) != d:
            continue
        checked += 1
        for name in "AWB":
            allowed = all(p % 24 in H[name] or p == 2 or (p == 3 and name == "B") for p in ps)
            if name == "B":
                allowed &= sum(p % 3 != 1 for p in ps) % 2 == 1
            assert allowed == (d in found[name]), (name, d)
    print(f"Checked all {checked} squarefree kernels through {limit} and all seven weight pairs.")


def compute_constants(cutoff=1_200_000):
    # Truncated L-series and absolutely convergent products for illustration.
    # Sign kernels are precisely the seven index-two subgroups modulo 24.
    assert cutoff % 24 == 0
    values = {}
    for others in combinations(UNITS[1:], 3):
        ker = {1, *others}
        if all(a*b % 24 in ker for a in ker for b in ker):
            values[frozenset(ker)] = fsum((1 if a in ker else -1)/(n+a)
                                             for n in range(0, cutoff, 24) for a in UNITS)
    assert len(values) == 7
    primes = primes_through(cutoff)[2:]
    constants = {}
    for name, group in H.items():
        alpha = len(group)/8
        ls = [v for ker, v in values.items() if group <= ker]
        assert len(ls) + 1 == 1/alpha
        correction = exp(fsum((1 + (p % 24 in group))*log1p(-1/(p*p))/2 for p in primes))
        k = (prod(ls)/3)**alpha * correction/gamma(alpha)
        constants[name] = tuple(k*w for w in WEIGHTS[name])
    Z = pi*pi/6
    assert abs(Z*constants["A"][0] - 0.76422365) < 0.00001
    for i, h, g in ((0, Z, Z-1.25), (1, 3*Z/4, 3*Z/4-1)):
        c = {name: v[i] for name, v in constants.items()}
        a = h*c["A"] + g*(c["W"] + c["B"])
        b = g*(c["AW"] + c["WB"] + c["AB"])
        print(("Full arithmetic set", "2 mod 4, actual counts")[i],
              f"approximate coefficients {a:.5f}, {-b:.5f}, {g*c['AWB']:.5f}")
    print("Additional beta candidates, approximate coefficients",
          f"{constants['B'][0]/4:.5f}, {-constants['AB'][0]/4:.5f}")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    check_arithmetic()
    compute_constants()
