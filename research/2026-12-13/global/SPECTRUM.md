# Three terms for actual tile counts congruent to 2 modulo 4

Count **distinct** positive integers $N\le X$ admitting a dissection of some triangle into $N$ congruent triangles. Allow arbitrary T-junctions and reflections. Write $S(X)$ for this count, $S_2(X)$ for its restriction to $N\equiv2\bmod4$, and $Y(X)$ for the number accepted by [the census](census.py) through its quartic exclusion. The refined scale-five exclusion leaves the accepted counts unchanged. For Theorem 3 use the same upper endpoint at scale five in both the residual set and its divisor test. The proofs use the geometric classification and the results listed in [the global reduction](README.md), including the external inputs. They are manuscript arguments.

[A refinement](GAPS.md) identifies a fourth term for the accepted counts and isolates the remaining W question at that precision for the actual counts.

## Statements

Write $L=\log X$, $E=X/L^{1-\varepsilon}$ for any fixed $0<\varepsilon<1/8$, and $Z=\zeta(2)=\pi^2/6$. The seven constants $c_I$ are given below. Define
$$
P_X(h,k)=X\left[
\frac{h c_A+k(c_W+c_B)}{L^{1/2}}
-\frac{k(c_{AW}+c_{AB}+c_{WB})}{L^{3/4}}
+\frac{k c_{AWB}}{L^{7/8}}\right].
$$
Write $P_X^{(2)}$ for the same expression with constants from the even column of the table.

**Theorem 1.** The actual spectrum on a full residue class satisfies
$$
\boxed{S_2(X)=P_X^{(2)}(3Z/4,3Z/4-1)+O_\varepsilon(E).} \tag{1}
$$
All three terms are independent of the unresolved small-scale tiling questions.

**Theorem 2.** For the full spectrum define two disjoint sets.

* $\mathcal T$ consists of integers realized by theta or double-angle at any scale $t\ge5$.
* $\mathcal J$ consists of $4d$ with $d$ squarefree, $d$ not a sum of two squares, and a beta tiling at scale two with coefficient $d$.

For a set of positive integers write its counting function using the same letter with argument $X$. Then
$$
\boxed{\begin{aligned}
Y(X)&=P_X(Z,Z-5/4)+O_\varepsilon(E),\\
S(X)&=\mathcal T(X)+\mathcal J(X)+P_X(Z,Z-5/4)+O_\varepsilon(E).
\end{aligned}} \tag{2}
$$
The same three terms count the actual spectrum **outside** the two sets. The first line supplies a lower bound on the full spectrum up to an error $O_\varepsilon(E)$. The unknown functions $\mathcal T(X)$ and $\mathcal J(X)$ in the second line concern actual tilings.

**Theorem 3.** For the residual set $\mathcal R$ and explicit divisor test $\mathcal D$ of [the divisor theorem](DIVISOR.md),
$$
\boxed{\mathcal R(X)=\mathcal D(X)+
\frac X4\left(\frac{c_B}{L^{1/2}}-\frac{c_{AB}}{L^{3/4}}\right)+O_\varepsilon(E).} \tag{3}
$$
The correction counts the possible extra scale-two beta cases up to the stated error. It bounds $\mathcal J(X)$ from above up to that error.

## 1. Prime conditions and constants

Write $N=dm^2$ with $d$ squarefree. Use these three properties of $d$.

* $A$ means $d$ is a sum of two squares, allowing zero.
* $W$ means $d=2y^2-x^2$ with integral $x,y$.
* $B$ means $d=3y^2-x^2$ with integral $x,y$.

For each intersection $I$ the allowed prime residues modulo 24 outside 2 and 3 form a subgroup $H_I$. Weights account for 2, 3 and the norm sign. The last column also requires $2\mid d$.

| $I$ | $H_I$ | weight $w_I$ | weight $w_I^{(2)}$ |
|---|---|---:|---:|
| $A$ | $1,5,13,17$ | $3/2$ | $1/2$ |
| $W$ | $1,7,17,23$ | $3/2$ | $1/2$ |
| $B$ | $1,11,13,23$ | $1$ | $1/3$ |
| $AW$ | $1,17$ | $3/2$ | $1/2$ |
| $AB$ | $1,13$ | $1/2$ | $1/2$ |
| $WB$ | $1,23$ | $3/4$ | $1/4$ |
| $AWB$ | $1$ | $1/2$ | $1/2$ |

Put $\alpha=|H_I|/8$. Our constants are
$$
K(H_I)=\frac1{\Gamma(\alpha)}
\lim_{s\downarrow1}(s-1)^\alpha
\prod_{p\bmod24\in H_I}(1+p^{-s}),\qquad
c_I=w_I K(H_I),\quad c_I^{(2)}=w_I^{(2)} K(H_I).
$$

