# A lower bound for the exterior component at scale two

Let $f/2<e<f$ be coprime, put $L=f+e$, $d=f-e$, $b=Ld$, and use the [component notation](FIBERS.md) for $T_2(e,f)$. Write $N_R$ for the size of the root component and $N=4(3f^2-e^2)$ for the total number of tiles.

**Theorem.** There is an integer $n$ such that
$$
 (N-N_R)/b\equiv n\pmod 2,\qquad
 N_R\ge
 \begin{cases}
 L^2-2Ld+2d^2 & |n|=1,\\
 L^2-Ld+2d^2 & n=0\ \text{or}\ |n|=2,\\
 15L^2/16 & |n|\ge3.
 \end{cases} \tag{1}
$$
In particular the number of distinct lower exponents in any one class among **all nonroot components** is at most six for $e/f\le2/3$ and at most seven for $2/3<e/f<1/\sqrt2$. This uses neither the signed descent nor the exclusion of exponent 23 by row subtraction.

## 1. Current on the exterior component

Use the [refined tree](ORIENTATION.md), projecting the first coordinate to phases modulo $L$ in each factor. Keep the actual components and original tree for defining branches. By [the exclusion of shifted legs](SHIFT_ALL.md) and [the forced apex grid](CORNER_BLOCK.md), we may orient the triangle at the outset with the forced grid on the left leg. Set the root phase of the apex to zero. Along any edge in a positive direction $w^j$ the first increment is $+1$ on $c$, $-1$ on $a$, zero on $b$. By [the exclusion of shifted legs](SHIFT_ALL.md) and [the leg words](C_WORD.md), on each leg the $c$ count minus the $a$ count is $2f$ modulo $L$. The exterior cycle visits the left foot at phase $d$ and the right foot at $-d$, using $2f\equiv d\bmod L$.

For lower exponent $j$ count the lower-side arcs departing from phase $t$ in the root toward $t+1,t-1$ by $P_{j,t},Q_{j,t}$ respectively. These oriented arcs start at the phase of the $b$ edge and end at the $\beta$ tip. Write $P_t,Q_t$ for sums over $j$. Then
$$
 P_t-Q_t\equiv0\pmod L. \tag{2}
$$
Indeed apply the [branch boundary argument](BRANCH.md) to all descendants attached at any given full root label. An exterior $b$ edge in that group gives only an exponent divisible by three. No $b$ of the root has such an exponent, and hence none of its $b$ edges is exterior. In the other two classes the signed coefficients of the closed branch chain are exactly the negatives of the signed $b$ counts of the root there. The same reduction modulo $L$ equates the two hand sums. Summing over full labels over $t$ gives (2).

The endpoint measure of lower arcs at $j$ minus that at $j-3$ equals the exterior endpoint measure at $j$. This follows by telescoping both banks of every block, since upper arcs reverse the corresponding lower arcs in labels. The three exterior sides in counterclockwise order starting at the apex have exponents $-3,0,3$. Thus by finite support the current $P_{j,t}-Q_{j,t+1}$ is constant $n_j$ in $t$ except for an added $\mathbf1_{[0,d)}(t)$ when $j=-3$ and a subtracted $\mathbf1_{[L-d,L)}(t)$ when $j=0$. In fact these two lower-arc measures are the endpoint measures of $0\to d$ and $0\to-d$ respectively. With $n=\sum_j n_j$ this gives
$$
 J_t=P_t-Q_{t+1}=n+\mathbf1_{[0,d)}(t)-\mathbf1_{[L-d,L)}(t),\qquad
 Q_{t+1}\equiv Q_t-J_t\pmod L. \tag{3}
$$

## 2. Parity

For each nonroot component $F$ let $J_{F,j}$ be its constant current at each lower exponent, again projected modulo $L$. If $A_j,B_j$ denote the total signed hand counts at exponent $j$ over the entire tiling, evaluating the formal directed length sum at $x=-1$ gives
$$
 d(2f+e)\sum_j(-1)^j(A_j-B_j)=2e(3f^2-e^2)-4f^3=-2d^2(2f+e).
$$
This uses the tile lists of [FIBERS](FIBERS.md) and cancellation on internal banks. The sum on the left after removing the factor $d(2f+e)$ is
$$
 -2d+L\sum_j(-1)^j\left(n_j+\sum_{F\ne R}J_{F,j}\right),
$$
by summing the arc currents in (3) and in each other component. Hence $\sum_{F\ne R,j}J_{F,j}\equiv n\bmod2$.

