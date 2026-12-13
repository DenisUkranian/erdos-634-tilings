# Four times a prime in Erdős problem 634

**Research note · 13 December 2026**
Companion to the [quartic bound](QUARTIC.md). All geometric conclusions use its inputs, including the classification. This is a mathematical draft. The computational comparison at the end checks the arithmetic only.

The [general count](../global/GAPS.md) also treats composite coefficients with multiple representations.

## Result

Take a rational prime $p$. For the question whether some triangle admits $4p$ congruent triangular pieces, the [filters](../global/census.py) give the following partition.

| Status | Condition |
|---|---|
| YES | $p\equiv1\bmod4$ or $p\in\{2,3,7,11\}$ |
| Residual | $p\equiv11\bmod12$, $p>11$ and the unique pair $p=3f^2-e^2$, $0<e<f$, satisfies $3e>f$ and $4e^4-11e^2f^2+4f^4>f(2f^2-e^2)$ |
| NO | All other primes |

A residual count is equivalent to a single beta tiling problem at scale two. Some individual cases may have been resolved by tests outside this census.

Put
$$
 \rho=\sqrt{(11-\sqrt{57})/8},\quad R=\log(2+\sqrt3),\qquad
 C(a,b)=\frac{\operatorname{artanh}(b/\sqrt3)-\operatorname{artanh}(a/\sqrt3)}{2R}.
$$
Among all primes the three rows have relative densities
$$
 1/2,\quad C(1/3,\rho)=0.07752323297\ldots,\quad
 1/2-C(1/3,\rho)=0.42247676702\ldots .
$$
In particular the upper relative density of primes $p$ giving actual tilings of size $4p$ is at most $0.57752323298$. This does not assert existence of the density of actual tilings.

**Effect of the final geometric step.** Let $E(Y)$ count primes $p\le Y$ for which $4p$ was residual immediately after the [two-thirds test](TWO_THIRDS.md) and is excluded by the quartic test. Then
$$
\boxed{E(Y)\sim C(\rho,2/3)\frac{Y}{\log Y},\qquad
 C(\rho,2/3)=0.00255492919\ldots.}
$$
This counts distinct integers losing their last representation. With an integer cutoff $4p\le X$ substitute $Y=X/4$. In particular there are infinitely many such integers. No priority claim is intended.

## 1. Why exactly one problem remains at each residual integer

