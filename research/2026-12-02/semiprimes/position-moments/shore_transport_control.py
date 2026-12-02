"""Audit directed bank vectors, currents and potentials from physical 143 coordinates."""
from fractions import Fraction
from hand_control import cell,geom,reconstruct,step
from shore_lines import gate_form
from shore_transport import table


def check(which):
    g=geom.Geometry(5,3,7)
    tiles,_=geom.read_tiles(g,which)
    polys,*_=geom.check_full_tiling(g,tiles)
    lifts,spine=reconstruct(g,tiles,polys)
    C,B,T=spine[:1],spine[:-1],spine
    D,L,W,F,X,Y=table(7)
    entries=[]
    for i,t in enumerate(tiles):
        u=lifts[i]
        vs=g.vertices(t)
        v=step(u,cell(g,t[1]+t[3],vs[-1]))
        entries.append((u,v,t,vs))
    checks=0
    for near in {u for u,v,t,vs in entries}:
        group=[row for row in entries if row[0]==near]
        root=(0,0,0) if near==C else group[0][2][0]
        for selected in {v for u,v,t,vs in group}:
            hand=selected[-1][0]-near[-1][0]
            def chart(point):
                x,y=geom.point(g,g.mult(g.unit(-near[-1][0],0),g.sub(point,root)))
                return (x,y) if hand==1 else (x+y,-y)
            def label(point):
                x,y=chart(point)
                assert x.denominator==y.denominator==1
                return int(x+gate_form(5,3,7,1)*y)%7
            offset=next(label(vs[0]) for u,v,t,vs in group if v==selected)
            sc=extra=hits=0
            for u,v,t,vs in group:
                j,h=hand*t[2]%6,hand*t[3]
                uc,p,vc=vs if t[3]==1 else vs[::-1]
                U,P,V=((label(x)-offset)%7 for x in (uc,p,vc))
                sc+=h*(W[j%3][P]-W[j%3][U]+W[(j+h)%3][V]-W[(j+h)%3][P])
                if h==1:
                    assert U==V and (U==0)==(v==selected)
                    hits+=int(U==0)
                    extra+=F[U]*h*(-1)**j
            exterior=0
            if near==C:
                for w in (0,2):
                    p,q,_,j=g.walls()[w]
                    exterior+=hand*(W[(hand*j)%3][(label(q)-offset)%7]-W[(hand*j)%3][(label(p)-offset)%7])
            assert sc==exterior and sc+extra+L*hits<=D*len(group)
            checks+=1
    checked_cuts=0
    for near,far in {(p,q) for u,v,t,vs in entries for p,q in [(u,v),(v,u)] if p[-1][0]%2==0}:
        def inside(node):
            if len(far)>len(near):
                return node[:len(far)]==far
            return node[:len(near)]!=near
        E=O=Q=0
        vec=[Fraction(0),Fraction(0)]
        for u,v,t,vs in entries:
            if inside(u):
                if t[1]%2:
                    O+=geom.eps(t)
                else:
                    E+=geom.eps(t)
            sign=int((u,v)==(near,far))-int((u,v)==(far,near))
            if sign:
                if sign==1:
                    Q+=geom.eps(t)
                x,y=geom.point(g,g.sub(vs[0],vs[-1]))
                vec[0]+=sign*x
                vec[1]+=sign*y
        assert g.c*(Q+E)==(g.a-g.b)*O
        ext=[Fraction(0),Fraction(0)]
        for k,(p,q,h,j) in enumerate(g.walls()):
            if inside(T if k==1 else C):
                x,y=geom.point(g,g.sub(q,p))
                ext[0]+=x
                ext[1]+=y
        assert vec==ext
        checked_cuts+=1
    print(which,'143 selected banks',checks,'even-to-odd directed cuts',checked_cuts)


if __name__=='__main__':
    check('known')
    check('macro')