For $A$ use the sum of two squares theorem. For $D=2,3$, the rings $\mathbb Z[\sqrt D]$ are [norm-Euclidean](GROUP1.md). Inert primes have even valuation in every absolute norm. Each split or ramified prime has a generator of absolute norm $p$. The split residues follow by quadratic reciprocity. At $D=2$ only 2 ramifies and $1+\sqrt2$ reverses the sign. At $D=3$ the primes 2 and 3 ramify, and any norm of absolute value $p\ne3$ must be $1\bmod3$ since the signed norm is a square modulo three. The generator $\sqrt3$ has norm $-3$ and no unit has norm $-1$. Thus $B$ requires an **odd** total number of prime factors equal to 3 or congruent to $2\bmod3$, including 2. If $-dq^2$ is a norm for $q\ne0$, then $-d$ is one by the same reasoning. Inert valuations are even and even powers of any prime preserve the sign character.

For $B$ and $WB$ exactly half the allowed prime classes outside 2 and 3 have negative sign. The sign restriction therefore contributes a factor $1/2$ in the main term, as proved below. For $AB$ and $AWB$, 3 is forbidden and all allowed large primes have positive sign. Exactly the factor 2 must occur among 2 and 3. These rules give the weights by summing $1/r$ for allowed $r\mid6$ and including the factor $1/2$ where applicable.

**Analytic input.** For the squarefree indicator on primes in $H_I$, extended multiplicatively and zero on higher prime powers, the prime average is $\alpha$ with arbitrary logarithmic saving by the prime number theorem in fixed progressions. For the additional sign-weighted function in rows $B,WB$ it is zero. Both functions have absolute value at most one. Apply [Granville and Koukoulopoulos, Theorem 1, (1.5)](https://doi.org/10.1007/s11139-018-0119-3) with $k=1$ and $A=5/2$ in their notation. The unsigned partial sum through $x$ equals
$$
K(H_I)x(\log x)^{\alpha-1}+O(x(\log x)^{\alpha-2}).
$$
The signed sum is $O(x(\log x)^{-5/2})$ since $1/\Gamma$ vanishes at nonpositive integers. Project to negative sign by taking half the difference of unsigned and signed counts, including the sign of $r\mid6$. Replacing $x$ by $x/r$ gives precisely the constants in the table.

For computation let $H^\perp$ denote the characters modulo 24 equal to one on $H$. All are real. The following expression uses an absolutely convergent correction product.
$$
K(H)=\frac{1}{\Gamma(\alpha)}
\left(\frac13\prod_{\substack{\chi\in H^\perp\\\chi\ne\chi_0}}
L(1,\chi)\right)^\alpha
\prod_{p>3}(1-p^{-2})^{(1+\mathbf1_{p\bmod24\in H})/2}.
$$
Indeed $|H^\perp|=1/\alpha$. On a prime outside $H$ and coprime to 6 the characters have equally many values of each sign. On a prime in $H$ they are all one. Multiplying the local factors gives the expression, with residue $1/3$ for the principal character. All constants are positive.

## 2. The arithmetic set counted by the three terms

Define $\mathcal C$ by
$$
A(d)\quad\text{or}\quad
[m\ge3\ \text{and}\ (W(d)\ \text{or}\ B(d))].
$$
Each $N$ has exactly one pair $d,m$. At fixed $m$ apply inclusion-exclusion to $d\le X/m^2$. For $m\le X^{1/4}$ replacing $\log(X/m^2)$ by $L$ costs $O(X(\log m)/(m^2L^{3/2}))$ for each term by the mean value theorem. The errors of Section 1 also sum to $O(X/L^{3/2})$. For greater $m$ both the actual count and the extrapolated main terms cost $O(X^{3/4})$ by summing $X/m^2$. The coefficient of $A$ uses $\sum m^{-2}=Z$, and every other term uses $Z-5/4$ because $m=1,2$ are absent.

For $N\equiv2\bmod4$ one must have $d$ even and $m$ odd, and these conditions suffice. The two sums are now $3Z/4$ and $3Z/4-1$. This proves the proposed expansions for $\mathcal C$ and its restriction.

## 3. Transfer to tilings

The [balanced norm theorem](NORM_COUNTS.md) makes all but $O_\varepsilon(E)$ integers of $\mathcal C$ into explicit positive cases. Indeed $A$ is classical. With $m\ge3$, a representation of $d=Dy^2-x^2$ with $1/3\le x/y\le1/2$ satisfies the construction inequalities. Squarefreeness gives primitivity. The exceptional bound at $X/m^2$ sums as in Section 2. The balanced construction is included in the census boundary stage.

Conversely the [classification](README.md#the-reduction-for-every-count) leaves only these possibilities beyond $\mathcal C$.

* The extra classical families and nine product rows contribute $O(\sqrt X\log(2X))$ by the [sparse-row estimate](../../../docs/quantitative-density.md).
* In W and beta the scale divides $m$ and cannot be one. The norm condition descends to $d$ by Section 1. Thus a count outside $\mathcal C$ has $m=2$ and scale two. In W the boundary conditions $2e\ge f$ and $2(f-e)\ge f$ leave only $(e,f)=(1,2)$, giving 28. In beta we obtain $\mathcal J$. The census accepts no further beta case at this scale since its two sufficient conditions are $2\ge f$ or both $2e\ge f$ and $f-e\ge f$.
* For theta and double-angle [the divisor theorem](DIVISOR.md) leaves just 48 below scale five, and at most $O(X^{3/4})$ integers from the two explicit theta constructions at all scales. Higher actual occurrences belong to $\mathcal T$.

This proves the $Y$ formula. Neither $\mathcal T$ nor $\mathcal J$ can meet $N\equiv2\bmod4$. Indeed a square times a difference of two squares cannot be 2 modulo 4, and $4d$ is divisible by four. This proves (1). Also $\mathcal T$ and $\mathcal J$ are disjoint because only the former requires some $t^2\mid N$ with $t\ge5$, which is impossible when $m=2$. The set $\mathcal J$ is disjoint from $\mathcal C$ by definition. It remains to control overlap with $\mathcal T$.

## 4. The overlap saves a second square root of a logarithm

We claim
$$
\#(\mathcal C\cap\mathcal D\cap[1,X])\ll X/\log X. \tag{4}
$$
For one of $A,W,B$, ignore its sign requirement and retain the condition of even valuations at inert primes. Each such envelope has $O(V/\sqrt{\log V})$ members through $V\ge3$ by [the quadratic-character estimate](../../../docs/quantitative-density.md). In the divisor test write $N=t^2pq$ with $p=f-e$, $q=f+e$ and $1<q/p\le2t$. The gcd of $p,q$ divides 2 by primitivity, and 2 is ramified in all three fields. Thus $p$ and $q$ must **separately** satisfy the same envelope.

Discard $t>L$ using $\sum_{t>L} X/t^2\ll X/L$. For each $5\le t\le L$ the products $pq\le X^{1/2}$ give at most $X^{1/2}$ distinct integers. For the rest use dyadic shells $V/2<pq\le V$ starting at $V=X/t^2$. We have $\sqrt{V/(4t)}<p\le\sqrt V$. Divide this range into $O(1+\log t)$ intervals $U/2<p\le U$. Then $q\le2V/U$, and the logarithms of both upper endpoints are comparable to $L$. The number of possible pairs in each interval is
$$
\ll \frac U{\sqrt L}\cdot\frac{2V}{U\sqrt L}\ll V/L.
$$
Sum the shells geometrically and use $\sum_{t\ge5}(1+\log t)/t^2<\infty$ to get (4). Since $\mathcal T\subseteq\mathcal D$, this finishes (2).

## 5. Residual counts

Put $\mathcal J_0=\{4d:d\ \text{squarefree},\ B(d),\ \neg A(d)\}$. Then
$$
\#\left(\left[\mathcal R\mathbin{\triangle}
(\mathcal D\cup\mathcal J_0)\right]\cap[1,X]\right)
\ll_\varepsilon E.
$$

