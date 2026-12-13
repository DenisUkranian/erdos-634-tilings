# A global exceptional set for W and beta

Take $D=2$ for W or $D=3$ for beta. Call $n>0$ represented if $n=Dy^2-x^2$ for integers $x,y$. Call it balanced if there is such a representation with $y>0$ and

$$
\frac13\le\frac{x}{y}\le\frac12.
$$

No primitivity condition is imposed. The following estimate allows the squarefree part to vary over the entire range.

**Theorem.** For every $\varepsilon>0$ the number of represented but unbalanced integers $n\le X$ is

$$
O_\varepsilon\left(\frac{X}{(\log X)^{1-\varepsilon}}\right).
$$

Every balanced $n$ gives a tiling count $nM^2$ for **every** integer $M\ge3$. Consequently the same exceptional-set bound holds for the union of all counts $N\le X$ with a W or beta arithmetic representation at scale at least three but without a tiling from this construction. This estimate counts distinct integers. A prescribed representation need not work.

**Geometric step.** Divide $x,y$ by their gcd $g$ to get $e,f$. Use the scale $Mg$ in the [construction window](../../2026-11-19/next/global/NORM_ROTATION.md). Indeed $Mg\,e\ge f$ and $(Mg-1)(f-e)\ge f$. The count is unchanged.

## 1. Angles of the representations

Put $H=\operatorname{arctanh}(1/\sqrt D)$ and work in $R=\mathbb Z[\sqrt D]$. The ring is norm-Euclidean by rounding both coordinates, as in [the split-prime argument](GROUP1.md). For $0\ne z\in R$ define

$$
s(z)=\tfrac12\log|z/\bar z|,\qquad
\theta(z)=\pi s(z)/H\pmod{2\pi}.
$$

Both coordinates are additive under multiplication. For norm $-n$, choose $z=x+y\sqrt D>0$. Then $y>0$ and $x/y=\sqrt D\tanh s(z)$. The norm-one unit $\exp(2H)$ shifts $s$ by $2H$. Thus an angle in the fixed open arc corresponding to $1/3<x/y<1/2$ gives a balanced representation by a unit shift.

For each split rational prime $p\mid n$, select a factor $\pi_p$ of $z$ generating one of the primes above $p$. We can independently replace one copy of each $\pi_p$ by $\bar\pi_p$. The absolute prime norm is $p$ and the signed norm does not change under conjugation. Giving the two choices equal probability defines a measure $\mu$ on angles with

$$
|\widehat\mu(j)|=\prod_{p\mid n,\ p\ \mathrm{split}}
|\cos(j\theta(\pi_p))|.
$$

The absolute value is independent of the generator and of which prime above $p$ was used. Indeed all units change $\theta$ by a multiple of $\pi$. The smallest positive unit greater than one is $1+\sqrt2=\exp(H)$ for $D=2$ and $2+\sqrt3=\exp(2H)$ for $D=3$. To see minimality, a positive unit greater than one has positive integral coordinates in the basis $1,\sqrt D$ by its conjugate. For $D=3$ norm $-1$ is impossible modulo three. Division by powers of the smallest unit gives all the units up to sign.

If $n$ is unbalanced, the measure misses the arc. Center the Fejér kernel $K_L(t)=L^{-1}|\sum_{j=0}^{L-1}\exp(ijt)|^2$ at its midpoint. Choose a fixed $L$ so large that $K_L<1/2$ outside the arc, using $K_L(t)\le1/(L\sin^2(t/2))$. Its constant coefficient is one and all other coefficients have absolute value at most one. Integrating yields $|\widehat\mu(j)|\ge1/(4L)$ for some $1\le j<L$.

## 2. The prime estimate

For fixed positive integer $k$ we need only the upper bound

$$
\sum_{\substack{p\le Y\\p\ \mathrm{split}}}\frac{\cos(2k\theta(\pi_p))}{p}
\le C_k. \tag{1}
$$

The function $\chi_k((z))=\exp(2ik\theta(z))$ is a well-defined multiplicative character on nonzero integral ideals since $R$ is principal and the unit factor disappears. The sum of this character over ideals of norm at most $Y$ is $O_k(\sqrt Y)$.

Indeed, in the two real embeddings select generators with first coordinate positive and $0\le s<H_0$, with $H_0=H$ for $D=2$ and $H_0=2H$ for $D=3$. This selects one per ideal. On the two sectors the embedding coordinates are

$$
(u,v)=(r e^s,\ \pm r e^{-s}),\qquad 0<r\le\sqrt Y .
$$

The Jacobian has absolute value $2r$. The integral vanishes by integration in $s$. Use fundamental parallelograms of the fixed embedding lattice to compare with the lattice sum. The boundary has length $O(\sqrt Y)$ and consists of a bounded number of smooth arcs, so the cells meeting it give error $O(\sqrt Y)$. Away from a fixed neighborhood of the origin the weight has gradient $O_k(1/r)$ in the sector. In a dyadic shell $R_0\le r<2R_0$ there are $O(R_0^2)$ cells for $R_0\ge1$, giving error $O_k(R_0)$. Summation proves the bound. The same argument with weight one gives $O(Y)$ ideals.

