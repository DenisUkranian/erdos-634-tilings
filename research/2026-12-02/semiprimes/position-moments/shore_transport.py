"""Exact per-tile inequalities and numerical consequences for odd centers."""
import json
from fractions import Fraction
from itertools import product
from pathlib import Path
from joint_price import bank_price
from shore_lines import gate_form,UNITS


def table(c):
    obj=json.loads(Path(__file__).with_name("shore_moment_weights.json").read_text())[str(c)]
    def dense(row):
        return [row.get(str(i),0) for i in range(c)]
    return (obj['D'],obj['L'],[dense(w) for w in obj['W']],
            dense(obj['F']),dense(obj['X']),dense(obj['Y']))


def verify(a,b,c):
    D,L,W,F,X,Y=table(c)
    assert all(row[0]==0 for row in (F,X,Y))
    assert max(map(abs,F))<=D and max(abs(w) for row in W for w in row)<=2*D
    dual=max(max(abs(x),abs(y),abs(x-y)) for x,y in zip(X,Y))
    assert c*dual<=2*(c-a+b)*D
    r=gate_form(a,b,c,1)
    U=[(x+r*y)%c for x,y in UNITS]
    peak=-10**10
    for j,h,p in product(range(6),(-1,1),range(c)):
        k=(j+h)%6
        u=(p-a*U[j])%c
        v=(p+b*U[k])%c
        cost=c*h*(W[j%3][p]-W[j%3][u]+W[k%3][v]-W[k%3][p])
        if h==1:
            x,y=UNITS[j]
            cost+=c*(F[u]*(-1)**j+L*(u==0))-X[u]*(a*x-b*y)-Y[u]*(b*x+(a+b)*y)
        peak=max(peak,cost)
    assert peak<=c*D
    print(c,'price',Fraction(L,D),'max tile numerator / denominator',peak,c*D)


def line_price(a,b,c,k):
    def cost(A,B):
        low=k-((k-B*pow(A,-1,c))%c)
        high=low+c
        upper=k-low
        assert B%c==(A*low)%c==(A*high)%c
        return ((c-upper)*abs(A*low-B)+upper*abs(A*high-B))//c
    return cost(a,b),cost(b,a)


if __name__=='__main__':
    for a,b,c in ((5,3,7),(33,7,37),(35,13,43)):
        verify(a,b,c)
        if c==7:
            continue
        D,L,*_=table(c)
        for k,paired in [(-2,{0:-2}),(0,{})]:
            local=bank_price(a,b,c,{0:1},paired)
            x,y=line_price(a,b,c,k)
            loss=8+(Fraction(4*c,3) if k==0 else 0)
            floor=local+Fraction(L*(x+y),D)-loss
            print(c,'paired blocks',k,'local and incoming',local,x,y,'board at least',-(-floor//1))
