# Single-relation rigidity for the scale-two beta triangle

Use the [block notation and identities](DEFORMATION.md), with $M=2$, $f>2$. Each imbalanced block has a nonzero integer pair $(h,k)$ in the relation basis
$$
fa=ec,\qquad fb=d(a+c),\qquad d=f-e.
$$

**Theorem.** If all the imbalanced blocks use rational multiples of a single relation, that relation must be one of the two displayed basis relations. In particular no fixed mixture of them can account for all internal differences, no matter how many blocks there are. If $3e^2>2f^2$, only the second basis relation is possible in this single-relation case.

Take $r=e/f>1/3$ using the [beta band](../global/EXTERNAL.md#a-necessary-band-for-beta) and the exclusion of $(1,3)$ at scale two by [Bonfioli, Proposition 7.2](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/README.md#L200-L201). We also use two facts of Bonfioli. [The base has at least $f$ edges $c$](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/README.md#L142-L144), and [at least one leg has at least $f$ edges $c$](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/TApexStruct1.lean#L164-L180). Reflect the board so this is the $+$ leg.

## 1. Possible slopes

If all $k=0$ we already have the first basis relation. In this case (1) of the block note requires $H_2=-2+k_+\ne0$, since $k_+\in\{0,1\}$. A block at exponent two with $h\ne0$ has length at least $fr$. Its vertical component is at least $fr\sin\alpha=fr^2\sin\gamma$, exceeding the target altitude $2fb\sin\gamma$ when $3e^2>2f^2$. This proves the last clause in that case.

Otherwise suppose $h=(1+z)k$ on every block for some fixed rational $z$. The left side of the direction identity is
$$
(z-s)\sum K_j x^j,\qquad s=-x-x^{-1}.
$$
The integer coefficients $K_j$ are multiples of the reduced denominator of $z$. The coefficient of highest degree on the right is the leading coefficient of $\sum K_j x^j$, since $z-s=z+x+x^{-1}$. The chosen leg has $2f-eh_+-dk_+\ge f$. If $k_+=1$ the leading coefficient is one, at degree four. Otherwise $k_+=0$ and $0\le h_+\le2$ since $3e>f$. The leading coefficient is $h_+$ at degree three if $h_+>0$, and $-2$ at degree two if $h_+=0$. Hence $2z$ is integral, and for a nonintegral $z$ we have $k_+=0$ and $h_+\in\{0,2\}$.

## 2. Specializing at a common root

At $s=z$, every whole-bank difference vanishes. For $z\notin\{-2,-1,0,1,2\}$ choose a root $x$ of $x+x^{-1}=-z$. Use direction vectors $E_j=(x^j,x^{-j})$ in a two-dimensional vector space over $\mathbb C$. This works also for $|z|>2$. The direction identity for a tile holds coordinatewise. As in Section 3 of the block note, assign positions at every subdivision point by cumulative deformed lengths in its bank. All common endpoints agree and every face closes, so these positions integrate on the disk and signed areas add. Here signed area uses the bilinear determinant, without complex conjugation.

All tile double areas equal $z(1-z^2)(x^{-1}-x)$ from the two vectors $zE_0,(1-z^2)E_1$. Rotations act by determinant-one diagonal matrices, and the exchange of coordinates for reflected tiles is accompanied by reversal of their boundary. Since $x^3\ne x^{-3}$, closure of the exterior with its base parallel to $E_0$ forces equal leg lengths $L=L_+=L_-$. Its double area from the consecutive legs is $L^2(x^6-x^{-6})$. Division and factorization therefore give
$$
4f^2(3-r^2)=L^2(3-z^2),\qquad
L=f\big[2+(z-r)(h_+-(1+z)k_+)\big].
$$
This excludes $|z|>2$ immediately. For $z=\pm2$ take the first-order specialization of Section 3 of the block note, at $x=\exp(it)$ or $x=-\exp(it)$ respectively. In both cases $s=z+O(t^2)$, the signed tile area is $3t+O(t^2)$, and the target area is $-3L^2t+O(t^2)$. Thus both endpoints are impossible.

For $z=\pm1/2,\pm3/2$ we have $k_+=0$. If $h_+=0$, then $z=\pm r$, impossible since $f>2$. If $h_+=2$, the area equation after removing the impossible root $r=z$ gives
$$
r=\frac{z^3+2z^2-2z-6}{z^2-4}.
$$
The values in increasing order of $z$ are $15/14,37/30,17/10,9/14$. Only the last lies between zero and one. There $K_2=2$ by the leading coefficient and every nonzero pair is a multiple of $(5,2)$. At least one block at exponent two would have length at least $fr(3+2r)$ by its $a$ count difference. This exceeds $2fb/r$ at $r=9/14$, contradicting the altitude bound.

## 3. The remaining three degeneracies

We have $4e-eh_0-dk_0\ge f$ by the base run and $k_0\ge-1$, so $h_0-k_0\le4$. At $z=0$ take $x=i$ in (1). The real part requires $h_0-k_0=6$, impossible.

At $z=1$ take $x^3=1$, $x\ne1$. This requires
$$
h_0-2k_0=4+\sum_{\sigma=\pm1}(h_\sigma-2k_\sigma).
$$
Each leg term is at least $-1$, since $k_\sigma=0$ or $1$ and the latter forces $h_\sigma\ge1$. If $r<1/2$, then $k_0\ge0$ and the base run gives $h_0-2k_0\le4-1/r<2$, impossible. Equality $r=1/2$ is excluded by $f>2$.

For $r>1/2$ compare coefficients from degree four down in (1) with $H_j=2K_j$. In order they give $K_3=k_+$, $K_2=h_+-2k_+$, $K_1=-2-h_++2k_+\le-1$. A nonzero pair $(2k,k)$ at exponent one has $|C|=(f+e)|k|$. This needs length at least $f+e>2fb$ for $r>1/2$, impossible by the altitude bound.

Only $z=-1$ is left. This is exactly $h=0$, the second basis relation. In that case (1) further requires $h_0+h_++h_-=4$ by taking $x=\exp(i\pi/3)$.

The argument excludes every other one-dimensional rational space of internal differences. It leaves the two stated possibilities and the case in which the internal relations span both dimensions.
