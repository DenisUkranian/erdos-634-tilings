"""Arithmetic controls for ALPHA_COUNTS.md. Counts records, including overlaps."""
from math import gcd, isqrt

from theta_frame import ceildiv, first_parameters


def count(limit):
    total = notch_misses = first = higher = 0
    e = 1
    while 2*e**3 <= limit:
        d = 1
        while True:
            f = e+d
            b = f*f-e*e
            top = isqrt(limit//(b*(b+f*f)))
            if not top:
                break
            if gcd(e, d) == 1:
                n, M, k, _ = first_parameters(e, f)
                U = f*ceildiv(e*n, b)+max(ceildiv(f*n, e), n+ceildiv(e*n, f))
                B = M+k
                last = (min(B, U)-1)//f
                # Independent closed formula for the number of missed g >= 2,
                # before imposing a size cap.
                if d >= 2:
                    expected = (e-1)//(2*d*d)
                else:
                    expected = ceildiv(e, 2) if e >= 2 else 0
                if max(0, last-1) != expected:
                    raise ArithmeticError((e, f, U, B, last, expected))
                if d >= e >= 3 and B > f:
                    raise ArithmeticError(("wide gap", e, f, B))
                total += top
                notch_misses += min(top, (U-1)//f)
                first += int(last >= 1)
                higher += min(top-1, expected)
            d += 1
        e += 1
    return total, notch_misses, first, higher


if __name__ == "__main__":
    for power, reference in [
        (4, (99, 47, 31, 13)),
        (6, (1866, 562, 253, 186)),
        (8, (27565, 5894, 1932, 2006)),
        (10, (366122, 58545, 15262, 19154)),
        (12, (4572732, 565121, 122751, 168756)),
    ]:
        observed = count(10**power)
        if observed != reference:
            raise ArithmeticError((power, reference, observed))
        print(f"Alpha 10^{power}", *observed)