For real $\sigma>1$, sum $\chi_k(\mathfrak a)/\operatorname{Nm}(\mathfrak a)^\sigma$ over all nonzero integral ideals. Partial summation gives a bounded sum as $\sigma\downarrow1$. Its absolutely convergent Euler product is nonzero for $\sigma>1$. Taking the logarithm of the absolute value gives an **upper** bound for

$$
2\sum_{p\ \mathrm{split}}\frac{\cos(2k\theta(\pi_p))}{p^\sigma}.
$$

The two primes over a split prime have conjugate character values. Inert prime ideals have norm $p^2$, ramified primes are finite in number and higher powers contribute $O(1)$. No lower bound for the Euler product near one is required. For $k=0$ the same argument gives an upper bound $\log(1/(\sigma-1))+O(1)$, using the count of ideals.

Take $\sigma=1+1/\log Y$. Replacing the weighted prime sum by the sum up to $Y$ with weight $1/p$ costs $O(1)$ in absolute value. For $p\le Y$ use $(\sigma-1)\sum_{p\le Y}(\log p)/p=O(1)$. For $p>Y$ use $\sum_{p>Y}p^{-\sigma}=O(1)$ by partial summation from Chebyshev's bound $\pi(t)\ll t/\log t$. This proves (1) and the corresponding upper bound $\frac12\log\log Y+O(1)$ for the split prime harmonic sum.

## 3. Counting all missing integers

Fix $1\le j<L$ and a positive integer $l$. Define a multiplicative weight $w$ with $w(1)=1$ and

* $w(p)=|\cos(j\theta(\pi_p))|^{2l}$ at split primes,
* $w(p)=0$ at inert primes and $w(p)=1$ at ramified primes,
* $w(p^a)=1$ for every $a\ge2$.

Represented integers have even valuations at inert primes. Thus for every unbalanced represented $n$ at least one of the $L-1$ weights is at least $(4L)^{-2l}$. Ignoring repeated prime factors in the product can only increase the weight.

The cosine expansion of $\cos^{2l}t$ has nonnegative coefficients on $\cos(2kt)$, with constant term $b_l=4^{-l}\binom{2l}{l}$. Hence (1) gives

$$
\sum_{p\le Y}w(p)/p\le(b_l/2)\log\log Y+O_{j,l}(1).
$$

The elementary mean bound we use is
$$
\sum_{n\le Y} w(n)\ll \frac{Y}{\log Y}
\exp\left(\sum_{p\le Y} w(p)/p\right).
$$
To prove it, expand $\log n$ over exact prime powers $p^a\parallel n$. With $0\le w\le1$, multiplicativity and $\sum_{p^a\le t}a\log p\ll t$ give
$\sum_{n\le Y}w(n)\log n\ll Y\sum_{m\le Y}w(m)/m$.
The displayed prime-power estimate follows from Chebyshev's bound for $a=1$ and summation over $2\le a\le\log_2 t$. Bound the last harmonic sum by its Euler product. For $n\le\sqrt Y$ use the trivial bound $\sqrt Y$ on the sum of weights. Above it $\log n\ge(\log Y)/2$.

Choose $l$ so that $b_l/2<\varepsilon$. Summing over the bounded set of frequencies proves the theorem. To pass to $N=nM^2$, sum the estimate for $n\le X/M^2$ over $3\le M\le X^{1/4}$. The logarithm is at least $(\log X)/2$ and $\sum M^{-2}$ converges. For larger $M$ the trivial sum is $O(X^{3/4})$.

## 4. What remains at the level of counts

The [nine product rows](../../../docs/quantitative-density.md#5-the-nine-sparse-rows) have only $O(\sqrt X\log(2X))$ candidate counts in total. The [W scale-two classification](../../2026-11-19/continuation/RESULTS.md) leaves just the realized count 28. At scale one W and beta are excluded. The other two quadratic rows are theta and double-angle.

Consequently, after removing classical counts and explicit constructions, **all but $O_\varepsilon(X/(\log X)^{1-\varepsilon})$ of the remaining arithmetic candidates** up to $X$ lie in the union of just two tests.

1. Beta at scale two, with the necessary [lower band](EXTERNAL.md#a-necessary-band-for-beta) and [upper exclusion](../beta2/BAND.md), including its [height refinement](../beta2/HEIGHT_BOUND.md).
2. Theta or double-angle at a shared coefficient, including the restrictions at [three](DOUBLE_THREE.md), [four](DOUBLE_FOUR_FINISH.md) and [five](DOUBLE_FIVE_BAND.md) and the [combined threshold](EXTERNAL.md#a-single-threshold-for-two-different-tile-families).

Here the candidate set uses the scale and boundary exclusions above. This conclusion bounds the size of the complement of the two tests in the residual set. It does not bound the residual set itself by that error term. The exceptional counts, including possible unit-scale product rows, still matter for a complete classification.
