"""Check physical support lengths and every gate on complete 143 coordinates."""
from collections import Counter, defaultdict
from hand_control import cell, geom, reconstruct, step
from shore_lines import POTENTIALS, UNITS, det, gate_form


def check(which):
    g = geom.Geometry(5,3,7)
    tiles,_ = geom.read_tiles(g,which)
    polygons,*_ = geom.check_full_tiling(g,tiles)
    lifts,spine = reconstruct(g,tiles,polygons)
    target = spine[:-1]
    groups = defaultdict(list)
    axis_flows = Counter()
    long_flows = Counter()
    all_long = 0
    origin = next(t[0] for i,t in enumerate(tiles) if lifts[i] == target)

    def chart(p,root,height):
        q = g.mult(g.unit(-height,0),g.sub(p,root))
        assert q[2] == 0
        return q[:2]

    for i,t in enumerate(tiles):
        short = lifts[i]
        verts = g.vertices(t)
        long = step(short,cell(g,t[1]+t[3],verts[-1]))
        groups[short].append((t,verts,long))
        for k in range(3):
            if (long if k==2 else short) != target:
                continue
            p,q = (chart(verts[v%3],origin,1) for v in (k,k+1))
            d = q[0]-p[0], q[1]-p[1]
            u = next(u for u in UNITS if det(u,d)==0 and sum(x*y for x,y in zip(u,d))>0)
            j = UNITS.index(u)
            length = max(abs(d[0]),abs(d[1]),abs(sum(d)))
            key = j%3,det(UNITS[j%3],p)
            if k==2:
                assert length==g.c
                long_flows[key] -= (-1)**j * length
                all_long+=1
            else:
                axis_flows[key] += (-1)**j * length
    assert axis_flows==long_flows

    checked = 0
    for short,group in groups.items():
        axial = short == spine[:1]
        root = (0,0,0) if axial else group[0][0][0]
        height = short[-1][0]
        for gate in {entry[2] for entry in group}:
            hit = [t for t,vs,w in group if w==gate]
            hand = hit[0][3]
            r = gate_form(g.a,g.b,g.c,hand)
            def label(p):
                x,y = chart(p,root,height)
                return (x+r*y)%g.c
            offset = next(label(vs[0]) for t,vs,w in group if w==gate)
            W = POTENTIALS[g.c,hand]
            def w(axis,p):
                return int((label(p)-offset)%g.c in W[axis%3])
            score = 0
            for t,vs,actual in group:
                u,p,v = vs if t[3]==1 else vs[::-1]
                j,h = t[2:]
                assert (actual==gate) == (h==hand and label(u)==offset)
                score += h*(w(j,p)-w(j,u)+w(j+h,v)-w(j+h,p))
            exterior = 0
            if axial:
                for k in [0,2]:
                    p,q,_,j = g.walls()[k]
                    exterior += w(j,q)-w(j,p)
            assert score==exterior
            assert 3*len(hit)+score<=2*len(group)
            checked+=1
    print(which,'143 gates',checked,'physical B supports with short sides',len(axis_flows),
          'incoming',all_long,'net lower bound',sum(abs(x) for x in axis_flows.values())//g.c)


if __name__=='__main__':
    check('known')
    check('macro')
