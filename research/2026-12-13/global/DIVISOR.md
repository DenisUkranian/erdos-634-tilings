# How many counts reach the two isosceles tests?

Fix the rules of [the census](census.py) through the refined scale-five exclusion, including the [November construction test](../../2026-11-19/nov19/global/decision.py). A residual integer passes at least one necessary test and none of the positive tests. All counts here are of **distinct integers**. The results measure the remaining work for those rules. They imply no lower bound for the number of actual tile counts.

## Statements

Use natural logarithms and put
$$
\delta=1-\frac{1+\log\log 2}{\log 2},\qquad
A(X)=(\log X)^\delta(\log\log X)^{3/2},\qquad
F_X(t)=\frac{u_t^\delta}{\big(\log(2/u_t)\big)^{3/2}},\qquad
u_t=\frac{\log t}{\log X}.
$$

Write $\mathcal R$ for the residual set. Define $\mathcal D$ by this divisor test. For some integers $t\ge5$ and $0<d<r$, require
$$
N=t^2dr,\qquad d\equiv r\pmod2,\qquad
\gcd\left(\frac{r-d}{2},\frac{r+d}{2}\right)=1,\qquad
\boxed{\quad\frac{t+2}{t-2}\le\frac rd\le
\begin{cases}5&t=5,\\2t-1&t\ge6.\end{cases}\quad} \tag{1}
$$
Let $R_t(X)$ count $N\le X$ in $\mathcal R$ with a witness to (1) at $t$. Define $R_{>T}(X)$ similarly, allowing any $t>T$ and counting each $N$ once.

**Theorem.** As $X$ tends to infinity,
$$
\#(\mathcal R\cap[1,X])\asymp\frac{X}{A(X)},\qquad
\#\big((\mathcal R\mathbin{\triangle}\mathcal D)\cap[1,X]\big)
\ll\frac{X}{\sqrt{\log X}}. \tag{2}
$$
More precisely, with absolute comparison constants,
$$
R_t(X)\asymp \frac{X}{t^2}F_X(t)\quad(5\le t\le X^{1/5}),\qquad
R_{>T}(X)\asymp \frac XT F_X(T)\quad(5\le T\le X^{1/5}/2). \tag{3}
$$
Here $t,T$ are integers. Both lower bounds in (3) still hold with $dr$ odd and squarefree, with **both** theta and double-angle surviving for the same pair $e=(r-d)/2$, $f=(r+d)/2$, and with no classical or other family available. For any fixed $t\ge5$ we can also require $r/d$ in any prescribed nonempty open subinterval of $(4,5)$, with constants allowed to depend on the interval and $t$.

Thus already $t=5$ leaves the full order $X/A(X)$, even if every other scale is settled. Indeed for the squarefree coefficients at five the only square divisors of $N$ are 1 and 25, and scale one has been excluded in these two rows. For fixed $T$, the order of $R_{>T}(X)$ relative to the total is $(\log T)^\delta/T$ as $X$ tends to infinity, with absolute comparison constants in the limiting bounds.

The [isolation theorem](ISOLATED.md) additionally gives a unique surviving pair at scale five, in any prescribed open subinterval of $(7/3,5)$. The change of the upper endpoint from six to five also removes a set of the full order of growth.

**One divisor pass.** For each $D\mid N$ with $D<R=N/D$, skip opposite parity. The unique primitive parameters come from
$$
t=\gcd((R-D)/2,(R+D)/2),\qquad e=(R-D)/(2t),\quad f=(R+D)/(2t).
$$
Indeed $D=t(f-e)$ and $R=t(f+e)$. Apply (1) directly using $R/D$. The [independent check](divisor_check.py) matches [84,138 passing pairs](divisor_check.txt) through one million. The [spectrum theorem](SPECTRUM.md) identifies the leading correction to the size of this divisor set.

## 1. An interval of ratios

Write $\rho=r/d$ with $d=f-e$ and $r=f+e$. The [theta base test](EXTERNAL.md) is
$$
\left\lfloor t\frac{\rho-1}{\rho+1}\right\rfloor
   \ge \left\lceil\frac{\rho+1}{2}\right\rceil.
$$
For $1<\rho\le3$ this means $\rho\ge(t+2)/(t-2)$ when $t>2$. For $\rho>3$ the double-angle row is available. At $t\ge6$ it passes precisely when $(t-1)d\ge e$, or $\rho\le2t-1$. At five the [additional condition](DOUBLE_FIVE_CUT.md) $2f\ge3e$ imposes $\rho\le5$. Theta cannot extend either endpoint. Indeed the right side of the theta test is at most $t-1$ if that test passes, and equality would require $\rho\ge2t-1$ despite $\rho\le2t-3$. Hence $\rho\le2t-5$. This proves (1) for the union of the necessary tests. Below five, only theta at four with $\rho=3$ is possible, giving the classical count 48 by coprimality and the [scale-four exclusion](DOUBLE_FOUR_FINISH.md) for double-angle.

