"""Lower bounds for any positive masses on up to three singleton gate labels."""
from itertools import combinations, combinations_with_replacement
import numpy as np
from three_hands import projected_profiles


def verify(a,b,c):
    f,h,_ = projected_profiles(a,b,c,{0:1})
    grid = 40
    # Include zero weights, so the 3-label relaxation includes smaller supports.
    weights = np.array([np.diff((0,i,j,grid)) for i,j
                        in combinations_with_replacement(range(grid+1),2)])
    mean = (sum(f)+sum(h))//c
    assert mean*c == sum(f)+sum(h)
    shift_f = np.array([np.roll(f,i) for i in range(c)])
    shift_h = np.array([np.roll(h,i) for i in range(c)])
    grid_min = grid*(1+mean)
    for i,j in combinations(range(1,c),2):
        F = weights@shift_f[[0,i,j]]
        H = weights@shift_h[[0,i,j]]
        grid_min = min(grid_min,grid*(1+mean)-int((F.min(1)+H.min(1)).max()))
    certified = grid_min-2*((max(f)-min(f))+(max(h)-min(h)))
    best = {}
    for size in range(1,6):
        for tail in combinations_with_replacement(range(c),size-1):
            labels = [0,*tail]
            count = len(set(labels))
            if count>3:
                continue
            F = shift_f[labels].sum(0)
            H = shift_h[labels].sum(0)
            blocks = size*(1+mean)-int(F.min()+H.min())
            best[count] = min(best.get(count,blocks),blocks)
    for price in best.values():
        assert 6*certified >= price*grid
    print(c, "grid numerator, rounded lower numerator over 40:",grid_min,certified,
          "population floors for 1,2,3 labels:",[c*best[i] for i in (1,2,3)])


if __name__=="__main__":
    verify(33,7,37)
    verify(35,13,43)
