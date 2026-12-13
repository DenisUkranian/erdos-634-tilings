# Isolating one primitive pair at scale five

Write $\mathcal R_6$ for the residual set of [the census](census.py) through the beta quartic test, and $\mathcal R_5$ for the residual set after [the new scale-five bound](DOUBLE_FIVE_CUT.md). The subscripts refer to the two upper endpoints for the ratio $\rho=(f+e)/(f-e)$. Let
$$
 \delta=1-\frac{1+\log\log 2}{\log2},\qquad
 A(X)=(\log X)^\delta(\log\log X)^{3/2}.
$$

**Theorem.** Every nonempty fixed open interval $J\subset(7/3,6)$ contains the unique surviving ratio of $\asymp_J X/A(X)$ distinct integers $N\le X$ in $\mathcal R_6$. We can require $N=25n$ with $n$ odd and squarefree, just one surviving primitive pair at scale five, no other scale and no other family besides theta or double-angle. Consequently
$$
 \#\big((\mathcal R_6\setminus\mathcal R_5)\cap[1,X]\big)
 \asymp \#(\mathcal R_5\cap[1,X])\asymp X/A(X).
$$

Here is the meaning of uniqueness on the four open ranges. The entries record the rows left by the tests on the isolated integers, without any assertion of tileability.

| $\rho$ | Before | After |
|---|---|---|
| $(7/3,3)$ | theta | theta |
| $(3,4)$ | double-angle | double-angle |
| $(4,5)$ | both | both |
| $(5,6)$ | double-angle | neither |

Thus, for instance, excluding double-angle on any fixed open subinterval of $(3,4)$ would exclude another set of this order. A construction in either row on a fixed open subinterval of $(4,5)$ would give this order of *actual* counts. The argument distinguishes a unique candidate pair from a unique geometric tiling.

## 1. An isolated divisor sum

Let $Y=X/25$, $\sigma=\log 10$. Call $h\mid a$ isolated if no other divisor lies in $[h/10,10h]$, and let $I(a;\sigma)$ count these divisors. We use [Ford, *The distribution of integers with a divisor in a given interval*, equation (5.5), p. 395](https://www.ford126.web.illinois.edu/wwwpapers/hxyz.pdf#page=29) with $g=1$, $\alpha=1/10$, $y=Y$, $\eta=\sigma$ and $u=\eta/\log Y$. His range $1/100\le\eta\le 2^{-20M-1/\alpha}\log y$ holds for sufficiently large $Y$, with $M$ fixed. This gives
$$
 \sum_{\substack{a\le Y^{1/10},\ a\ {\rm squarefree}\\P^-(a)>10}}
 \frac{I(a;\sigma)}{a}
 \gg \frac{u^{\delta-2}}{(-\log u)^{3/2}}
 \asymp \frac{(\log Y)^2}{A(Y)}. \tag{1}
$$
Here $P^-$ denotes the least prime factor. Isolation is preserved by $h\mapsto a/h$.

## 2. Two large primes

Fix $\rho_0\in J$. Choose small fixed open intervals around $\sqrt{3/(4\rho_0)}$ and $\sqrt{3\rho_0/4}$ such that for all $x,y$ in the respective intervals,
$$
 1/2<xy<1,\qquad y/x\in J .
$$
For each $a$ in (1) and isolated $h\mid a$, put $l=a/h$. Choose distinct primes $p,q$ so that
$$
 x=\frac{hp}{\sqrt Y},\qquad y=\frac{lq}{\sqrt Y}
$$
belong to the respective intervals. Both prime ranges start at $\gg_J Y^{2/5}$. The prime number theorem on fixed proportional intervals gives $\gg_J Y/(a\log^2Y)$ ordered pairs uniformly, even after deleting the diagonal. Put $d=hp$, $r=lq$, $n=dr=apq$. This is odd and squarefree with $Y/2<n<Y$. Hence $e=(r-d)/2$, $f=(r+d)/2$ are coprime positive integers.

Any factor of $n$ in $[\sqrt{n/6},\sqrt{6n}]$ contains exactly one of $p,q$ since $a\le Y^{1/10}$ and $pq\gg Y^{9/10}$. This interval contains $d,r$, and any two numbers in it are within a factor six. For a factor containing $p$, divide it and $d$ by $p$. Isolation forces equality. For $q$ use isolation of $l$ in the same way. Therefore $d,r$ are the only factors in this interval. In particular the smaller factor of every admissible pair for the old scale-five interval must be $d$. The two primes above $Y^{1/10}$ are recovered from $n$ and their order is determined by $d,r$. This proves injectivity, including when $a$ has several isolated divisors.

Summing via (1) yields $\gg_J Y/A(Y)$ distinct products. The square divisors of $N=25n$ are exactly 1 and 25. Scale one cannot contribute in the two rows. As in [the divisor argument, Section 4](DIVISOR.md#4-removing-all-competing-acceptances), the classical, W, beta and nine product families together remove $O(X/\sqrt{\log X}+\sqrt X\log(2X))$ integers. The two theta constructions at scale five cost $O(\sqrt X)$ more. These losses are negligible. The row entries in the table follow from the floor and ceiling test in [Section 1](DIVISOR.md#1-an-interval-of-ratios) and the strict inequality $f<2e$ for double-angle.

The upper bound is the same fixed-ratio divisor bound as in [Section 2](DIVISOR.md), with upper endpoint six. Taking $J$ inside $(5,6)$ gives the claimed loss. Taking it inside $(4,5)$ gives the surviving lower bound. $\square$
