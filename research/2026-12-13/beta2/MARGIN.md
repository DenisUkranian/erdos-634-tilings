# An explicit margin in the scale-two descent

**Theorem.** Every beta tiling at scale two satisfies
$$
 \boxed{50000e+11250<33547f.}
$$
In particular the endpoint $33547/50000$ in [the signed descent](DESCENT.md) has an explicit margin of $9/(40f)$.

For $3e<2f$ we have $e\le2f/3-1/3$, which suffices. For $3e=2f$ the primitive pair $(2,3)$ fails the [border bound](EXACT_HEIGHT.md). By the earlier signed descent it remains to consider
$$
 2/3<r=e/f<r_0=33547/50000.
$$
Here $d=f-e\ge2$, since $e=f-1$ and $3e>2f$ would give $f\ge4$ and $r\ge3/4$. Use the notation of [DESCENT](DESCENT.md). In particular $D=1-2r^2$ denotes **remaining normalized height** after $f$ steps on one axis. The border bound and $f\nmid 2$ give $fD>1$.

## 1. What the endpoint costs

Take $p_1,p_2,q_1,q_2$ to be the minimum prices over **all fifteen** directions admitted by DESCENT, with signs as there. Let
$$
 C_*=\min_{n,m\in\mathbb Z}
 C\big(n-1+(1-r)m,\ -rn+(1-r)m\big).
$$
Write $\lambda=1-r^2$. We prove $D\ge C_*+2\lambda/f$. All actual costs below are in units of $c=f^2$ until divided by $f$.

Stop the [apex walk](AXIS.md) at its first $f$ steps on one axis. If there have also been $t\ge2$ steps on the other axis, project to the components used on the axis reaching $f$. The other axis has a different class, so its steps leave the projection unchanged. The cost left is $fD-t$ and the continuation costs at least $f C_*$. This gives the claim since $2>2\lambda$.

