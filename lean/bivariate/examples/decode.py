"""Encode and decode the T-junction example using one index and seven reals.

Python 3.10+, standard library only. Run beside fingerprint.py. The encoder
uses unrotated integer coordinates. The independent decoder takes only n,
the integer index and the seven parameters. Tests use exact arithmetic.
"""
from collections import Counter, defaultdict, deque
from dataclasses import dataclass
from fractions import Fraction as F
import json
from math import gcd, prod

from fingerprint import det, example, length2


@dataclass(frozen=True)
class Q:
    """a + b sqrt(2) + c sqrt(5) + d sqrt(10), with rational coefficients."""
    a: F = F(0)
    b: F = F(0)
    c: F = F(0)
    d: F = F(0)

    def __add__(self, other):
        if not isinstance(other, Q):
            other = Q(other)
        return Q(self.a + other.a, self.b + other.b, self.c + other.c, self.d + other.d)

    __radd__ = __add__

    def __sub__(self, other):
        return self + (-1) * other

    def __mul__(self, other):
        a, b, c, d = self.a, self.b, self.c, self.d
        if not isinstance(other, Q):
            return Q(a * other, b * other, c * other, d * other)
        e, f, g, h = other.a, other.b, other.c, other.d
        return Q(a*e + 2*b*f + 5*c*g + 10*d*h, a*f + b*e + 5*(c*h + d*g),
                 a*g + c*e + 2*(b*h + d*f), a*h + d*e + b*g + c*f)

    __rmul__ = __mul__

    def __pow__(self, exponent):
        if exponent != 2:
            raise ValueError("Only squaring is used")
        return self * self

    def __str__(self):
        return " + ".join(str(c) + label for c, label in zip(
            (self.a, self.b, self.c, self.d), ("", "*sqrt(2)", "*sqrt(5)", "*sqrt(10)")
        ) if c) or "0"


# The original 8-by-4 triangle and its 16 tiles have doubled areas 32
# and 2. Scale coordinates by 1/sqrt(2). The three squared tile lengths
# in canonical order become (5/2, 1/2, 2), the container's (40, 8, 32).
SCALE = Q(b=F(1, 2))
PARAMETERS = (Q(c=F(1, 5)), Q(1), Q(F(1, 2)), Q(c=F(1, 20)),
              Q(F(1, 4)), Q(F(1, 8)), Q(b=640))


def original_rows():
    def undo(p):
        u, v = p
        assert (u + v) % 2 == 0
        return (u + v) // 2, (v - u) // 2
    return [tuple(map(undo, (a, b, c))) for a, b, c, _ in example()]


def dot(a, b, c):
    return sum((x - u) * (y - u) for u, x, y in zip(a, b, c))


def edges(t, outer=False):
    a, b, c = t
    return ((a, c), (c, b), (b, a)) if outer else ((a, b), (b, c), (c, a))


def junctions(tiles):
    return sorted({p for t in tiles for p in t for other in tiles for a, b in edges(other)
                   if det(a, b, p) == 0 and dot(p, a, b) < 0})


