# A height restriction for every terminal orientation

Use the [component notation](FIBERS.md) and choose a terminal nonroot component $F$ of the [refined tree](ORIENTATION.md). Write $d=f-e$, $L=f+e$, $g=g_F>0$, $q=gL$. Put $w=\exp(-i\delta)$ with $\cos\delta=e/(2f)$, so $\beta=3\delta-\pi$, $\alpha=\pi-2\delta$. The height coordinate is $\operatorname{Im}(z)/\sin\delta$ and the total height of $T_M$ in this coordinate is $Mfb$.

**Height theorem.** Suppose some tile of $F$ has lower exponent $j$, and $w^j$ and $w^{j+3}$ have imaginary parts of opposite signs. Let $U\ge V>0$ be the two numbers
$$
\frac{|\operatorname{Im} w^j|}{\sin\delta},\qquad
\frac{|\operatorname{Im} w^{j+3}|}{\sin\delta}
$$
in decreasing order. Then
$$
\boxed{\qquad \min\{(e/f)U,V\}\ \left\lceil\frac{ge}{d}\right\rceil\le M .\qquad} \tag{1}
$$
For $j=-1,-2$ this gives $e\lceil ge/d\rceil\le Mf$. In particular neither central orientation can occur in this component at scale two when $3e>2f$.

## 1. A local balance at each physical point

Use labels $(t,y)\in C_q\times C_b$ with attachment $(0,0)$. At any vertex of $F$ of nonattachment label, every true corner belongs to $F$. The vertex is interior. Every $b$ side starting there is shared whole with a tile of the same hand and opposite sign by terminal pairing. Thus its two incident corners join to form $\alpha+\gamma=\pi-\beta$ and have the same lower exponent. The remaining true corners are $\beta$ corners.

Traverse the true corner fan counterclockwise, treating each joined pair as one angle. The successive line exponents decrease by three across a $\beta$ corner and increase by three across a joined pair, since $w^3=-\exp(-i\beta)$. The walk of line exponents returns to its starting exponent because the fan fills $2\pi$ or, at a T-junction, $\pi$. For each $j$ the crossings between $j$ and $j+3$ therefore balance in both directions at this very point. In particular a $\beta$ corner of lower exponent $j$ guarantees a joined pair of the same lower exponent.

There is a joined pair of the chosen exponent with first label $t_*=\lfloor q/2\rfloor$. Indeed Section 4 of the component proof gives $P_t=Q_t$ for $t\ne0$ and $P_t-Q_{t+1}=J_j$. If $J_j>0$ then every $P_t>0$, if $J_j<0$ every $Q_t>0$, and if $J_j=0$ the counts are constant and positive since this exponent is occupied. Here $q\ge3$.

## 2. Upward and downward continuations

From an endpoint of the common $b$ diagonal of a joined pair, its two $\beta$ tips are accessible by single whole sides. For a tile of sign $\sigma$, the two vectors from its $b$ endpoints to its $\beta$ corner are
$$
\sigma c w^j,\ -\sigma a w^{j+3}\quad\text{in hand }A,\qquad
\sigma a w^j,\ -\sigma c w^{j+3}\quad\text{in hand }B .
$$
Both vectors for a given tile have the same vertical sign. The two tiles have opposite signs. Hence one can move strictly upward or strictly downward. At each new $\beta$ tip with nonattachment label the local balance provides another pair of this same exponent.

Start at an endpoint of the pair at $t_*$. Continue upward and separately downward, stopping each time at the first vertex with both labels zero. The finite set of vertices and strict height changes force both stops. Reverse the downward path and concatenate. This gives an upward walk from attachment label to attachment label through $t_*$, all at the chosen exponent.

Put $\epsilon=\operatorname{sign}(\operatorname{Im} w^j)$ and $u=-e/f$ in $\mathbb Z/b\mathbb Z$. Write $j=i+3m$ with $0\le i<3$. For an upward step taken from a diagonal endpoint to a tip the tile sign is $\epsilon$. Its increments in $(\epsilon t,\epsilon u^{-m}y)$ are $(1,f)$ in hand $A$ and $(-1,e)$ in hand $B$. These increments are identical from either endpoint because a $b$ side has zero increments. Reversal of the downward path gives exactly the same rule since the sign of the tile on a downward step was $-\epsilon$.

If the first displayed vertical coefficient in the theorem is $U$, use these coordinates as they stand. Otherwise negate the first coordinate and multiply the second by $e/f$ modulo $b$, which interchanges $e$ and $f$ since $e^2=f^2$ there. This swaps the two step types. In either convention the following table holds.

| Type | First increment | Second increment | Height gain at least |
| --- | ---: | ---: | ---: |
| I | $1$ | $f$ | $\min(cU,aV)=aV$ |
| II | $-1$ | $e$ | $D=\min(aU,cV)$ |

## 3. The integer height cost

Let $A,B$ now denote the counts of steps of types I and II. The endpoint constraints give
$$
A-B=nL,\qquad g\mid n,\qquad fA+eB\equiv0\pmod{dL}.
$$
Substitution gives $d\mid fn+B$, and hence $d\mid en+B$. Moreover $en+B\ge ge$. For $n>0$ this follows from $n\ge g$. For $n<0$ use $B\ge -nL$ to get $en+B\ge -nf$. For $n=0$ the first coordinate of the walk visits a point at cyclic distance $\lfloor q/2\rfloor$ from zero and returns. Thus $A=B\ge\lfloor q/2\rfloor\ge ge$.

Since $aV\ge(e/f)D$, the total height gain is at least
$$
\frac{D}{f}(eA+fB)
=\frac{DL}{f}(en+B)
\ \ge\ \frac{Db}{f}\left\lceil\frac{ge}{d}\right\rceil.
$$
Comparison with $Mfb$ proves (1).


## 4. An excluded angular interval

For $j=-1,-2$ one has $U=1$ and $V=e/f$. At $M=2$ and $3e>2f$, the ceiling in (1) is at least three, proving the central exclusion.

In fact put $\theta=\arg(w^j)\bmod\pi$ in $[0,\pi)$. Under these same assumptions every occupied lower exponent of $F$ satisfies
$$
\theta\notin[\delta,2\delta].
$$
For $\theta$ in that interval, $\theta-\beta$ lies in $[\pi-2\delta,\pi-\delta]$, so the two vertical coefficients have opposite signs before taking absolute values. Both sines are at least $\sin(2\delta)=(e/f)\sin\delta$. At least one of $\theta,\theta-\beta$ belongs to $[\delta,\pi-\delta]$. Indeed $\delta+\beta\le\pi-\delta$ since $\delta<2\pi/5$, the latter following from $\cos\delta>1/3>\cos(2\pi/5)=(\sqrt5-1)/4$. Thus $U\ge1,V\ge e/f$, contradicting (1).

The lower exponents of a nonroot component form one finite progression with step three. At a join along an $a,c$ block the two owners' lower exponents are equal or differ by three, and the component is connected under those joins. On the circle modulo $\pi$ the progression takes steps of size $\beta$ in a fixed direction. Since $\beta<\delta$, no step between allowed directions can cross the excluded interval. If $s$ distinct lower exponents occur in $F$, this proves
$$
(s-1)\beta<\pi-\delta.
$$
The restriction concerns a common terminal component. It does not exclude an occurrence of a forbidden orientation higher in the component tree.
