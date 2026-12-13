"""Compare the prime-specific filter with the full census and count beyond it."""
from math import atanh, isqrt, log, sqrt

from quartic_check import census, decision, norm_rows


def constants():
    a = sqrt((11-sqrt(57))/8)

    def density(l, h):
        return (atanh(h/sqrt(3))-atanh(l/sqrt(3)))/(2*log(2+sqrt(3)))

    assert abs(density(0, 1) - 0.25) < 1e-15
    print("Ratio cutoff, remaining density, additional exclusions, upper bound")
    print(a, density(1/3, a), density(a, 2/3), 0.5+density(1/3, a))


def sieve(limit):
    primes = bytearray(b"\1")*(limit+1)
    primes[0:2] = bytes(2)
    for p in range(2, isqrt(limit)+1):
        if primes[p]:
            primes[p*p::p] = bytes((limit-p*p)//p+1)
    return primes


def check(table, old, limits=(250000, 10**6, 10**7, 10**8)):
    """1 YES, 2 NO, 3 residual, 4 removed at quartic stage."""
    limit = max(limits)
    flags = sieve(limit)
    for f in range(2, isqrt(limit//2)+1):
        for e in range(1, f):
            p = 3*f*f-e*e
            if p > limit or not flags[p]:
                continue
            assert p % 12 == 11 and flags[p] == 1
            if p == 11:
                flags[p] = 5
            elif f < 3*e < 2*f:
                new = 4*e**4-11*(e*f)**2+4*f**4
                flags[p] = 3 if new > f*(2*f*f-e*e) else 4
            else:
                flags[p] = 2
    print("p limit       primes       YES        NO    residual   removed")
    yes = no = residual = removed = 0
    for p in range(2, limit+1):
        v = flags[p]
        if v:
            assert (v != 1) == (p % 12 == 11)
            if p in (2, 3, 7, 11) or p % 4 == 1:
                status = "YES"
                yes += 1
            elif v == 3:
                status = "residual"
                residual += 1
            else:
                status = "NO"
                no += 1
                removed += (v == 4)
            if 4*p < len(table):
                assert census.status(table[4*p]) == status
                assert census.status(old[4*p]) == ("residual" if v == 4 else status)
        if p in limits:
            print(f"{p:9d}{yes+no+residual:11d}{yes:11d}{no:10d}{residual:11d}{removed:10d}")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    constants()
    views, _, _ = census.census(10**6, norm_rows, decision)
    views = views[:len(census.QUARTIC_STAGES)]
    assert census.QUARTIC_STAGES[-1][1] is census.beta_quartic
    check(views[-1], views[-2])