def encode(rows):
    """Pair each marked start with a marked end on the same support line."""
    n = len(rows) - 1
    markers = defaultdict(deque)
    slots = []
    for i, t in enumerate(rows):
        for p, (a, b) in enumerate(edges(t, i == 0)):
            dx, dy = b[0] - a[0], b[1] - a[1]
            g = gcd(dx, dy) * (1 if (dx, dy) > (0, 0) else -1)
            line = (dx // g, dy // g)
            markers[b, line].append((i, p, a))
            slots.append((i, p, a, b, line))
    links = defaultdict(list)
    for i, p, a, b, line in slots:
        j, r, c = markers[a, line].popleft()
        if j:
            ab, bc, ca = (length2(*e) for e in edges(rows[j]))
            flag = (bc, ca, ab) == (5, 4, 1)
            assert flag or (bc, ca, ab) == (5, 1, 4)
            sign = dot(a, b, c) > 0
            links[i].append((j, 12*p + 6*flag + 2*r + sign))
    assert not any(markers.values())

    bits, digits, seen = [], [], {0}

    def walk(i):
        for j, digit in links[i]:
            if j not in seen:
                seen.add(j)
                digits.append(digit)
                bits.append(1)
                walk(j)
                bits.append(0)

    walk(0)
    assert len(seen) == n+1 and len(bits) == 2*n and len(digits) == n
    shape = sum(b << j for j, b in enumerate(bits))
    letters = sum(d * 36**j for j, d in enumerate(digits))
    return (letters << (2*n)) + shape


def seven(n, r):
    """Seven.lean, including all five squares as products without division."""
    x = r[6] * prod(r[:5])
    sq = [(r[6] * prod(r[j] for j in range(6) if j != i))**2 for i in range(5)]
    y = (x**2 + sq[4] - sq[3]) * r[5]**2 * x
    z = 2*n * r[5]**2 * x
    return ((Q(), Q()), (x, Q()), (y, z)), sq[:3], r[:6]


def step(parent, flag, digit, lengths, inv):
    """Letters.tag, Alphabet.step and Hinge.hinge, in zero-based indices."""
    p, rest = divmod(digit, 12)
    f, rest = divmod(rest, 6)
    r, sign = divmod(rest, 2)
    sides = ((2, 0, 1), (1, 0, 2))
    a, b = edges(parent, flag is None)[p]
    parent_side = (4, 3, 5)[p] if flag is None else sides[flag][p]
    u, v, w = (lengths[sides[f][(r+j) % 3]] for j in range(3))
    k = inv[parent_side] * inv[sides[f][r]] * (1 if sign else -1)
    dx, dy = b[0]-a[0], b[1]-a[1]

    def hinge(h, t):
        return a[0] + k*(h*dx - t*dy), a[1] + k*(h*dy + t*dx)

    c, d = hinge(2*u, 0), hinge(u+v-w, -2)
    return ((c, a, d), (d, c, a), (a, d, c))[r], f


def decode(n, index, parameters):
    """Digits.ticketAt, Small.fill/emit and raw recovery, also for bad tickets."""
    if n < 0 or not 0 <= index < 144**n or len(parameters) != 7:
        raise ValueError("Invalid index or parameter count")
    root, lengths, inv = seven(n, parameters)
    parent, flag = root, None
    stack, tiles = [], []
    letters = index >> (2*n)
    for j in range(2*n):
        if (index >> j) & 1 and len(tiles) < n:
            stack.append((parent, flag))
            letters, digit = divmod(letters, 36)
            parent, flag = step(parent, flag, digit, lengths, inv)
            tiles.append(parent)
        elif stack:
            parent, flag = stack.pop()
    # Raw.recover uses the root for all missing entries.
    return [root] + tiles + [root] * (n-len(tiles))


def verify(rows):
    """Check the three geometric conditions directly, without expansion."""
    n = len(rows)-1
    area = det(*rows[0]) == Q(n) and all(det(*t) == Q(1) for t in rows[1:])
    shapes = [Counter(length2(a, b) for a, b in edges(t)) for t in rows[1:]]
    congruent = bool(shapes) and all(s == shapes[0] for s in shapes)
    # Compare marked endpoints by an exact line test independent of the
    # encoder's gcd keys. Every occurrence is consumed once, even at a T.
    starts = [e for i, t in enumerate(rows) for e in edges(t, i == 0)]
    ends = defaultdict(list)
    for a, b in starts:
        ends[b].append(a)
    for a, b in starts:
        for j, c in enumerate(ends[a]):
            if a != b and a != c and det(a, b, c) == Q():
                ends[a].pop(j)
                break
        else:
            break
    return dict(determinants=area, congruent=congruent, marked_endpoints=not any(ends.values()))


def main():
    rows = original_rows()
    n = len(rows)-1
    points = junctions(rows[1:])
    assert n == 16 and points
    index = encode(rows)
    decoded = decode(n, index, PARAMETERS)
    expected = [tuple((SCALE*x, SCALE*y) for x, y in t) for t in rows]
    assert decoded[0] == expected[0] and Counter(decoded[1:]) == Counter(expected[1:])
    result = verify(decoded)
    assert all(result.values())
    # Toggle just the sign in the first letter, keeping the traversal valid.
    wrong_sign = index ^ (1 << (2*n))
    sign_result = verify(decode(n, wrong_sign, PARAMETERS))
    assert sign_result == dict(determinants=True, congruent=True, marked_endpoints=False)
    # Remove one discovery. The fallback root is too large to be a tile.
    missing = index ^ 1
    missing_result = verify(decode(n, missing, PARAMETERS))
    assert not missing_result["determinants"]
    try:
        decode(n, 144**n, PARAMETERS)
    except ValueError:
        pass
    else:
        raise AssertionError("Out-of-range index accepted")
    print(json.dumps(dict(
        n=n, index=str(index), exclusive_limit=str(144**n),
        parameters=list(map(str, PARAMETERS)), original_T_junctions=points,
        all_16_tiles_recovered=True, verification=result,
        flipped_first_sign=dict(index=str(wrong_sign), verification=sign_result),
        missing_first_discovery=dict(index=str(missing), verification=missing_result),
        out_of_range_rejected=True,
    ), indent=2))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    main()
