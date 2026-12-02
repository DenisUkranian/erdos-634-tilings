"""Use the previously certified branch prices for the sole possible monochromatic lift."""
from pathlib import Path
import sys
import numpy as np
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'monochromatic-lifts'))
from replay import displacements,branch_floors


def audit(a,b,c,max_n,budget,required):
    cutoff=24
    floors,_=branch_floors(a,b,c,cutoff)
    rows=[]
    for n in range(2 if c==37 else 3,max_n+1):
        mass=c*n
        cap=43*mass//222 if c==37 else 8*n
        allowed=[q for q in range(1,cap+1) if q>=3*c or displacements(a,b,c,q)]
        # Allow at most two directions to the exterior. Relax by allowing two
        # free gates of size zero. Still at least required-2 others are paid.
        free={p+q for p in [0,*allowed] for q in [0,*allowed]}
        dist=np.full(mass+1,10000,dtype=int)
        for v in free:
            if v<=mass:
                dist[v]=0
        costs={q:min(cutoff+1,floors.get(q,cutoff+1)) for q in allowed}
        for _ in range(required-2):
            after=np.full_like(dist,10000)
            for q in allowed:
                after[q:]=np.minimum(after[q:],dist[:-q]+costs[q])
            dist=after
        for v in range(mass+1):
            for q in allowed:
                if v+q<=mass:
                    dist[v+q]=min(dist[v+q],dist[v]+costs[q])
        rows.append((n,int(dist[mass])+n))
    print(c,'population and necessary ordinary budget',rows)
    print(c,'excluded monochrome populations in blocks',[n for n,z in rows if z>budget])


if __name__=='__main__':
    audit(33,7,37,20,91,12)
    audit(35,13,43,30,116,12)
