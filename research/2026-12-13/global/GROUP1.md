# Two uniform reductions for rational tiles

These deductions use the source theorems indicated below. They concern unrestricted congruent pieces, allowing reflections and T-junctions. The order of the quantifiers matters. The first theorem preserves the original tile, whereas the second permits another tile at the same count. Both are manuscript arguments for review.

## 1. The alpha scales form one final interval

Fix integers $0<e<f$ with $\gcd(e,f)=1$. Put
$a=ef$, $b=f^2-e^2$, $c=f^2$ and $Q=b+c$. Let $A_g$ be the isosceles triangle with legs $gbc$ and base $gbQ$. We use the tile $(a,b,c)$ and positive integer scales $g$. Write $\Theta_n$ for the isosceles triangle with legs $nbf$ and base $nbe$.

**Theorem.** There is a positive integer $s_A(e,f)$ such that the admissible scales for $A_g$ are exactly $g\ge s_A(e,f)$. In fact every tiling extends without moving any old tile. If $s_\Theta$ is the least realizable theta scale, then

$$
1\le s_A\le\left\lceil\frac{s_\Theta}{f}\right\rceil
\le\left\lceil\frac{t_0}{f}\right\rceil,
$$

where $t_0$ is the [notch seed bound](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/752005605ca4e607d2a08f57bdc2445dd5558dbb/paper/erdos634_v6_main.tex#L381-L431). Its formula is

$$
h=\lceil e/(f-e)\rceil,\quad j=\lceil he/b\rceil,\quad
t_0=fj+\max(\lceil fh/e\rceil,h+\lceil eh/f\rceil).
$$

**Geometric input.** Bonfioli's [unit theta step](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/752005605ca4e607d2a08f57bdc2445dd5558dbb/lean/Erdos634/Draft/ThetaUnitCore.lean#L1-L22) supplies a tiled trapezoid between nested $\Theta_n$ and $\Theta_{n+1}$, homothetic about either base vertex, when $(f-e)n\ge e$. The two outer trapezoids in that construction are independent of how, or whether, the inner triangle tiles. Their counts are $(f+G)^2-G^2$ and $G^2-(G-e)^2$ with $G=(f-e)n$. This geometric form is important. A mere implication between the two existence statements would not suffice. The [base word inequality](../../2026-11-19/next/norm91/RESULT.md) implies $(f-e)n\ge e$ whenever $\Theta_n$ tiles, so the theta spectrum is itself an interval.

**Proof.** Take the base $AB$ and apex $C$ of $A_g$, and put $P$ on $AB$ with $AP=gb^2$ and $PB=gbc$. The identity $CP^2=AC^2-AP\cdot PB=g^2 b^2 a^2$ gives the familiar [two pieces](../../../docs/eventual-rational-families.md). Triangle $ACP$ is a copy of the tile at scale $gb$. Triangle $BCP$ is $\Theta_{gf}$, with **$C$ a base vertex**. This proves existence whenever $gf\ge s_\Theta$.

For the converse shape of the spectrum, start with any tiled $A_g$. Dilate the *outline* about $C$ by $(g+1)/g$, writing $A',B',P'$ for the images. The segment $PP'$ divides the added region into the following two parts.

* On the $A$ side the outer and inner copies of the model tile are nested at the same corner at integer scales $(g+1)b$ and $gb$. The usual triangular grid on the larger tile contains the smaller triangle as a union of whole cells. Use just the outer cells.
* On the $B$ side the two theta triangles have common base vertex $C$. Apply $f$ successive unit collars at $n=gf,\ldots,(g+1)f-1$. Indeed $(f-e)n\ge f>e$.

These parts have disjoint interiors and cover precisely the added region. Their counts sum to $(2g+1)(b^2+bf^2)=(2g+1)bQ$. There is no requirement that $CP$ be a seam in the given tiling. This proves the assertion.

**Consequence.** For $e\le f/2$ one has $h=j=1$ and $t_0\le2f$, so only $g=1$ can be undecided for that fixed alpha target. More generally the lower-scale search can use binary search with a certified decision procedure. The inequality for $s_A$ can be strict. The project [280-tile construction](https://github.com/DenisUkranian/erdos-634-tilings/tree/a837eb58e837132734342a53b889aade5cad723b/research/2026-11-19/positive280) has $(e,f,g)=(2,3,2)$, whereas [the theta threshold is seven](../../2026-11-19/next/theta6/SPECTRA.md).

## 2. A split prime forces a uniform scale bound for both norm rows

Let $D=2$ (W) or $D=3$ (beta). Assume a positive integer $d$ has a representation $d=Dy^2-x^2$ by integers. No primitivity is required. Let $p\mid d$ be an odd prime with $p\nmid D$ for which $D$ is a quadratic residue modulo $p$.

**Theorem.** For every integer $M\ge 3p$, the count $dM^2$ is realizable. The same conclusion holds from the sharper two inequalities below, even at smaller $M$.

The input is the [construction window](../../2026-11-19/next/global/NORM_ROTATION.md) from Bonfioli's Theorem W and Paliy's endpoint cases. A representation with $y>0$ and

$$
\frac1M\le\frac{x}{y}\le 1-\frac1{M-1}
$$

suffices. Dividing both coordinates by their gcd increases the available scale by that factor.

**Proof.** Work in $R=\mathbb Z[\sqrt D]$, with conjugation denoted by a bar. This ring is norm-Euclidean for both values of $D$, since rounding the two coordinates of a quotient gives absolute remainder norm at most $D/4<1$ relative to the divisor. As $D$ has two distinct roots modulo $p$, the quotient $R/pR$ is a product of two fields of order $p$. The two prime ideals above $p$ are distinct and principal, generated by $\pi,\bar\pi$ of absolute norm $p$ (the absolute norm is the index by the multiplication determinant).

Put $z=x+y\sqrt D>0$ after choosing $y>0$. Since $z\bar z=-d$, we can choose the prime above $p$ so that $\pi\mid z$. Then $z'=z\bar\pi/\pi$ is integral and again has norm $-d$. Change its sign if necessary to make it positive. Thus we have two representations whose positive ratio is a norm-one element of the field with exact denominator $p$. Indeed the principal fractional ideal of the ratio is $(\bar\pi)/(\pi)$, so multiplying by any ring unit cannot make the ratio integral.

Write

$$
H=\operatorname{arctanh}(1/\sqrt D),\qquad
\varepsilon=e^{2H}=\frac{D+1+2\sqrt D}{D-1}.
$$

This is an integral norm-one unit. For either representation $w$ the coordinate $s=\log(w/\sqrt d)$ satisfies $x_w/y_w=\sqrt D\tanh s$. Multiplication by powers of $\varepsilon$ and replacement by $-\bar w$ fold the coordinate into $[0,H]$. On the circle of length $2H$, write $\delta\in[0,H]$ for the distance between the original coordinates. By taking the ratio in the suitable order and multiplying by a power of $\varepsilon$ we obtain

$$
e^\delta=(X+Y\sqrt D)/p,\qquad X^2-DY^2=p^2,\qquad X>DY>0.
$$

Indeed the denominator rules out $\delta=0$, and $X=DY$ would give $D(D-1)Y^2=p^2$, impossible for $D=2,3$. The integers $X,Y$ can be found from the split prime alone by this normalization, independent of $d$.

Let $M\ge3$, $L=(D-1)(M-1)+1$, and define

$$
A=\operatorname{arctanh}(1/(\sqrt D M)),\qquad
B=\operatorname{arctanh}(\sqrt D/L).
$$

Failing the construction window puts a coordinate at distance strictly less than $A$ from $0$ or strictly less than $B$ from $H$ on this circle, by the subtraction identity for the hyperbolic tangent. Here $B\ge A$. If both representations fail at the same endpoint, $\delta<2B$. If they fail at different endpoints, $H-\delta<A+B$. Hence the following two tests together suffice, by monotonicity of the hyperbolic tangent.

$$
\boxed{Y(L^2+D)\ge 2LX,\qquad
(X-DY)(ML+1)\ge (L+DM)(X-Y).}
$$

For a uniform bound note that $X\le p\sqrt{D/(D-1)}$, and $X-Y\le p$ by squaring $X\le p+Y$ (use $Y\le p/\sqrt{D(D-1)}$). Hence

$$
\tanh\delta\ge\sqrt{D-1}/p,\qquad
\tanh(H-\delta)\ge1/(\sqrt D p).
$$

In comparison, $\tanh(2B)\le 2\sqrt D/M$ and $\tanh(A+B)=(L+DM)/(\sqrt D(ML+1))\le3/(\sqrt D M)$ for $D=2,3$. Thus $M\ge3p$ suffices, as claimed.

**Examples.** With $D=2,p=7$ one gets $(X,Y)=(9,4)$, and the exact two tests pass for $M\ge15$. With $D=3,p=13$ one gets $(14,3)$ and they pass for $M\ge6$. The half-widths $A,B$ decrease as $M$ increases. These conclusions apply to every represented coefficient divisible by the specified prime. They do not assert that an arbitrarily prescribed tile at that coefficient works.

**Consequence for a search.** A residual W or beta count $dM^2$ can be discarded as already positive whenever a split prime factor $p$ of $d$ satisfies both tests. In particular, every split prime of the coefficient of an unresolved representation must exceed $M/3$. This step uses a second tile at the same count and does not require adding a collar to the original beta target.

### An exact all-branch sector with one prescribed split prime

Suppose $N\equiv14\pmod{16}$, $\gcd(N,15)=1$, and write $N=dM^2$ with $d$ squarefree. Assume **at least one** of $17,47,113$ divides $d$. Then

$$
N\text{ occurs}\quad\Longleftrightarrow\quad
M>1\ \text{and no prime }q\equiv3,5\pmod8\text{ divides }d.
$$

The [W-only reduction and norm test](../../2026-11-19/next/global/NORM_ROTATION.md) give necessity, using the scale-one exclusion. Conversely the inert-prime condition gives $d=2y^2-x^2$. As $M$ is odd and coprime to $15$, $M>1$ implies $M\ge7$. The tests of Section 2 pass at $M=7$ for all three primes. The rows $(p,X,Y)$ are $(17,19,6)$, $(47,51,14)$ and $(113,129,44)$. This proves sufficiency. The result is separate from the earlier $7\cdot31$ criterion, which allows $M=5$.

### Optional even multipliers independent of the coefficient

For every represented $d$, the count $dK^2$ is realizable at $K=68$ for W and $K=52$ for beta. These supplement the earlier odd multipliers $77$ and $65$. To see this, fold $r=x/y$ into $[0,1]$ as above. For $r$ outside the construction window at $K$, use $(|Xx-DYy|,Xy-Yx)$ instead, of coefficient $dp^2$ and residual scale $4=K/p$. The transformed ratio is $|Xr-DY|/(X-Yr)$. The signed fraction is increasing and of constant sign on each of the two outside intervals. Here are its absolute endpoint values in order at $0,1/K,(K-2)/(K-1),1$.

| $D$ | $(p,X,Y)$ | Left interval | Right interval |
| --- | --- | --- | --- |
| $2$ | $(17,19,6)$ | $12/19,797/1286$ | $450/877,7/13$ |
| $3$ | $(13,14,3)$ | $9/14,454/725$ | $241/564,5/11$ |

All are in $[1/4,2/3]$, proving the claim by the same construction window.

[Exact arithmetic checks](group1_check.py) verify the displayed ratios, the rotation tests and finite sample identities. They do not establish the geometric inputs or replace the proofs for arbitrary parameters.
