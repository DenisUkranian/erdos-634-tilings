"""Population certificates from two profiles on nonparallel gate directions."""
import numpy as np
from scipy.optimize import linear_sum_assignment
from three_hands import projected_profiles


def bank_price(a,b,c,impulses,paired):
    # Impulses specify block counts; paired specifies current measured in F's sign.
    _,Hw,_ = projected_profiles(a,b,c,impulses)
    s = sum(impulses.values())
    k = sum(paired.values())
    Hz = [0]
    for t in range(1,c):
        Hz.append(Hz[-1] + c*paired.get(t,0) - k)
    assert Hz[0]-Hz[-1] + k == c*paired.get(0,0)
    m = a*pow(b,-1,c)%c
    n = b*pow(a,-1,c)%c
    v = -n*pow(m,-1,c)%c
    x,y = np.indices((c,c))
    z = (x-y)%c
    w = (x+v*y)%c
    values = np.asarray(Hz)[z] + np.asarray(Hw)[w]
    mixed = values-values[:,0,None]-values[None,0,:]+values[0,0]
    assert np.all(mixed%c == 0)
    K = mixed//c
    colsum = K.sum(axis=0)
    correction = np.roll(colsum,-1)-colsum+k-n*s
    if np.any(correction%c):
        return None
    # S at each apex residue is I(w), by the whole-gate endpoint identity.
    S = np.asarray([impulses.get(t,0) for t in range(c)])[w]
    dx = sum(np.roll(S,i,axis=0) for i in range(1,n+1))
    L = np.roll(K,1,axis=0)+dx+correction[None,:]//c
    assert L.sum()-K.sum()==c*k
    bound = np.maximum(-K,-np.roll(L,(-1,1),axis=(0,1)))
    rows,cols = linear_sum_assignment(bound,maximize=True)
    assert sorted(rows.tolist()) == sorted(cols.tolist()) == list(range(c))
    dual = int(bound[rows,cols].sum())
    # Recover integral row/column potentials and independently audit a minimizer.
    perm = np.empty(c,dtype=int)
    perm[rows] = cols
    tight = bound[np.arange(c),perm]
    weights = bound[:,perm]-tight[None,:]
    R = np.zeros(c,dtype=np.int64)
    for _ in range(c):
        R = (weights+R[None,:]).max(axis=1)
    C = np.empty(c,dtype=np.int64)
    C[perm] = tight-R
    assert np.all(R[:,None]+C[None,:]>=bound)
    H = R[:,None]+C[None,:]+K
    F = np.roll(R,1)[:,None]+np.roll(C,-1)[None,:]+L
    assert F.min()>=0 and H.min()>=0
    def shift(M,i,j):
        return np.roll(M,(i,j),axis=(0,1))
    assert not np.any(F-shift(F,-1,0)+H-shift(H,1,0)+S-shift(S,n,0))
    assert not np.any(shift(F,0,1)-F+shift(H,0,-1)-H-S+shift(S,0,-m))
    for t in range(c):
        assert F[z==(t+1)%c].sum()-H[z==(t-1)%c].sum()==c*paired.get(t,0)
    price = int(2*c*dual+K.sum()+L.sum()+c*s)
    assert F.sum()+H.sum()+S.sum()==price
    return price

if __name__ == "__main__":
    for a,b,c in [(5,3,7),(33,7,37),(35,13,43)]:
        for s,k in [(1,-2),(2,-1),(1,-1),(2,-2)]:
            print(c,s,k,bank_price(a,b,c,{0:s},{0:k}))
