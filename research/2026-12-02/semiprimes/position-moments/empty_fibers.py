"""Exact cyclic determinants for the non-antipodal three-column inventories."""
from collections import Counter
from itertools import combinations,permutations
from three_hands import column,determinant
from shore_lines import gate_form


def audit(a,b,c,js):
    gate=(1,gate_form(a,b,c,1))
    normals=[(1,k) for k in range(c)]+[(0,1)]
    exceptional=[w for w in normals if not determinant([column(a,b,c,j,1,w) for j in js],c)]
    assert gate in exceptional
    # Unit longitudinal frequency along (-r,1). Transverse shifts use (1,0).
    rates=[x*pow((y-gate[1]*x)%c,-1,c)%c for x,y in exceptional if (x,y)!=gate]
    assert len(set(rates))==len(rates)==(3 if js==(0,1,2) else 4)
    terms=[]
    for perm in permutations(range(len(rates))):
        inv=sum(i>j for i,j in combinations(perm,2))
        terms.append((tuple(rates[k] for k in perm),(-1)**inv))
    tested=0
    for tail in combinations(range(1,c),len(rates)-1):
        labels=(0,*tail)
        coeff=Counter()
        for freq,sign in terms:
            coeff[sum(x*y for x,y in zip(labels,freq))%c]+=sign
        assert len({coeff[i] for i in range(c)})>1
        tested+=1
    print(c,'headings',js,'exceptional normals',exceptional,'nonzero minors',tested)


if __name__=='__main__':
    for a,b,c in ((33,7,37),(35,13,43)):
        for js in ((0,1,2),(0,2,4)):
            audit(a,b,c,js)
