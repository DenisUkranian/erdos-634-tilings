"""Integer replay of the two-hand gate quota, using all twelve templates."""
import json
from itertools import product
from pathlib import Path
from shore_lines import UNITS, gate_form

WEIGHTS = json.loads(Path(__file__).with_name("opposite_weights.json").read_text())
PRICES = {7:(1200,1000),37:(1681,1001),43:(1709,1001)}


def weight(c,j,p):
    # Rotate axis j to axis zero. A half-turn preserves a row's potential.
    x,y=p
    for _ in range((-j)%3):
        x,y=-y,x+y
    key=min((x%c)+c*(y%c),(-x%c)+c*(-y%c))
    return WEIGHTS[str(c)].get(str(key),0)


def verify(a,b,c):
    L,K=PRICES[c]
    max_score=[-10**9,-10**9]
    for x,y,j,h in product(range(c),range(c),range(6),(-1,1)):
        dx,dy=UNITS[j]
        ex,ey=UNITS[(j+h)%6]
        u=x-a*dx,y-a*dy
        v=x+b*ex,y+b*ey
        p=x,y
        hit=(u[0]+gate_form(a,b,c,h)*u[1])%c==0
        s=h*(weight(c,j,p)-weight(c,j,u)+weight(c,j+h,v)-weight(c,j+h,p))
        max_score[hit]=max(max_score[hit],s)
        assert s+L*hit<=K
    print(c,"maxima off/on union",*max_score,"price",L,K)


if __name__=="__main__":
    for a,b,c in ((5,3,7),(33,7,37),(35,13,43)):
        verify(a,b,c)
