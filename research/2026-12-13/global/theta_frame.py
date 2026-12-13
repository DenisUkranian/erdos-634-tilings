"""Optimal scale within Bonfioli's theta band recipe. See THETA_FRAME.md.

All public arithmetic here assumes coprime 1 <= e < f. The threshold concerns
the displayed recipe only. A miss does not imply nonexistence.
"""
from math import gcd


def ceildiv(a, b):
    return (a+b-1)//b


def first_parameters(e, f):
    """Return (n, M, k, j) for the least scale M+k in the band theorem."""
    d = f-e
    n = ceildiv(e, d)
    M = max(ceildiv(f*n, e), e+n)
    M += int(M % f == 0)
    h = n//2
    j = ceildiv((h+1)*e, d)-h if n % 2 else ceildiv(h*e, d)
    k = ceildiv(j*f, e)
    return n, M, k, j


def certificate(e, f, t):
    """Return the nine arguments for thetaTiled_band, or None below the cutoff."""
    if not 1 <= e < f or gcd(e, f) != 1:
        raise ValueError("expected coprime 1 <= e < f")
    n, M, k0, j = first_parameters(e, f)
    k = t-M
    if k < k0:
        return None
    s = t-e
    q, m = divmod(j*f, e)
    x = f*q-e*(j+n)
    r = e*k-f*j
    b = f*f-e*e
    if not (min(x, r, m) >= 0 and 1 <= n and e <= (f-e)*n and f*n <= e*M
            and 0 < k < s < M+k and e+(f-e)*k <= (f-e)*s
            and e*n+s*f <= (M+k)*f and (M+k-s) % e == 0
            and e*k*b == e*e*n*f+x*e*f+r*b+m*f*f and (e*M) % f):
        raise ArithmeticError((e, f, t))
    return e, f, n, M, k, s, x, r, m


def construction(row):
    name, e, f, _, t = row
    if name in ("theta", "alpha"):
        if certificate(e, f, t if name == "theta" else t*f) is not None:
            return "yes"


def brute(e, f, limit):
    """Literal search for a smaller scale. Solve only for the final x."""
    b = f*f-e*e
    for t in range(1, limit+1):
        for M in range(1, t):
            k = t-M
            if not e*M % f:
                continue
            for n in range(1, M):
                if e > (f-e)*n or f*n > e*M:
                    continue
                for s in range(k+1, t):
                    if e+(f-e)*k > (f-e)*s or e*n+s*f > t*f or (t-s) % e:
                        continue
                    y = e*k*b-e*e*n*f
                    for r in range(y//b+1):
                        rem = y-r*b
                        for m in range(rem//(f*f)+1):
                            if (rem-m*f*f) % (e*f) == 0:
                                return t
    return None


def check():
    if not __debug__:
        raise RuntimeError("assertions required")
    tested = literal = 0
    for f in range(2, 701):
        for e in range(1, f):
            if gcd(e, f) != 1:
                continue
            n, M, k, j = first_parameters(e, f)
            t = M+k
            assert j >= 1 and f*((j-1)*f//e) < e*(j-1+n)
            assert f*(j*f//e) >= e*(j+n)
            assert not certificate(e, f, t-1)
            assert certificate(e, f, t) and certificate(e, f, t+5)
            tested += 1
            if f <= 18:
                limit = min(30, t)
                assert brute(e, f, limit) == (t if t <= limit else None)
                literal += 1
    assert certificate(3, 8, 7) == (3, 8, 1, 4, 3, 4, 10, 1, 2)
    print(f"Theta band: {tested} pairs checked, {literal} by direct search through min(30, cutoff).")


if __name__ == "__main__":
    check()