We recall the [November reduction, §5](https://github.com/DenisUkranian/erdos-634-tilings/blob/14903a470c53996ed6ead9be9283673a75ad92af/research/2026-11-19/continuation/RESULTS.md) and [coefficient tables](https://github.com/DenisUkranian/erdos-634-tilings/blob/14903a470c53996ed6ead9be9283673a75ad92af/research/uniform-reduction/PROOF.md). For $p>3$ with $p\equiv3\bmod4$ there is no classical construction. The possible scales are 1 and 2. Scale one is excluded in W, beta, theta and double-angle by the imported scale-one results. None of the nine product coefficients is $4\bmod8$. At scale two the coefficient must be prime. The products of two nontrivial factors are impossible. A parameter 1 in the norm rows would require a square $x^2\pm x+1$ with $x>1$, impossible between consecutive squares. The degenerate equilateral case is classical.

In theta and double-angle, $f-e=1$ and $e=(p-1)/2\ge2$. Their boundary inequalities fail. In W the only possibility is $(1,2)$, giving 28. In beta we need $p=3f^2-e^2$. An odd such prime larger than 3 is $3\bmod4$ and $2\bmod3$, hence $11\bmod12$. The known pair $(1,2)$ gives 44. The primes 2 and 3 give 8 and 12.

For every $p\equiv11\bmod12$ there is exactly one folded pair $0<e<f$. Indeed 3 is a quadratic residue modulo $p$. The ring $\mathbb Z[\sqrt3]$ is norm-Euclidean by [rounding](https://github.com/DenisUkranian/erdos-634-tilings/blob/14903a470c53996ed6ead9be9283673a75ad92af/research/2026-12-13/global/GROUP1.md), so a prime ideal above $p$ has a generator of absolute norm $p$. The norm must be negative since a norm is a square modulo 3. Choose the first real embedding positive. Multiplication by $2+\sqrt3$ adds $R$ to $\log(\alpha/\sqrt p)$ for a generator $\alpha$. Negative conjugation negates that logarithm. Reduce it to $[0,R/2]$. The resulting generator $e+f\sqrt3$ has $f>0$ and $e/f=\sqrt3\tanh(\log(\alpha/\sqrt p))\in[0,1]$, since $\tanh(R/2)=1/\sqrt3$. The endpoints would give 3 or 2 times a square, impossible here. Two such pairs would satisfy $p\mid(eF-Ef)(eF+Ef)$ with $eF+Ef<2fF<p$, so the ratios, and hence the pairs, coincide.

The band test forces $3e\ge f$ and equality would give the nonprime 26. The new inequality forces $e/f<\rho<2/3$. Conversely, under the stated residual conditions and apart from 44, one has $f\ge5$ by inspection and all earlier exclusions pass. Indeed $9(f(f-1)-2e^2)\ge f^2-f-2>0$ follows from $3e\le2f-1$. This also implies the apex and height inequalities. The signed bounds hold by the same integer margin $e\le(2f-1)/3$. There is no beta acceptance in this range. This proves the partition.

## 2. Counting the folded pairs

Use [Mitsui's prime number theorem as stated by W. Kai, Theorem 1.2.1](https://arxiv.org/pdf/2209.11816). Work in the two real embeddings of $\mathbb Q(\sqrt3)$, changing the sign of the second coordinate, so $x=e+f\sqrt3$, $y=f\sqrt3-e$. The class number is one, the roots of unity are $\pm1$, and the regulator is $R$. Indeed no unit has norm $-1$ by reduction modulo 3, and the least positive unit exceeding one is $2+\sqrt3$ by the Pell equation.

Use modulus $(2)$ and sum over its invertible classes. In a bounded convex open region of size $O(\sqrt Y)$ the sum of the logarithms of absolute norms of prime elements coprime to 2 is its area times $1/(2R)$ with error $O(Y\exp(-c\sqrt{\log Y}))$ for some $c>0$. This factor is $2/(2^2R)$ in the two real embeddings.

For any $0\le a<b\le1$ require $x,y>0$, $xy<Y$ and
$$
 \operatorname{artanh}(a/\sqrt3)<z=\tfrac12\log(x/y)
 <\operatorname{artanh}(b/\sqrt3).
$$
The last condition is a linear wedge. Intersect it with an open square of side $4\sqrt Y$ in the positive quadrant, which contains the whole region sought. Subtract its intersection with $y>Y/x$. Both sets are convex, so Mitsui applies by subtraction. The curve of equality contributes at most $O(\sqrt Y\log Y)$ by fixing the integer $f$ and solving for $e$. In coordinates $t=xy,z$ the absolute Jacobian is one, so the region has area $Y$ times the length of the interval of $z$.

A prime element over an inert prime would be an associate of a rational prime and have positive norm. Ramified primes contribute at most a bounded number of elements in the wedge. All remaining prime elements in the wedge have norm $-p$ and correspond one-to-one to the folded pairs above. Partial summation therefore counts the primes whose ratio lies in $(a,b)$ by
$$
 C(a,b)\operatorname{Li}(Y)+O_{a,b}(Y\exp(-c'\sqrt{\log Y}))
$$
for some $c'>0$. As a normalization check $C(0,1)=1/4$.

The previous cutoff was $e/f<2/3$. For $x=e/f<\rho$ the quartic removes a pair only if $f(4x^4-11x^2+4)\le2-x^2$. Write $\rho_+^2=(11+\sqrt{57})/8$. Factoring the polynomial gives
$$
4(\rho-x)(\rho+x)(\rho_+^2-x^2)\le 2/f.
$$
The second and third factors on the left are bounded below by positive constants. Thus only $O(1)$ additional integers $e$ per $f$ are affected below $\rho$. Since $f<\sqrt{Y/2}$ the resulting error $O(\sqrt Y)$ is negligible. This gives the stated relative densities and the asymptotic count of new exclusions.

## 3. Reproducible comparison

Run [four_prime.py](four_prime.py) with Python 3.10 or newer. It checks uniqueness and coverage of the folded pairs through $p=10^8$ and compares all $4p\le10^6$ with the full census at both stages. The larger cutoffs use the prime-specific partition above.

| Upper bound on $p$ | Primes | YES | NO | Residual | Removed at the quartic step |
|---:|---:|---:|---:|---:|---:|
| 250,000 | 22,044 | 11,000 | 9,344 | 1,700 | 59 |
| 1,000,000 | 78,498 | 39,179 | 33,233 | 6,086 | 209 |
| 10,000,000 | 664,579 | 332,184 | 280,823 | 51,572 | 1,742 |
| 100,000,000 | 5,761,455 | 2,880,508 | 2,434,644 | 446,303 | 14,824 |

The final column is included in NO. It counts distinct integers losing their last representation relative to the two-thirds test.
