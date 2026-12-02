"""Modular lower bounds for one-hand triples without a half-turn pair."""
import numpy as np
from shore_lines import UNITS, gate_form


def matrix(a,b,c):
    root = gate_form(a,b,c,1)
    A = np.zeros((3*c+2,3*c+1),dtype=int)
    for j in range(3):
        x,y = UNITS[j]
        delta = a*(x+root*y)%c
        for t in range(c):
            for k in range(2):
                coefficient = int(j==k)-int(j==2)
                A[k*c+(t+delta)%c,j*c+t] += coefficient
                A[k*c+t,j*c+t] -= coefficient
            A[2*c+t,j*c+t] = (-1)**j
    A[2*c,-1] = c
    A[-2,0] = A[-1,c] = 1
    return A


def solve(A,p):
    R = A.copy()%p
    columns = R.shape[1]-1
    for i in range(columns):
        candidates = np.flatnonzero(R[i:,i])
        assert len(candidates)
        j = i+int(candidates[0])
        R[[i,j]] = R[[j,i]]
        pivot = R[i]*pow(int(R[i,i]),-1,p)%p
        R = (R-R[:,i,None]*pivot)%p
        R[i] = pivot
    assert not R[columns:].any()
    solution = R[:columns,-1]
    assert not np.any((A[:,:-1]@solution-A[:,-1])%p)
    return solution

def require_three(a,b,c,limit):
    # Powers of X in F_p[X]/(X^3+k2 X^2+k1 X+k0).
    p,(k0,k1,k2)=(223,(-1,-53,30)) if c==37 else (823,(-1,-54,-45))
    powers=[(1,0,0)]
    for _ in range(c):
        x,y,z=powers[-1]
        powers.append(tuple(v%p for v in (-k0*z,x-k1*z,y-k2*z)))
    assert powers[-1]==powers[0] and len(set(powers[:-1]))==c
    r=gate_form(a,b,c,1)
    u=[a*(x+r*y)%c for x,y in UNITS[:3]]
    terms=[(1,u[1]+u[2]),(-1,u[0]+u[2]),(1,u[0]+u[1]),(-2,u[1]),(1,0)]
    assert all(sum(s*powers[i%c][k] for s,i in terms)%p==0 for k in range(3))
    # Check each 1-X^u is a unit, using the geometric sum (p does not divide c).
    assert all(sum(row[k] for row in powers[:-1])%p==0 for k in range(3))
    d=a-b
    values={(d*e*(x-1)%p,d*e*y%p,d*e*z%p)
            for x,y,z in powers[1:c] for e in range(-limit,limit+1)}
    for g in range(1,limit+1):
        assert all(((-c*g-x)%p,-y%p,-z%p) not in values for x,y,z in values)
    print(c,'two remote currents excluded for charges through',limit)


def run(a,b,c,limit):
    require_three(a,b,c,limit)
    d=a-b
    A=matrix(a,b,c)
    P,Q=solve(A,2),solve(A,d//2)
    R=(Q+(d//2)*((P-Q)%2)).reshape(3,c)
    f,h=np.indices((d,d)).reshape(2,-1)
    shifts=np.stack([f,h,h-f])[:,:,None]
    charged=5 if c==37 else 7
    results=[]
    for g in range(1,limit+1):
        reserve=(64 if c==37 else 75)+max(2,g-1)*c
        best=10**8
        for sign in (1,-1):
            raw=(sign*g*R[:,None,:]+shifts)%d
            plus,neg=raw[0]+raw[2],raw[1]
            mass=raw.sum(axis=0)
            neutral=(2*np.maximum(plus,neg)+2*c*(mass>0))[:,1:]
            active=(mass+charged*c)[:,1:]
            assert np.all(active>=neutral)
            price=mass[:,0]+neutral.sum(axis=1)+np.sort(active-neutral,axis=1)[:,:3].sum(axis=1)
            dense=(g+2+2*(c-3)+3*(charged-2))*c
            best=min(best,int(np.maximum(price,dense).min()+reserve))
        results.append(best)
    print(c,'board floors by charge magnitude',results)
    assert min(results)>(a+2*b)*(2*a+b)


if __name__=='__main__':
    run(33,7,37,20)
    run(35,13,43,30)