We verify $|F|/b\equiv J=\sum_jJ_{F,j}\bmod2$. This follows by counting arcs for odd $b$, since then $L$ is odd. For even $b$ use [the two-coordinate argument](AXIS_CLUSTERS.md) on the whole component, with no cuts. Its signed totals $X,Y$ of the two types satisfy $X-Y=LJ$ and $fX+eY\equiv0\bmod b$. Thus $Y\equiv-fJ\bmod d$, so the number of type II steps has parity $J$ since $d$ is even and $f$ odd. Testing against the squared second coordinate modulo $2b$ gives $0\equiv f^2|F|-b\,\#II\bmod 2b$, as the linear term vanishes by (1) of that argument. This proves the claimed parity.

## 3. The case $n=0$

The grid is in the root by [the component argument](AXIS_CLUSTERS.md). At displacement $tc$ along the left leg its $f-t$ up cells depart from phase $t$ along positive lower $c$ sides, so $P_t\ge f-t$ for $0\le t<f$.

Write $q=Q_0\bmod L$ with $0\le q<L$, and $s_t=\min(t,d,L-t)$ on $0\le t<L$. Equations (2)–(3) give $P_t,Q_t\equiv q-s_t\bmod L$. Both are at least $q-s_t$. For $0\le t<f-q$, the grid forces $P_t\ge q-s_t+L$. For the same indices $Q_t$ need not satisfy this improvement. However $\sum_t P_t=\sum_t Q_t$ by (3), so the estimate on $P_t$ alone suffices. As $\sum_t s_t=d(L-d)$,
$$
 N_R=2\sum_t P_t\ge 2\big(Lq-d(L-d)+L(f-q)\big)=L^2-Ld+2d^2.
$$

## 4. A continuous estimate for the nonzero currents

Replace $P_t,Q_t$ by $Q_{-t},P_{-t}$ when needed to assume $n>0$. This preserves (2)–(3) with $|n|$ and gives $J_t\ge0$. Define $S$ on $[0,L]$ by $S(0)=0$ and slope $J_t$ on each $[t,t+1]$. Let $g(x)$ be the representative of $Q_0-x$ modulo $L$ in $[0,L)$. On $t\le z<t+1$,
$$
 0\le g(S(z))\le P_t-J_t(z-t)
$$
because the right side is a nonnegative representative of the same residue by (2)–(3). Integrate and sum to get $N_R\ge2\int_0^L g(S(z))\,dz$.

The first and last intervals of length $d$ have slopes $n+1,n-1$, and the middle has slope $n$. Put $I_+$ and $I_-$ for the integrals of $g(x)$ over the images of the first and last intervals. Since $S(L)=nL$ and $\int_0^{nL}g=nL^2/2$, change of variables gives
$$
 N_R\ge L^2-\frac{2 I_+}{n(n+1)}+\frac{2 I_-}{n(n-1)}.
$$
For $n=1$ omit the last term, because the constant part contributes a nonnegative integral.

On an interval of length $a\le L$ the integral of $g$ lies between $a^2/2$ and $La-a^2/2$, since the values cover a set of length $a$ in $[0,L)$ once. For $n=1,2$ apply these bounds to $a=(n\pm1)d$ as $3d<L$. This gives $N_R\ge L^2-2Ld/n+2d^2$ in both cases. For all $a\ge0$ the integral differs from $La/2$ by at most $L^2/8$, by removing complete periods first. Hence for $n\ge3$ we have $N_R\ge L^2-L^2/(2(n^2-1))\ge15L^2/16$, proving (1).

## 5. Consequences

For $1/2<e/f<2/3$ the first bound in (1) exceeds $N-15b$ and the second exceeds $N-14b$, both by $2L(2f-3e)$. The third exceeds $N-14b$ as well, since $15(1+r)^2/16>10r^2-2$ for $1/2<r\le2/3$. Thus $(N-N_R)/b\le13$ by parity. Equality $e/f=2/3$ leaves only $(2,3)$, excluded by [the border argument](EXACT_HEIGHT.md).

For $2/3<r=e/f<1/\sqrt2$, the first bound exceeds $N-17b$ and the second exceeds $N-16b$, both by $2L(3f-4e)>0$. The third also exceeds $N-16b$ since $12r^2-4<2$. Thus $(N-N_R)/b\le15$. The claimed direction bounds follow from [the two-unit cost per exponent](AXIS_CLUSTERS.md). $\square$
