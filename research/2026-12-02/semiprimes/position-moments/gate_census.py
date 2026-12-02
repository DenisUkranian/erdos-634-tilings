"""Prove a minimum number of occupied gates for a charged ordinary lift."""
from functools import lru_cache
from math import gcd
import numpy as np
from shore_lines import UNITS, gate_form


@lru_cache(None)
def labels(c, size, rotations):
    if size == 1:
        return [(0,)]
    # Complete by augmentation. Dropping one label gives a smaller covered orbit.
    result = set()
    for parent in labels(c,size-1,rotations):
        for t in range(c):
            if t in parent:
                continue
            full = (*parent,t)
            result.add(min(tuple(sorted((u-o)*r % c for u in full))
                           for r in rotations for o in full))
    return sorted(result)


@lru_cache(None)
def slots(a,b,c,h,t,projected):
    r = gate_form(a,b,c,h)
    slots = []
    for j,(dx,dy) in enumerate(UNITS):
        ex,ey = UNITS[(j+h)%6]
        for y in (range(1) if projected else range(c)):
            x = (t-r*y+a*(dx+r*dy))%c
            u = ((x-a*dx)%c,(y-a*dy)%c)
            v = ((x+b*ex)%c,(y+b*ey)%c)
            def point(x,y):
                return (x+r*y)%c if projected else x+c*y
            width = c if projected else c*c
            p=point(x,y)
            left,right=point(*u),point(*v)
            i=j%3*width
            k=(j+h)%3*width
            plus=[i+p,k+right]
            minus=[i+left,k+p]
            if not projected:
                # At an acute residue its hand and location determine its gate.
                gate_offset=(3+(h==1))*width
                plus.append(gate_offset+left)
                minus.append(gate_offset+right)
            if h==-1:
                plus,minus=minus,plus
            slots.append([*plus,*minus,h*(-1)**j,h,t])
    return np.array(slots)


def certify(a,b,c,gates):
    projected=all(h==1 for h,t in gates)
    k=2 if projected else 3
    width=3*c if projected else 5*c*c
    rows=np.concatenate([slots(a,b,c,h,t,projected) for h,t in gates])
    while len(rows):
        present=np.zeros((2,width),dtype=bool)
        present[0,rows[:,:k]]=True
        present[1,rows[:,k:2*k]]=True
        keep=(present[0]&present[1])[rows[:,:2*k]].all(axis=1)
        if keep.all():
            break
        rows=rows[keep]
    if len(set(map(tuple,rows[:,-2:])))<len(gates):
        return 0  # One of the allegedly occupied gates is empty.
    pivots={}
    for row in rows.tolist():
        col={}
        for key,sign in zip(row[:2*k],[1]*k+[-1]*k):
            col[key]=col.get(key,0)+sign
        col={i:v for i,v in col.items() if v}
        charge=row[-3]
        while col:
            i=min(col)
            if i not in pivots:
                pivots[i]=col,charge
                break
            other,z=pivots[i]
            g=gcd(other[i],col[i])
            A,B=other[i]//g,col[i]//g
            col={s:A*col.get(s,0)-B*other.get(s,0) for s in col.keys()|other.keys()}
            col={s:v for s,v in col.items() if v}
            charge=A*charge-B*z
        else:
            assert charge==0, (a,b,c,gates)
    return 1  # Signed charge vanishes on the entire rational kernel.


def census(a,b,c,limit):
    r=gate_form(a,b,c,1)
    rotations=tuple(pow(r,i,c) for i in range(6))
    for size in range(1,limit+1):
        checked=surviving=0
        for m in range(size//2+1):
            for A in labels(c,size-m,rotations):
                for B in labels(c,m,(1,)) if m else [()]:
                    gates=[(1,t) for t in A]+[(-1,t) for t in B]
                    surviving+=certify(a,b,c,gates)
                    checked+=1
        print(c,size,checked,surviving,flush=True)


if __name__=='__main__':
    for a,b,c in ((33,7,37),(35,13,43)):
        census(a,b,c,6)
