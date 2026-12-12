# Finitely many F2 and F3 exceptions in each square class

Fix a positive squarefree integer $d$ and write the tile count as $N=dm^2$.
The multiplier $m$ can have arbitrary prime support. The following results
concern the number of multipliers up to $X$, with $d$ fixed throughout.

* **F2 and F3.** For each of these rows, only finitely many primitive
  coefficient records in the square class can fail the unit staircase.
  Only finitely many pairs of a primitive record and a residual scale can
  fail the constructions. The assertion includes both F3 orientations.
* **All families.** The arithmetic test in Section 3 below and actual
  existence disagree for at most $O_{d,\varepsilon}(X^\varepsilon)$
  multipliers $m\le X$, for every $\varepsilon>0$. The same estimate
  holds for the gap between that test and the listed positive constructions.

The first assertion strengthens the [earlier F3 estimate][oct7], which
allowed $O_d(X^{1/3}(1+\log X)^{r_d/2})$ disagreements for odd multipliers.
The second gives a rate for the [all-family density result][oct9].
The argument uses Siegel's approximation theorem. It supplies neither a
computable cutoff for the exceptions nor constants uniform in $d$.
The earlier effective density argument has a separate advantage in that
respect. These results leave the classification of individual integers open.

## 1. The approximation step

Let $F$ be a squarefree polynomial over $\mathbb Q$ of degree three or
four with a real root. Consider rational points of
$$
d y^2=F(x),\qquad H(x)=\max(|i|,j)\quad(x=i/j\text{ in lowest terms},\ j>0).
$$
For any fixed real algebraic $\lambda$ and any $\eta>0$, only finitely
many such points satisfy
$$
0<|x-\lambda|\le H(x)^{-\eta}. \tag{1}
$$
A constant factor on the right is harmless, by decreasing $\eta$.

Here are details of the external input. We use J. H. Silverman,
*The Arithmetic of Elliptic Curves*, 2nd ed., [Chapter IX, Proposition 2.2
and Theorem 3.1 (Siegel), especially p. 276][silverman]. For a nonconstant
even function $f$ on an elliptic curve over a number field, and a fixed
point $Q$ defined over that field, the logarithm of the local distance
to $Q$, divided by the absolute logarithmic height of $f$, tends to zero
as that height tends to infinity along field-rational points.

Choose a real root $r$ of $F$. The substitution
$Z=1/(x-r)$, $Y=yZ^2$ gives
$dY^2=Z^4F(r+1/Z)$, a cubic in $Z$ with distinct roots. Indeed the leading
coefficient is $F'(r)\ne0$ and the other roots of $F$ supply distinct
nonzero roots, with an additional simple root zero when $\deg F=3$.
On its smooth completion take the point at infinity as origin. The
function $f=x=r+1/Z$ is even under $Y\mapsto-Y$.

An infinite sequence in (1) has a subsequence with $H(x)\to\infty$
and tending to a real point $Q$ above $\lambda$ on the smooth curve.
Enlarge the number field to contain $r$ and the coordinates of $Q$,
using this real embedding. At $Q$ the function $x-\lambda$ has vanishing
order $e=1$ or $2$. Local distance is comparable to $|x-\lambda|^{1/e}$
near $Q$, including at a branch point. Since $h_f=\log H(x)$ on these
points, (1) contradicts Siegel's limit. This proves the approximation step.

We will also use a standard counting consequence. The number of these
points with $H(x)\le B$ is $O_{F,d}((1+\log B)^{C_{F,d}})$ for some finite
constant $C_{F,d}$. In fact $h(Z)\le\log B+O_F(1)$ by the substitution.
After a fixed linear change to Weierstrass form, the canonical height
is bounded by a constant multiple of $1+\log B$. Mordell–Weil over the
fixed number field and positive definiteness of the canonical height on
the free part give the bound by counting lattice points in a ball of
radius $O_{F,d}(\sqrt{1+\log B})$. See [Silverman, Chapter VIII, §§4 and
9][silverman]. No computation of the rank is required.

## 2. The staircase misses finitely many records per class

Order the two legs of a primitive plus-norm tile so $a>b$. Take
$u,v,g$ as in [the scale construction](F2.md) and set $x=v/u$.
The three primitive coefficients $D$ are
$(a+2b)(2a+b)$, $3(a+b)(a+2b)$ and $3(a+b)(2a+b)$.
With
$$
P=1+4x+x^2,\qquad Q=2+2x-x^2,\qquad R=1+2x,
$$
they equal $u^4F(x)/g^2$ with $F=PQ,3RP,3RQ$, respectively.
The two quadratics have simple real roots. A common root would annul
$P+Q=3R$, whereas $P(-1/2)=-3/4$ and $Q(-1/2)=3/4$.
Thus all three polynomials satisfy Section 1.

Integral residual scale $h$ means $Dh^2=dm^2$, hence $D=ds^2$ and
$m=sh$ for an integer $s$ by squarefreeness. This gives the rational
point $y=gs/u^2$ of $dy^2=F(x)$. Failure of the [unit staircase][unit]
requires $u>2v^2$ even in its exceptional residue class. Therefore
$$
0<x=\frac vu<\frac1{\sqrt{2u}},\qquad H(x)=u.
$$
Apply (1) at $\lambda=0$. Each reduced ratio fixes the primitive
parameters, so only finitely many triples fail. All integral dilations of
a successful unit construction work by subdivision. Each exceptional
triple has every scale $h\ge3$ available by [the construction](F2.md).
Even the older, tile-dependent finite tails would suffice for finiteness.

