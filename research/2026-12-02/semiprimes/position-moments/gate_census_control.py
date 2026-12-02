"""Compare all local endpoint rows and the quota with actual 143 coordinates."""
from collections import Counter,defaultdict
from itertools import product
from hand_control import cell,geom,reconstruct,step
from shore_lines import gate_form
from opposite_quota import PRICES,weight


def check(which):
    g=geom.Geometry(5,3,7)
    tiles,_=geom.read_tiles(g,which)
    polys,*_=geom.check_full_tiling(g,tiles)
    lifts,spine=reconstruct(g,tiles,polys)
    B=spine[:-1]
    rows=Counter()
    ends=Counter()
    gates=defaultdict(set)
    group=[]
    origin=next(t[0] for i,t in enumerate(tiles) if lifts[i]==B)
    def chart(p):
        q=g.mult(g.unit(-1,0),g.sub(p,origin))
        assert q[2]==0
        return q[:2]
    for i,t in enumerate(tiles):
        if lifts[i]!=B:
            continue
        j,h=t[2:]
        vs=g.vertices(t)
        actual=step(B,cell(g,1+h,vs[-1]))
        p0,p1,p2=map(chart,vs)
        u,p,v=(p0,p1,p2) if h==1 else (p2,p1,p0)
        t0=(u[0]+gate_form(5,3,7,h)*u[1])%7
        gates[h,t0].add(actual)
        def res(p):
            return tuple(v%7 for v in p)
        for axis,x,y in [(j,p0,p1),(j+h,p1,p2)] if h==1 else [(j+h,p0,p1),(j,p1,p2)]:
            rows[axis%3,res(y)]+=1
            rows[axis%3,res(x)]-=1
        ends[actual,res(p0)]+=1
        ends[actual,res(p2)]-=1
        group.append((j,h,t0,p,u,v))
    assert all(len(v)==1 for v in gates.values()) and len(set.union(*gates.values()))==len(gates)
    assert not any(rows.values()) and not any(ends.values())
    total=0
    for x,y in product(range(7),repeat=2):
        score=m=0
        for j,h,t,p,u,v in group:
            def w(axis,q):
                return weight(7,axis,(q[0]-x,q[1]-y))
            score+=h*(w(j,p)-w(j,u)+w(j+h,v)-w(j+h,p))
            m+=(t-x-gate_form(5,3,7,h)*y)%7==0
        assert score==0 and PRICES[7][0]*m<=PRICES[7][1]*len(group)
        total=max(total,m)
    print(which,"ordinary tiles",len(group),"occupied gates",len(gates),"largest opposite pair",total)


if __name__=="__main__":
    check("known")
    check("macro")
