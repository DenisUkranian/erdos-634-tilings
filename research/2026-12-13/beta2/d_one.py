"""Local arithmetic checks for D_ONE.md. Geometric forcing is proved separately."""
from itertools import product

# Coefficients in the irrational angle basis alpha, beta.
A, B, G, PI = (1, 0), (0, 1), (2, 1), (3, 2)


def rem(whole, *pieces):
    return tuple(whole[i] - sum(x[i] for x in pieces) for i in (0, 1))


def fans(gap):
    p, q = gap
    return {(p-2*g, q-g, g) for g in range(min(p//2, q)+1)}


def angles():
    assert fans(PI) == {(1, 1, 1), (3, 2, 0)}
    assert fans(rem(PI, B, B)) == {(3, 0, 0)}
    assert fans(rem(PI, B, G)) == {(1, 0, 0)}
    for left, right in product((G, B), repeat=2):
        turn = rem((6, 4), B, B, left, right)
        assert fans(turn) == {(2+2*(left == B)+2*(right == B), 0, 0)}
    # The two alternatives at Q with alpha on QW both forbid a gamma.
    assert fans(rem(PI, A, A)) == {(1, 2, 0)}
    assert fans(rem(PI, G, A)) == {(0, 1, 0)}
    # Beta on QW at Q and gamma on DQ leave a single alpha.
    assert fans(rem(PI, G, B)) == {(1, 0, 0)}
    assert not fans(rem(PI, G, G))


def polynomial():
    # (f-1)*b > c + b/t, with t=(c+b)/c. Clear c+b.
    # Here e=f-1 and b=2f-1. Expand at f=4 to check all coefficients.
    def outside(f):
        b, c = 2*f-1, f*f
        return ((f-1)*b-c)*(c+b)-b*c
    # Both sides have degree at most four. Five exact evaluations suffice.
    for z in range(5):
        assert outside(z+4) == z**4+13*z**3+55*z*z+77*z+3, outside(z+4)


def coordinates(f):
    # Norm form in the two inner rays R,S, multiplied by c.
    e = f-1
    a, b, c = e*f, 2*f-1, f*f
    assert 3*c < 2*f*b < 4*c

    def norm(x, y):
        return c*(x*x+y*y)+(c+b)*x*y

    assert norm(-b, c) == c*a*a
    assert norm(c, -b) == c*a*a
    # Q_i W_i W_(i+1) and the complementary half of the parallelogram.
    assert norm(0, c) == c**3 and norm(-b, 0) == c*b*b
    assert (c+b)*(c-(f-1)*b)+c*b < 0


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("assertions must be enabled")
    angles()
    polynomial()
    for f in range(4, 10001):
        coordinates(f)
    print("Local angle counts, the strip polynomial, and sample coordinates passed.")
