# A scale-two bound from signed height changes

**Theorem.** For a beta tiling at scale two, with coprime parameters $0<e<f$,
$$
 \boxed{e/f<0.67094.}
$$
The decimal denotes the exact rational number $33547/50000$. By [the height bound](HEIGHT_BOUND.md) it suffices to exclude $0.67094\le e/f<1/\sqrt2$.

## 1. A common list of directions

Write $r=e/f$, $c=f^2$ and $w=\exp(-i\delta)$ with $2\cos\delta=r$. Assume a tiling in this interval. Since $r>(\sqrt5-1)/2$, [the apex walk](AXIS.md) reaches $f$ steps on one axis. Take all components contributing steps on this axis, reflecting their exponents as in [the descent argument](AXIS_COMPONENTS.md#1-labels-and-descent). The union of their lower exponents is one progression through $-1$ of at most eight terms by [the bound for a fixed class](AXIS_CLUSTERS.md#4-application-at-scale-two). Thus every side used in the continuation has exponent $v=3h-1$ with $-7\le h\le8$. The [row count after subtracting the apex grid](AXIS_GRID.md) excludes $h=8$. This leaves only fifteen directions.

For a given $h$ put
$$
 T_h=(-1)^{h+1}\frac{\sin((3h-1)\delta)}{\sin\delta}.
$$
The sign of $T_h$ gives the sign of either increment type. The cost in height divided by $c$ of a step of type I or II is $|T_h|$ times respectively $1,r$ for even $h$, and $r,1$ for odd $h$. For each of the four signed types take the minimum of these costs over all allowed indices. Denote the resulting lower bounds, in order, by $p_1,p_2$ for the positive types and $q_1,q_2$ for the negative types. To obtain lower bounds we may admit more directions than actually occur.

## 2. Ten tests for the integer pair

The prefix has $f$ selected steps of type I. By the two coordinates in [the descent identity](AXIS_COMPONENTS.md#1-labels-and-descent), the continuation has net signed counts $fx,fy$ of the two types where
$$
 x=n-1+(1-r)m,\qquad y=-rn+(1-r)m,\qquad n,m\in\mathbb Z.
$$
Costs are nonnegative. In units of $fc$ the cost is therefore at least
$$
 C(x,y)=p_1[x]_++p_2[y]_++q_1[-x]_++q_2[-y]_+,
 \qquad [z]_+=\max(z,0).
$$
The available height in these units is at most $D=1-2r^2$. We check that $C>D$.

Since $x-y=(1+r)n-1$, for $n\ge2$ the cost is at least $(1+2r)\min(p_1,q_2)$. For $n\le-1$ it is at least $(2+r)\min(q_1,p_2)$. For $n=0,1$ both coordinates are nonpositive at $m=0$ and nonnegative at $m=4$ throughout the intervals. They are increasing in $m$. Thus the minimum for each of these two $n$ is attained at some $m=0,1,2,3,4$.

## 3. Exact arithmetic certificate

Run [descent_check.py](descent_check.py) with standard Python. It covers the interval by bisection, extending the upper endpoint to $70711/100000>1/\sqrt2$. For each subinterval $[l/d,u/d]$ write $r=(l+uX)/(d+dX)$, $0\le X\le\infty$. With $N=l+uX$, $Q=d+dX$ form
$$
 S_1=1,\qquad S_2=N,\qquad S_k=N S_{k-1}-Q^2S_{k-2}.
$$
For $k=|v|$, the sine addition formula gives $S_k=Q^{k-1}\sin(k\delta)/\sin\delta$. If all coefficients of $S_k$ have the same strict sign, the least of their absolute values divided individually by $d^{k-1}\binom{k-1}{i}$ is a valid lower bound for the absolute sine ratio. Indeed the ratio is a weighted average of the signed coefficient ratios, including the two endpoint limits. Account also for the sign of $v$.

Use the left endpoint in each positive factor $r$ and in $D$ to bound the cost below and the available height above. For each of the ten pairs in Section 2, the affine functions $x,y$ take their extreme values at endpoints, so each positive part has a valid lower bound there. The two outer tests and all ten integer tests pass strictly on each of 18 subintervals. No floating point comparisons are used. This contradicts the available height. $\square$