Every member of $\mathcal D$ passes one of the two isosceles tests. Its deletion by a positive test costs $O(X/L)$ in total by (4) and the bounds on the sparse rows and theta constructions. Indeed $m\ge5$ here, so every positive W or beta count here belongs to $\mathcal C$.

For $\mathcal J_0$, the balanced norm theorem gives a coprime pair $1/3\le e/f\le1/2$ except for $O_\varepsilon(E)$ integers. It passes every beta exclusion at scale two in [the stated census](census.py). Indeed $3e\ge f$, $2(f^2-e^2)\ge3f^2/2\ge f(f+1)$, and $3e<2f$, with $5000e+1219\le2500f+1219<3353f$ as well as $50000e+11250<33547f$ for $f\ge2$. The only possible acceptances cost $O(\sqrt X\log(2X))$ by Section 3. Conversely, a residual outside the two sets either has a sparse representation or is in the exceptional part of $\mathcal C$, by the same list of necessary cases. Finally the two sets are disjoint by the square scale. Counting $\mathcal J_0$ from the $B$ and $AB$ rows at $X/4$ proves (3). $\square$

## Numerical checks

Run [spectrum_check.py](spectrum_check.py) with standard Python. It verifies the seven weight pairs and independently compares all three prime conditions with direct representations of every squarefree integer through 30,000. The finite search for $D=2,3$ suffices by [folding](GROUP1.md) to $0\le x\le y$, whence $(D-1)y^2\le d$. For illustration, truncating the $L$-series and prime products at 1,200,000 gives these approximate coefficients. The formulas above define the constants exactly.

| Counting function | $X/L^{1/2}$ | $X/L^{3/4}$ | $X/L^{7/8}$ |
|---|---:|---:|---:|
| $S_2(X)$ | 0.24463 | −0.05261 | 0.01193 |
| $Y(X)$ | 1.03582 | −0.19416 | 0.02016 |
| $\mathcal R(X)-\mathcal D(X)$ | 0.06716 | −0.02297 | 0 |
