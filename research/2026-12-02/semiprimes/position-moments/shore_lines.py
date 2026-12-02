"""Integer certificates for gate capacity and rational board-chord bounds."""
from fractions import Fraction
from itertools import product

UNITS = ((1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1))
# Indicator potentials, one set per unoriented short axis.
POTENTIALS = {
    (7, 1): ((3,4), (2,5), (1,6)),
    (7,-1): ((2,5), (3,4), (1,6)),
    (37, 1): ((3,7,14,30), (4,29,30,33), (3,4,31,34)),
    (37,-1): ((3,4,8,33), (7,14,23,30,33), (3,31,34)),
    (43, 1): ((13,17,30,38), (8,13,27,35), (5,8,10,38)),
    (43,-1): ((8,16,35,38), (13,26,30,35), (5,10,30,38)),
}


def gate_form(a, b, c, hand):
    return (-(a if hand == 1 else b) * pow(b if hand == 1 else a, -1, c)) % c


def verify_gate(a, b, c, hand):
    r = gate_form(a,b,c,hand)
    residues = [(x + r*y) % c for x,y in UNITS]
    W = POTENTIALS[c,hand]
    unit = 2 if c == 7 else 1
    reward = 3 if c == 7 else 2
    for j,h,p in product(range(6), (-1,1), range(c)):
        k = (j+h) % 6
        u = (p-a*residues[j]) % c
        v = (p+b*residues[k]) % c
        score = h*((p in W[j%3]) - (u in W[j%3]) +
                   (v in W[k%3]) - (p in W[k%3]))
        selected = h == hand and u == 0
        if h == hand:
            assert u == v
        assert score + reward*selected <= unit


def det(p,q):
    return p[0]*q[1]-p[1]*q[0]


def chord(a,b,c,j):
    # Height-one standard chart rotated by the inverse of (a+b*rho)/c.
    X,Y = b*(2*a+b), a*(a+2*b)
    vertices = [(0,0),(Fraction(X*(a+b),c),Fraction(-X*b,c)),
                (Fraction(Y*b,c),Fraction(Y*a,c))]
    direction = UNITS[j]
    levels = [det(direction,p) for p in vertices]
    return Fraction(X*Y,1)/(max(levels)-min(levels))


def costs(a,b,c):
    def interpolate(residue, length):
        low = -2 - ((-2-residue) % c)
        high = low+c
        # There are c support classes; their mean paired difference is -2.
        num_high = -2-low
        assert (c-num_high)*low + num_high*high == -2*c
        assert length(low)%c == length(high)%c == 0
        return ((c-num_high)*abs(length(low))+num_high*abs(length(high)))//c
    A = interpolate(b*pow(a,-1,c)%c, lambda t:a*t-b)
    B = interpolate(a*pow(b,-1,c)%c, lambda t:a-b*t)
    return A,B


if __name__ == '__main__':
    for a,b,c in ((5,3,7),(33,7,37),(35,13,43)):
        for hand in (-1,1):
            verify_gate(a,b,c,hand)
        print(c,'gate inequalities verified',24*c)
        if c==7:
            continue
        A,B = costs(a,b,c)
        base = {37:2775,43:3741}[c]
        print(c,'incoming by axis',A,B,'board floor',base+2*(A+B)-2)
        exceptional = b*pow(a,-1,c)%c
        needed = min(a*c, a*exceptional-b)
        for j in (1,3,5):
            width = chord(a,b,c,j)
            print(c,'j',j,'chord',width,'needed',needed,'excluded by chord',width<needed)