**Consequence for actual counts.** In the [sector][isolated] where
$d\equiv14\pmod{16}$ has a prime divisor $p\equiv3,5\pmod8$ and $m$
is odd, only F3 can occur. The same holds by a [separate proof for
$d=38$][class38] and odd $m$. In either sector, apart from finitely many
multipliers for each $d$, existence is equivalent to the test
$$
\exists s\mid m:\quad ds^2=3(a+b)(a+2b),\qquad
a,b>0,\quad\gcd(a,b)=1,\quad a^2+ab+b^2\text{ a square}.
$$
For each $s$ this is a finite factorization test. Whenever $s<m$ the
residual scale is odd and at least three, so existence already follows
without an exception. The possible failures of the test's converse are
confined to divisibility-minimal odd coefficient multipliers.

## 3. A subpower bound across all thirteen rows

Use the [square-class tests][tail] $C_0(d),C_W(d),C_B(d)$ and let
$\mathcal P(D)$ denote the occurrence of $D$ as one of the nine product
coefficients in that reference. Define the following purely arithmetic
test for $m$.

1. Accept if $d$ is odd, $m$ is even, or $C_0(d),C_W(d),C_B(d)$
   includes a true condition.
2. Otherwise accept exactly when $\mathcal P(ds^2)$ holds for some $s\mid m$.

The [classification and saturation argument][oct9] proves necessity.
In step 1 the known constructions cover all sufficiently large $m$
in the indicated set. In particular the theta coefficient $4d$ covers
the even multipliers for even $d$ beyond a fixed threshold.
Consider step 2. The [nine quartic parametrizations][nine] give, for
each primitive witness, a rational point of Section 1 with $x=i/j$
in lowest terms, $H(x)=j$. In the notation of that reference one has
$g^2D=j^4 F(i/j)$, where $g=1$ or $3$ and $y=gs/j^2$.
All nine forms have four distinct projective roots, including a root
at infinity for the cubics. Each ratio determines its primitive witness
within the row. For clarity the polynomials are given here.

| Row | $F(x)$ |
| --- | --- |
| Alpha, other scalene | $(1-x^2)(2-x^2)$, $(2-x^2)(3-x^2)$ |
| E60, E120 | $(1-x^2)(2x+1)$, $(1-x^2)(2x-1)$ |
| F1, I120 | $(2x-1)x(2-x)$, $(2x-1)(-x^2+4x-1)$ |
| F2, F3, F4 | $UV$, $3UW$, $VW$ with $U=-x^2+4x-1$, $V=-2x^2+2x+1$, $W=x(2-x)$ |

Here the norm parametrization is $x=(c-a)/b$, distinct from Section 2.
For witnesses with $s\le X$, the denominator $j$ is polynomially bounded
in $X$ with $d$ fixed. Indeed for norm rows both $a,b\le D$, and $j\le b$.
For the first two rows $j=f$ and $f^2\le D$ with the parameters of
[Group 1](GROUP1.md). The counting bound in Section 1 therefore leaves
only $O_d((1+\log X)^{C_d})$ primitive witnesses in total.

For each of the seven norm rows, the [Harries–Zhang transfers and
equilateral constructions][tail] supply every residual scale at least
$3(\lfloor\max(a,b)/\min(a,b)\rfloor+2)$. With $\sigma=1$ for plus
and $-1$ for minus, the ratio $a/b=(1-x^2)/(2x-\sigma)$ ranges over
$\sigma/2<x<1$. It or its reciprocal can grow large only at the two
endpoints. By (1) the reciprocal distance to either endpoint is
$O_{d,\eta}(j^\eta)$ for every $\eta>0$, including finitely many small
witnesses in the constant. Hence the number of residual scales below
the sufficient bound is $O_{d,\eta}(j^\eta)$ per witness.

The other scalene row is constructive at every scale. In the alpha row
write $x=e/f$, $j=f$. By (1) both $1/x$ and $1/(1-x)$ are
$O_d(f^{1/4})$. In the [notch formula](GROUP1.md) put
$n=\lceil e/(f-e)\rceil$. Then $n=O_d(f^{1/4})$ and
$n e/(f^2-e^2)=O_d(f^{-1/2})$. Thus for all sufficiently large $f$ the
first summand of $t_0$ equals $f$, and the second is $O_d(f^{1/2})$.
Every residual alpha scale at least two then works. The finitely many
smaller $f$ each have a finite sufficient bound.

Since $j\le dX^2$ throughout, taking $\eta=\varepsilon/4$ and absorbing
the fixed power of $1+\log X$ proves the claimed
$O_{d,\varepsilon}(X^\varepsilon)$ bound. The argument counts possible
disagreements generously, even if another representation already gives
a construction. All geometric inputs retain their stated hypotheses.
The exception sets may change with $d$.

[silverman]: https://www.math.ens.psl.eu/~obenoist/refs/Silverman.pdf
[oct7]: ../../final-synthesis-oct7/F3_FIXED_CLASS_DENSITY.md
[oct9]: ../../updates-2026-10-10/expanded/erdos634_effective_density_2026-10-09/effective-density/PROOF.md
[unit]: ../../2026-11-20/semiprimes/staircase/SHARP_STAIRCASE.md
[isolated]: ../../../docs/f3-global-overlap.md
[class38]: ../../../docs/infinite-minimal-multipliers.md
[tail]: ../../../docs/square-class-tails.md
[nine]: ../../../docs/fixed-prime-support.md
