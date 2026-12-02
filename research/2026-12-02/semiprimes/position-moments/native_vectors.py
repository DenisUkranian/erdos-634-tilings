"""Native cut displacement and populations in the standard height-one chart."""
from fractions import Fraction
from hand_control import geom, reconstruct, cell, step


def rotate(pt,j):
    x,y = pt
    for _ in range(j % 6):
        x,y = -y,x+y
    return x,y


def norm(x,y):
    return max(abs(x),abs(y),abs(x+y))


def prices(a,b,c,core_min,B_min,N):
    for j in (1,3,5):
        x,y = rotate((a+b,-b),j)
        u,w = rotate((a,b),j-1)
        C = norm(-b-2*x, a+b-2*y)
        T = norm(b-u, -a-b-w)
        core = core_min + c*max(0,(2*C-2-core_min+c-1)//c)
        slant = c*((2*T+c-1)//c)
        print(N,j,"C,T and unreserved tiles",core,slant,N-B_min-core-slant)


def control(which):
    g=geom.Geometry(5,3,7)
    tiles,_=geom.read_tiles(g,which)
    polygons,*_=geom.check_full_tiling(g,tiles)
    lifts,spine=reconstruct(g,tiles,polygons)
    mid=spine[:-1]
    D=(-g.b,g.a+g.b)
    for marker,sign in [(spine[:1],1),(spine,-1)]:
        far=[0,0]
        near=[0,0]
        for i,t in enumerate(tiles):
            p=g.vertices(t)
            short=lifts[i]
            long=step(short,cell(g,t[1]+t[3],p[-1]))
            if (short,long)==(marker,mid):
                vector=far
            elif (short,long)==(mid,marker):
                vector=near
            else:
                continue
            v=g.mult(g.sub(p[0],p[-1]),g.unit(-1,0))
            for k,coord in enumerate(geom.point(g,v)):
                vector[k]+=Fraction(coord,g.c)
        assert tuple(f-n for f,n in zip(far,near))==tuple(sign*d for d in D)
    print(which,"143 signed native vector differences verified")


if __name__=="__main__":
    control("known")
    control("macro")
    prices(33,7,37,64,2775,3431)
    prices(35,13,43,75,3741,5063)