For $t=1$ project to the factors of **both** axes, as allowed by [the descent argument](AXIS_COMPONENTS.md#1-labels-and-descent). A step spends height for only one of them. The $f$-step axis still needs $f C_*$ in the continuation. In the factor of the single step, a positive type I, the continuation has to cancel $(1,f)$ modulo $(f+e,b)$. The fifteen-direction list applies to this factor too. Indeed its progression contains lower exponent $-1$ after reflection, so [the cluster bound](AXIS_CLUSTERS.md#4-application-at-scale-two) allows $-7\le h\le8$. The proof of [grid subtraction](AXIS_GRID.md) excludes $h=8$ for any prefix component containing $-1$. That proof first forces it to be the initial component on $R$ by the subtree cost, and the remaining row contradiction uses only that initial position and the apex grid.

On this interval the [rational checker](descent_check.py) gives $\min(p_1,p_2,q_1,q_2)>2/25$ and $q_1>1/5$. Two or more steps cost more than $4/25>D$. A single step would have to be negative I or positive II by the first coordinate. Positive II fails since $f+e$ is not zero modulo $b=d(f+e)$. Negative I costs at least $q_1>D$. Thus the extra cost, including the earlier single step, exceeds $1+D=2\lambda$.

For $t=0$ the prefix is $C_1^f$ along $R$ on the central bank. Set $X=fcR$ and $Q=fbR$. On the other bank the [forced grid](APEX.md) reaches $Q$. We need two further whole edges along $R$ on the central bank, in the same block as the last step. We give the argument since a turn or a common endpoint here would affect the price.

The central bank straddles $Q$ by $f\nmid b$. On the grid bank after $Q$ the first-letter and two-letter arguments of [the borderline proof](EXACT_HEIGHT.md) exclude $A_1,A_2,B_2$ as initial letters and $B_1A_1$ as an initial pair. They use the grid, the straddle at $Q$, the absence of $b$ on the exterior leg and $d\ge2$. They do not use the upper bound on remaining height in that proof. They also exclude $C_2$ as an initial letter, since its initial $\beta$ forces the same pure $c$ chord and its transverse $a$ opposes the first $b$ there, as in [the alignment test](ONE_RAY.md#a-forced-alignment-test). The point $Q+bR$ used in the two-letter argument is before $X$ since $b<ea$.

As $X-Q=eaR$, a common endpoint at $X$ would require a pure $a$ cover from $Q$, impossible. The grid bank therefore straddles $X$, forcing another edge on the central bank. Its end is interior since $fD>1$. A common endpoint after this edge would require a grid-bank cover from $Q$ of one of three lengths.

* For $ea+a$, the cover is pure $a$ since $e+1<f$.
* For $ea+b$, the number of $b$ edges is one modulo $f$. Removing one leaves $ea$, pure $a$. The excluded initial letters or pair are unavoidable.
* For $ea+c$, we have $ea+c<fb$ by $fD>1$. Hence the cover contains no $b$ by reduction modulo $f$. It has $e$ edges $a$ and one $c$, by $e<f$ and $e>1$. It must begin $C_1$. At $Q$ the old $\gamma$ and this $\alpha$ leave $\beta$ beside the chord, giving a non-$b$ start opposite the transverse $b$ of the $C_1$. The [one-cell down rule](APEX.md#2-a-local-run-lemma-with-either-bank-internal) forces the next letter to start with $\alpha$. Only $a$ edges remain, a contradiction.

Thus the same block supplies a second further central edge. Both edges are directed along $R$. If of length $a$ or $c$, their component is the one used by the last prefix step. A $b$ edge contributes zero to the projection.

## 2. What the two edges contribute

Take these edges before starting the [descent to the zero tuple](AXIS_COMPONENTS.md#1-labels-and-descent). Their projected increments, together with those of this descent, obey exactly the two integer constraints defining $C_*$. The starting prefix still contributes $f$ increments of type I. All $a,c$ steps just added use $h=0$ in the convention of DESCENT. They are positive, of types II and I respectively.

At $h=2$ the price coefficient is $H=3r^2-r^4-1$, with $0<H<3/20$ on the stated interval by monotonicity. Hence $p_1\le H$ and $p_2\le rH$. For each added edge, the excess of cost above its signed minimum is at least one of
$$
 1-p_1,\qquad r-p_2,\qquad 1-r^2
$$
for $c,a,b$ respectively. Each is at least $\lambda$, since $r(1-H)>(2/3)(17/20)>5/9\ge\lambda$. Summing the individual minimum prices can only decrease when opposite signed steps are canceled to get the net cost $fC(x,y)$. Thus the two edges and the rest of the descent cost at least $fC_*+2\lambda$, as required.

## 3. Uniform rational estimate

On $[2/3,r_0]$ we have
$$
 C_*>1-2r^2-\tfrac{122}{25}(r_0-r).
$$
Use the ten tests and the two outer bounds of [DESCENT](DESCENT.md#2-ten-tests-for-the-integer-pair). The same ranges of $n,m$ apply, since at $m=0$ both coordinates are nonpositive for $n=0,1$ and at $m=4$ both are nonnegative. On each box $[l/d,u/d]$, replace the upper bound for the right side by $1-2(l/d)^2-\tfrac{122}{25}(r_0-u/d)$. All tests pass strictly on 283 boxes using the [rational checker](descent_check.py). Endpoints are included.

Combining the inequalities gives $2\lambda/f<(122/25)(r_0-r)$. Since $2\lambda>2(1-r_0^2)>(122/25)(9/40)$ this proves the theorem. $\square$

**Finite consequence.** If $3e>2f$, put $k=3e-2f$. The inequality becomes $641f>50000k+33750$. For $k=1$ this requires $f\ge131$, hence $f\ge133$ since $f\equiv1\bmod3$. For $k\ge2$ the lower bound is larger. At $f=133$ the only remaining numerator above the threshold is $89$. For $f\ge134$ the count satisfies $4f^2(3-r_0^2)>180584$. Hence every scale-two beta tiling with $e/f>2/3$ would require **at least 180,584 tiles**, the count at $(89,133)$. Existence for that particular tile and target is not asserted. The integer itself is already attainable since $180584=50^2+422^2$.
