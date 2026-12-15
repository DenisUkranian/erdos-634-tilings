"""Exact evaluation of the single polynomial on a 16-tile T-junction example.

The first row is the target. Fractions are used only for the reciprocal
square roots of the doubled triangle areas. All edge factors are integers.
Python 3.10+, standard library only. No polynomial expansion is required.
"""
from fractions import Fraction
from itertools import permutations
from math import prod


def det(a, b, c):
    return (b[0]-a[0])*(c[1]-a[1]) - (b[1]-a[1])*(c[0]-a[0])


def length2(p, q):
    return sum((x-y)**2 for x, y in zip(p, q))


def residual(rows):
    orientation, shape, endpoint = 0, 0, 0
    edges, lengths = [], []
    for i, (a, b, c, v) in enumerate(rows):
        orientation += (det(a, b, c)*v**2-1)**2
        if i == 0:
            b, c = c, b
        else:
            lengths.append((length2(b,c),length2(c,a),length2(a,b)))
        edges.extend([(a,b),(b,c),(c,a)])
    for u in lengths:
        for v in lengths:
            shape += prod(sum((x-y)**2 for x,y in zip(w,v)) for w in permutations(u))**2
    m = len(edges)
    for t in range(3*m+1):
        factors = []
        for a,b in edges:
            u,v = b[0]-a[0], b[1]-a[1]
            L = u*u+v*v
            corr = u*u*t*t+u*v*t*t*t
            factors.append((L, L*(a[0]+t*a[1])+corr, L*(b[0]+t*b[1])+corr))
        for z in range(m+1):
            left = prod(L*z-s for L,s,_ in factors)
            right = prod(L*z-e for L,_,e in factors)
            endpoint += (left-right)**2
    return orientation,shape,endpoint


def example():
    # Start with horizontal 2-by-1 cells. Retile the square [0,2]^2
    # using vertical 1-by-2 cells. Along the square boundary a vertex
    # of one tile lies strictly inside an edge of another.
    # Rotate and dilate by sqrt(2) to make doubled areas squares.
    def turn(p):
        x,y = p
        return x-y,x+y
    def make(a,b,c,v=Fraction(1,2)):
        return turn(a),turn(b),turn(c),v
    yield make((0,0),(8,0),(0,4),Fraction(1,8))
    for j in range(4):
        for i in range(4-j):
            if i == 0 and j < 2:
                continue
            x,y = 2*i,j
            yield make((x,y),(x+2,y),(x,y+1))
            if i+j < 3:
                yield make((x+2,y+1),(x,y+1),(x+2,y))
    for i in range(2):
        yield make((i,0),(i+1,0),(i,2))
        yield make((i+1,2),(i,2),(i+1,0))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    rows = list(example())
    assert len(rows)==17
    assert residual(rows)==(0,0,0)
    print("16 tiles with T-junctions, all three residuals zero")
    a,b,c,v = rows[1]
    rows[1] = (*[(u+1,w) for u,w in [a,b,c]],v)
    orient,shape,balance = residual(rows)
    assert orient==shape==0 and balance>0
    print("Shift one tile, orientation and congruence still exact, endpoint residual positive")