The [quadratic envelopes and sparse rows](../../../docs/quantitative-density.md) cover all classical, W and beta candidates by $O(X/\sqrt{\log X})$ integers, and all nine product rows by $O(\sqrt X\log(2X))$. The census has no double-angle acceptance rule. Either theta construction, [notch or band](THETA_FRAME.md), requires $e\le s$ at its scale $s$. At a fixed $s$, the inequalities
$$
1\le e\le s,\qquad 1\le f-e\le\sqrt X/s
$$
give at most $\sqrt X$ such counts. Sum this through $X^{1/4}$ and use $\sum_{s>X^{1/4}}X/s^2$ for the rest. All theta acceptances together number $O(X^{3/4})$. This proves the symmetric difference estimate in (2).

## 2. Ford's estimates and the upper bounds

Let $H(x,y,z)$ count integers up to $x$ having a divisor in $(y,z]$, and $H^*$ the squarefree ones. We use [Kevin Ford, *The distribution of integers with a divisor in a given interval*, Annals of Mathematics 168 (2008), pp. 371–372](https://doi.org/10.4007/annals.2008.168.367), [author's PDF](https://www.ford126.web.illinois.edu/wwwpapers/hxyz.pdf#page=5). Theorem 1(v), with $u=\log(z/y)/\log y$, gives
$$
H(x,y,z)\asymp x\,u^\delta\big(\log(2/u)\big)^{-3/2}
\qquad(100\le y\le\sqrt x,\ 2y\le z\le\min(y^2,x),\ x>10^5).
$$
For fixed $c>1$, Corollary 2 gives $H(x,y,cy)\asymp_c x/A(X)$ whenever $\log y$ and $\log(x/y)$ are both comparable to $\log X$. Corollary 1 compares the normalized counts $H/x$ for two triples when $\log y,\log(x/z),\log(z/y)$ are pairwise comparable across the triples and the interval lengths are at least one. Theorem 3 gives
$$
H^*(x,y,z)-H^*((1-\lambda)x,y,z)\asymp\lambda H(x,y,z)
$$
for fixed $0<\lambda<1$, sufficiently large $y\le\sqrt x$, and $y+Ky^{1/5}\log y\le z\le x$ for an absolute $K$. All applications of Theorem 3 have $z/y$ bounded away from one.

For $5\le t\le X^{1/5}$ put $Y=X/t^2$. Discard $b=dr\le Y^{3/4}$ at a cost $O(Y^{3/4})$. In each remaining shell $B/2<b\le B$ with $B=Y/2^j$ and $j\ge0$, (1) implies
$$
\sqrt{B/(4t)}<d\le\sqrt B .
$$
Use $x=B$ and the displayed endpoints for $y,z$. Then $B\ge X^{9/20}$, $4t\le\sqrt B$ for large $X$, $\log y\asymp\log X$ and $u\asymp u_t$. Thus the shell contributes $O(BF_X(t))$. Summing proves the first upper bound in (3) since $F_X(t)\gg 1/A(X)$.

For the tail sum this estimate over $2^jT<t\le2^{j+1}T$, retaining $t\le X^{1/5}$. Here $u_t/u_T\le j+2$ and
$$
\frac{\log(2/u_T)}{\log(2/u_t)}
 =1+\frac{\log(u_t/u_T)}{\log(2/u_t)}
 \le 1+\frac{\log(j+2)}{\log 10}.
$$
The factor $2^{-j}$ from summing $1/t^2$ dominates these losses. Larger $t$ contribute $O(X^{4/5})$ trivially. This fits the stated bound since $F_X(T)\gg1$ for $T\ge X^{1/10}$ and $F_X(T)\gg1/A(X)$ otherwise. Together with (1) and the symmetric difference estimate this proves the upper bound in (2).

## 3. Odd squarefree coefficients

Keep $Y=X/t^2$, fix large distinct odd primes $P,Q$ with $P/(2Q)$ close to 1, and put $x=Y/(PQ)$. The prime number theorem allows such a pair beyond any fixed bound. We choose the constants before letting $X$ grow.

For $144\le t\le X^{1/5}$ take
$$
\lambda=\tfrac12,\qquad y=2\sqrt{x/t},\qquad z=\sqrt x/3 .
$$
Here $z/y=\sqrt t/6\ge2$ and $\log(z/y)\asymp\log t$. Also $y\le\sqrt x$, $\log y\asymp\log X$ and $z\le y^2$ since $x\ge X^{3/5}/(PQ)$. Theorems 1 and 3 give $\gg x F_X(t)$ squarefree $n\in(x/2,x]$ with a factorization $n=ab$, $y<a\le z$. Each such witness has
$$
9/2<b/a=n/a^2<t/4 .
$$

For $5\le t<144$ use instead any fixed open interval $J\subseteq(4,5)$ and choose $c\in J$. Set $y=\sqrt{x/c}$ and $z=(1+\eta)y$ for a small fixed $\eta>0$. Choose $\eta,\lambda>0$ small enough that $[(1-\lambda)c/(1+\eta)^2,c]$ lies inside $J$. Corollary 2 and Theorem 3 give $\gg_J x/A(X)$ squarefree $n\in((1-\lambda)x,x]$ with $n=ab$, $y<a\le z$ and $b/a$ in this closed interval. This is the desired order for bounded $t$. The same argument gives the extra fixed-interval conclusion for each fixed $t\ge144$.

For either choice, discard $n$ divisible by $p=P$ or $Q$. For each $p$ their number is at most
$$
H(x/p,y,z)+H(x/p,y/p,z/p)\ll H(x,y,z)/p .
$$
Indeed $p$ divides one of the two factors. Corollary 1 applies to each term since division by a fixed prime changes the relevant logarithms by bounded additive shifts or leaves them unchanged. More precisely the ratios of corresponding logarithms are between $1/2$ and $2$ for all sufficiently large $X$ depending on the fixed primes, uniformly in $t$. Thus the comparison constant can be chosen independently of the primes. Take $P,Q$ sufficiently large so the deletion costs less than half the lower bound.

Choose one factorization for each retained $n$. Make two odd factors $d,r$ as follows.
$$
(d,r)=
\begin{cases}
(a,b)&n\text{ odd},\\
(Pa/2,Qb)&a\text{ even},\\
(Qa,Pb/2)&b\text{ even}.
\end{cases}
$$
Squarefreeness and the deletion make $dr$ odd and squarefree. The product is either $n$ or $PQn/2$, so $dr\le Y$ and the map to products has multiplicity at most two. The ratio changes by a factor in $\{1,P/(2Q),2Q/P\}$. Choosing $P/(2Q)$ sufficiently close to one places $\rho=r/d$ in $(4,t/2)$ for the wide intervals and in $J$ for the fixed intervals. Consequently $e=(r-d)/2$ and $f=(r+d)/2$ are positive coprime integers, since a common divisor divides $r$ and $d$.

For $4<\rho<5$, the theta test holds since $\lceil(\rho+1)/2\rceil=3$ and $t(\rho-1)/(\rho+1)>3$. The double-angle test also holds, including at five. For the wide intervals, $t\ge144$ gives
$$
\left\lfloor t\frac{\rho-1}{\rho+1}\right\rfloor
 > 3t/5-1 > t/4+1/2 > (\rho+1)/2 ,
$$
and the double-angle condition follows from $3<\rho<2t-1$. Thus both rows pass. We have $\gg YF_X(t)$ distinct integers $N=t^2dr$ at each scale, taking a single fixed $J$ for the bounded scales in the uniform assertion.

## 4. Removing all competing acceptances

For the three quadratic-character envelopes of Section 1, membership is unchanged on multiplying by a square, since each restriction concerns the parity of a prime valuation. Apply [Lemma 4.1](../../../docs/quantitative-density.md) at **$Y$** to discard $O(Y/\sqrt{\log Y})$ possible coefficients $dr$, uniformly negligible because $\log Y\asymp\log X$ and $\delta<1/2$. The extra classical forms $3m^2,6m^2$ and all nine product families cost $O(\sqrt X\log(2X))$ even on the full interval $[1,X]$.

It remains to check every other factorization in the theta row. Since $dr$ is squarefree, any scale $s$ with $s^2\mid N$ divides $t$, even if $t$ shares primes with $dr$. By Section 1 each $s$ contributes at most $\sqrt X$ positive counts. Thus all such deletions together number at most
$$
\sqrt X\,\tau(t)\ll \sqrt X\,t^{1/4}\le X^{11/20},
$$
where $\tau(t)$ counts divisors. The elementary bound follows from $j+1\le p^{j/4}$ for $p\ge16$ and a constant times $p^{j/4}$ for each smaller prime and all $j\ge0$. These losses are $o(YF_X(t))$ since $Y\ge X^{3/5}$. This proves the lower bound for $R_t(X)$ with the stated restrictions, and $t=5$ gives the lower bound in (2).

Finally, the retained sets for $T<t\le2T$ are disjoint. The largest integer $s$ with $s^2\mid N$ is exactly $t$. Summing their lower bounds and using $F_X(t)\ge F_X(T)$ proves the tail estimate. $\square$

**Consequence for constructions.** A tiling theorem at any single fixed $t\ge5$ for every sufficiently large coprime pair in one open interval of ratios inside $(4,5)$, allowing either of the two rows, would give actual tile counts of order $X/A(X)$ by Section 3 and the [known upper bound](../../../docs/quantitative-density.md). The arithmetic argument does not supply that geometric theorem.
