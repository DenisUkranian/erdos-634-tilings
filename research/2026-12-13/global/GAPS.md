# A fourth term for the census and the effect of the quartic test

**Research manuscript · 13 December 2026**

This refines [the three-term count](SPECTRUM.md) and [the prime calculation](../beta2/FOUR_PRIME.md). The exact equivalents count outcomes of specified arithmetic tests. A separate bound concerns actual tilings.

## Results

Use natural logarithms. Put $L=\log\log X$ and
$$
 F_c(X)=\frac{X}{\log X}\,
 \frac{c^{1/4}}{2\sqrt\pi\,L^{3/4}}\exp(2\sqrt{cL}),\qquad
 T_D(x)=\frac{\operatorname{artanh}(x/\sqrt D)}{2\operatorname{artanh}(1/\sqrt D)}.
$$
Let $\rho=\sqrt{(11-\sqrt{57})/8}$ and set
$$
 G=2-6T_2(1/2)=0.7423075\ldots,\qquad
 g=1-2T_3(\rho)=0.3939518\ldots .
$$
All counts are of **distinct** positive integers up to $X$. Freeze [the census](census.py) at its quartic stage. Write $E$ for the integers which were residual after the two-thirds test and are now excluded. Write $U$ for the residual integers $9d$ with $d$ squarefree whose only surviving family is W. The only possible W scale there is three. A subscript 2 restricts to $N\equiv2\bmod 4$.

**Theorem 1.** We have
$$
 \boxed{E(X)\sim F_g(X)/8,\qquad U(X)\sim F_G(X)/12,\qquad
 U_2(X)\sim F_G(X)/36.} \tag{1}
$$
Thus the improvement in the beta bound ultimately excludes more integers than any fixed multiple of $X/\log X$.

Use the notation of [SPECTRUM](SPECTRUM.md). Write $P=P_X(Z,Z-5/4)$, $P_2=P_X^{(2)}(3Z/4,3Z/4-1)$ and
$$
 J_*=\tfrac X4(c_B(\log X)^{-1/2}-c_{AB}(\log X)^{-3/4}).
$$
Here $Y$ is the number accepted, $\mathcal R$ the residual set, $\mathcal D$ the explicit divisor test. Put $H=F_{0.65}(X)$.

**Theorem 2.** The same correction occurs with opposite signs in two counts.
$$
 \boxed{\begin{aligned}
 Y(X)&=P-U(X)+O(H),\\
 \mathcal R(X)&=\mathcal D(X)+J_*+U(X)+O(H),\\
 Y_2(X)&=P_2-U_2(X)+O(H),\qquad \mathcal R_2(X)=U_2(X)+O(H).
 \end{aligned}} \tag{2}
$$
In particular $P-Y(X)\sim\mathcal R(X)-\mathcal D(X)-J_*\sim F_G(X)/12$.

Let $V\subset U$ be the integers admitting **no** tiling. For the actual number $S$ of attainable integers, the two sets $\mathcal T,\mathcal J$ retain their meanings from SPECTRUM (theta or double-angle at scale at least five, and nonclassical squarefree beta coefficients at scale two).
$$
 \boxed{S(X)=\mathcal T(X)+\mathcal J(X)+P-V(X)+O(H),\qquad
 S_2(X)=P_2-V_2(X)+O(H).} \tag{3}
$$
A classification of W at scale three would decide $V$ on $U$. Formula (1) bounds the unknown correction in (3), without giving it a positive lower bound.

[A restriction at scale three](W_REMAINDER.md) rules out one class of W constructions throughout the undecided range. It does not determine $V$.

## 1. Angles and prime measures

Use the norm-Euclidean rings $\mathbb Z[\sqrt D]$ for $D=2,3$, as in [the norm count](NORM_COUNTS.md). Set $R=2\operatorname{artanh}(1/\sqrt D)$ and use the additive angle
$$
 t(z)=(2R)^{-1}\log|z/\bar z|\pmod 1.
$$
The positive norm-one fundamental unit is $\exp R$. For norm $-d$, the angles folded by conjugation to $[0,1/2]$ are exactly $T_D(e/f)$ for $d=Df^2-e^2$, $0\le e\le f$. Indeed shifting by units and changing overall sign makes the first embedding positive and the normalized logarithm lie in the indicated range. The endpoints give only bounded primitive coefficients.

For an unramified split rational prime $p$ choose a generator $\pi_p$ of a prime above it. For $D=2$ choose norm $+p$ using the norm-negative unit, which adds $1/2$ to the angle. For $D=3$ the sign is forced. Write $t_p=t(\pi_p)$. For fixed positive integer $q$ put
$$
 u(p^a)=\|2qa t_p\|,\qquad j(p^a)=\operatorname{nint}(2qa t_p)\bmod 2
$$
with distance to the nearest integer and nearest integer respectively. Conjugation preserves both. No split prime has rational angle, since then a power of $\pi_p/\bar\pi_p$ would be a unit, contrary to ideal factorization.

In a primitive representation every split prime power goes wholly to one side or the other. Inert primes are absent and ramified primes occur at most once. Thus all angles are obtained by independent signs on the $a t_p$, plus a fixed shift. For $D=2$, $d=2^i n$ with $n$ odd, the shift is $(1-i)/2$ using $\sqrt2$ and the negative unit. For $D=3$, $d=2^i3^j n$ with $(n,6)=1$, the ramified factors $1+\sqrt3,\sqrt3$ have negative norms and angles $1/2,0$. The shift is $i/2$ and the product of all norm signs must be negative. Here and below $i,j\in\{0,1\}$.

For $I\subset[0,1/2]$ an interval, the split primes with $u(p)\in I$ satisfy
$$
 \sum_{p\le y}\log p=|I|y+O(y\exp(-c\sqrt{\log y})). \tag{4}
$$
Prescribing $j(p)$ halves the main term. For $D=3$ prescribing also the norm sign halves it again. Errors are uniform in the interval for fixed $q$.

Indeed apply [Mitsui's theorem in Kai, Theorem 1.2.1](https://arxiv.org/pdf/2209.11816) as in [the two-embedding calculation](../beta2/FOUR_PRIME.md#2-counting-the-folded-pairs). With first embedding positive, fixed norm sign and $t$ in an interval $J$ in a single period, the area is $R|J|y$ by the change to absolute norm and angle. Use a box of side $O(\sqrt y)$ containing the truncated sector and subtract the portion above the hyperbola, a difference of convex regions after sign adjustment. Bound boundary points by $O(\sqrt y+1)$ using lattice spacing along the curves. Sum the invertible classes modulo $(24)$. The area factor is one over twice the regulator, which is $R/2$ for $D=2$ and $R$ for $D=3$. Inert elements contribute $O(\sqrt y\log y)$. Count each rational split prime twice for conjugate choices. The inverse image of $I$ has length $2|I|$ and the two nearest-integer parities have equal measure. This proves (4). It also gives a positive constant times $|I|y$ as a lower main term for primes $7\bmod24$ when $D=2$, using the invertible class $3+\sqrt2$. For $D=3$ negative sign gives $p\equiv11\bmod12$ outside 2 and 3.

## 2. When all choices miss an interval

Suppose every angle avoids $A=\pm(a,b)$ on the circle, $0<a<b<1/2$. Start from any one angle $t_0$. The angles are $t_0$ plus all subset sums of the switches $\alpha_p=\pm2a_p t_p$ for $p^{a_p}\parallel n$. For $q\ge1$ the largest gap outside $qA$ has length
$$
 G_q=\max(0,\max(m,1-m)-q(b-a)),\qquad m=\{q(a+b)\}. \tag{5}
$$
This follows by measuring the two spacings of the centers of the projected intervals. If $q(b-a)>1$ there is no gap.

**Finite reduction.** For some $q\le1/(b-a)$, after dropping a bounded number of switches, the rest have arbitrarily small fixed $u(p^{a_p})=\|q\alpha_p\|$ and sum at most $G_q$. The bound on the number dropped may depend on the chosen small radius. Also $t_0$ plus the subgroup of order $q$ must avoid the arcs shortened at each end by an arbitrarily small fixed amount.

Write $Q=\lfloor1/(b-a)\rfloor$. Outside small disjoint neighborhoods of all rationals of order at most $Q$, every rotation has a finite initial orbit with largest spacing less than $b-a$. This uses density for irrational rotations and the spacing of finite cyclic groups for rational ones. It remains true of the partial sums of any list of that length in a sufficiently small neighborhood. A finite subcover by compactness therefore bounds the number of switches outside the chosen neighborhoods.

Group nearby switches by rational center of order $r\le Q$. Drop groups of size less than $3r$. In each other group reserve the $r-1$ closest to its center. Their subset sums, combined across groups, approximate every element of the generated subgroup of order $q$ with error at most the sum $\Delta$ of the reserved distances. The order divides the least common multiple of $1,\ldots,Q$ and is one for no groups. Taking neighborhoods small enough forces $q\le Q$ by the spacing test, even after shortening by $\Delta$. For any subset sum of the unreserved switches, its translate by $t_0$ therefore avoids the projection of the shortened arcs after multiplication by $q$.

Starting from $qt_0$, first consider a chain adding just the positive signed small representatives of $q\alpha_p$, then a separate chain adding just the negative ones. Steps are too short to jump an entire forbidden interval, so both chains lie in the same lifted gap. The distance between endpoints is the sum of all remaining $u$, at most $G_q+2q\Delta$ by (5). Drop another $2(r-1)$ unused switches from each retained group. Each has distance from its center at least the largest reserved distance in that group, and its $u$ equals $q$ times this distance. This pays the entire error $2q\Delta$. This proof works uniformly for the small endpoint perturbations below since the values of $Q$ remain fixed.

Use $a=T_D(l),\ b=T_D(h)$. The [rational check](gap_check.py) verifies these comparisons.

| $D$ | $(l,h)$ | Largest gap | Order |
|---|---|---:|---:|
| 2 | $(1/3,1/2)$ | $G$ | 3 |
| 3 | $(1/3,1/2)$ | $<0.647$ | 3 |
| 2 | $(1/4,2/3)$ | $<0.420$ | 1 |
| 2 | $(1/3,2/3)$ | $<0.546$ | 2 |

In the first row all other orders give less than $0.65$. At $q=3$ there is a single gap, centered at zero, of length $G$.

For $E$ take $D=3$ and $(l,h)=(1/3,\rho)$, shortening each angular endpoint by $1/L$ inwards. Discard $d\le\sqrt X$. A row lost at the quartic stage gives $t_0\in[T_3(\rho)-O(X^{-1/4}),T_3(2/3)]$ by [factorization of the quartic](../beta2/FOUR_PRIME.md#2-counting-the-folded-pairs). Every representation avoids the shortened arcs, since a point inside passes all scale-two beta tests. Here $Q=6$. Even orders are impossible since $t_0+1/2$ is strictly inside the reflected arc. Order five fails by $t_0+2/5$. Order three has maximum gap below $0.19$ for large $X$. Order one has a gap of length $g+2/L$ centered at $1/2$ and a shorter gap centered at zero.

## 3. Reducing the leading cases to one inequality

For a product $n$ of split prime powers put $s(n)=\sum_{p^a\parallel n}u(p^a)$. If $s(n)\le C+O(1/L)$ after dropping at most a fixed number of terms, with $C>0$ fixed, the number of such $n\le X$ is at most
$$
 \frac X{\log X}\exp(2\sqrt{CL}+O(\log L)). \tag{6}
$$
Use $\lambda=\sqrt{L/C}$ and the multiplicative weight $w(p)=\max(L^{-1},\exp(-\lambda u(p)))$ on split primes, zero at other primes and one at every higher prime power. Its value on the set is at least $L^{-O(1)}\exp(-\lambda(C+O(1/L)))$. By partial summation of (4) the measure $\nu=\sum_{p\le X,\ \mathrm{split}}p^{-1}\delta_{u(p)}$ has
$$
 \nu([0,t])=Lt+O(1)\qquad(0\le t\le 1/2). \tag{7}
$$
Integrating the decreasing exponential gives $\sum w(p)/p\le L/\lambda+O(1)$. Apply the [elementary multiplicative mean bound](NORM_COUNTS.md#3-counting-all-missing-integers) to obtain (6). Whenever $C$ is strictly smaller than the desired constant, (6) is negligible. Omitting a prime class of fixed positive angular density also saves a constant times $\sqrt L$ in the exponent by (4).

Consider just the leading cases $(D,q,C)=(2,3,G)$ for the first row of the table and $(3,1,g)$ for the anchored beta test. Write $\eta=L^{-3/4}$. We show that up to $o(F_C(X))$ exceptions the following are necessary:
$$
 s(n)\le C+O(\eta),\qquad
 q\tau+\tfrac12\sum_{p^a\parallel n}j(p^a)=z\pmod1, \tag{8}
$$
where $\tau$ is the fixed shift in Section 1 and $z=0$ for W or $1/2$ for beta. Conversely the center condition and $s(n)<C$ put every projected angle inside the main gap for the original unshortened arcs. Indeed the possible angles after projection are the center plus all signed sums of $u(p^a)/2$.

For W we may assume there are two distinct primes occurring to the first power with $u(p)\le\eta$ and nearest integer to $6t_p$ nonzero modulo three. Otherwise in (6) for the leading order replace the weight on these primes by $1/L$. At most one extra factor $L$ is lost in the lower bound on the weight. By (4) the deleted part has harmonic mass $\tfrac23 L\eta+O(1)$ since four of the six centers qualify. On it $\exp(-\lambda u)=1-o(1)$, giving a saving of order $L^{1/4}$ in the exponent. This dominates every power of $L$ in the multiplicative estimate. Reserve two such switches. Their sums approximate the order-three subgroup within $2\eta/3$, so all projected choices on the rest avoid the projected arcs with an endpoint loss $O(\eta)$. For beta reserve nothing.

Fix a small $\delta>0$. The finite reduction can be applied with remaining $u<\delta/2$. Discard, at negligible cost by (6), cases where the remaining sum is below $C-\delta/4$ even after removing the reserved terms. Thus the switches with $u<\delta/2$ outside the reserve have total at least $C-\delta/4$. Their positive and negative chains have to lie in the main gap with endpoint error $O(\eta)$, since any other gap is strictly shorter and $\delta$ can be taken sufficiently small. Any further switch translates both chains into this same gap. Two intervals of length at least $C-\delta/4$ in a common lifted interval of length $C+O(\eta)$ have starting points at distance at most $\delta/4+O(\eta)$. Thus every further switch has $u<\delta/2$ as well. Using the chains with all unreserved switches proves the sum bound in (8) after restoring the reserve. Their extreme points have midpoint within $O(\delta+\eta)$ of the gap center. This midpoint modulo one is the center in (8) up to the signed half-deviations of the reserve. Since the two possible centers are half a period apart, (8) follows.

## 4. Counting small sums with the center prescribed

For fixed ramified factors and $n\le x$ with $x$ a fixed positive multiple of $X$, impose the center in (8) and the required norm sign. Put $h=1/2$ for W and $h=1/4$ for beta. For $c=C+O(\eta)$ the number of products of split prime powers satisfying these constraints and $s(n)\le c$ is
$$
 (h+o(1))F_C(x). \tag{9}
$$
The same holds for squarefree products. We prove both bounds, since errors constant in the exponent would affect (1).

Weight each product by $\log n=\sum_{p^a\parallel n}a\log p$. Set $y_0=\exp(L^2)$. In the weighted count the contributions from $p\le y_0$ with $a=1$ and all $a\ge2$ are $o(x)$. Indeed for $p^a\le\sqrt x$ apply (6) with the fixed larger threshold $C+1$ to the remaining product at $x/p^a$, then use
$$
 \sum_{p\le y_0}\frac{\log p}{p}+
 \sum_{p,\ a\ge2}\frac{a\log p}{p^a}\ll L^2+1.
$$
The tail $p^a>\sqrt x$, $a\ge2$ is $o(x)$ by the trivial count $x/p^a$ and convergence. For an upper bound on the remaining terms write $n=mp$. For each $m$ the last prime must supply a specific parity and, for beta, a specific sign. By (4), dropping coprimality and using $x/m\ge y_0$ gives an upper bound
$$
 hx\sum_{\substack{m\le x\\m\text{ supported on split primes}}}
 \frac{(c-s(m))_+}{m}+o(x). \tag{10}
$$
Indeed the interval can be truncated to length $1/2$ before majorizing it by the positive part. The error $O((x/m)e^{-c_0 L})$ for some $c_0>0$ sums to $o(x)$ since (6) and partial summation bound the harmonic sum over $s(m)\le c$ by $\exp(O(\sqrt L+\log L))$. Here the constant threshold can be enlarged to $C+1$.

For the harmonic sum use
$$
 B(v,c)=\sum_{k\ge0}\frac{v^k c^{k+1}}{k!(k+1)!}
 \sim\frac{c^{1/4}}{2\sqrt\pi\,v^{3/4}}\exp(2\sqrt{cv}) \tag{11}
$$
as $v\to\infty$ and $c\to C>0$. For example expand $\exp(2\sqrt{cv}\cos t)$ in its two complex exponential factors. Its Fourier coefficient of order one, multiplied by $\sqrt{c/v}$, gives the series. In the integral on $[-\pi,\pi]$, scale $t$ by $(cv)^{-1/4}$ and use $1-\cos t\gg t^2$ for Gaussian domination. The resulting Gaussian integral gives (11). Replacing $v=L$ by $L+O(\log L)$ and $c=C$ by $C+O(\eta)$ changes the equivalent by a factor tending to one.

For an upper bound include in $\nu$ of (7) the mass $p^{-a}$ at $u(p^a)$ for $a\ge2$ and $p^a\le x$, using $x$ in place of $X$ throughout (7). These extra masses have bounded sum and none is at zero. For each $\epsilon>0$ one can choose a fixed small $r>0$ so that for large $x$ this measure is dominated on initial intervals by
$$
 L\,dt+\epsilon\delta_0+K\delta_r\qquad(t\ge0)
$$
with bounded $K$. Indeed the partial summation error for primes above a fixed cutoff $M$ is uniformly $o_{M\to\infty}(1)$ by (4). The finitely many primes below $M$ have positive $u$, so take $r$ below their minimum and then use (7) beyond $r$. The higher powers are handled by convergence. This domination applies to integrals of nonnegative decreasing functions. For $k$ prime powers drop distinctness and the product cutoff, divide ordered tuples by $k!$ and apply it in every coordinate to $(c-\sum u_i)_+$. The Lebesgue integral is $c^{k+1}/(k+1)!$. Summing, the mass at zero gives a factor $e^\epsilon$, and terms using the atom at $r$ are bounded by $e^{K+\epsilon}B(L,c-r)=o(B(L,c))$. Letting $\epsilon$ tend to zero bounds the sum in (10) by $(1+o(1))B(L,c)$.

For the lower bound take $k\le L$ distinct primes in $(y_0,x^{1/L^2}]$ for $m$, and one last prime above $x^{1/2}$ up to $x/m$. Thus $m\le x^{1/L}$ and the last prime is unique. Restrict every $u$, including the last, to $[0,r]$ for a fixed $0<r<\min(C,1/2)$. Formula (4) now supplies the main term in (10) with the last interval length capped at $r$, with total error $o(x)$ by the same bound. The reciprocal prime measure for each of the $k$ choices dominates on initial intervals the measure
$$
 v\,\mathbf 1_{[L^{-3},r]}dt,\qquad
 v=\log\log(x^{1/L^2})-\log\log y_0=L-O(\log L).
$$
Indeed (4) after partial summation gives error $O(e^{-c_1 L})$ for some $c_1>0$, and forbidding earlier primes costs at most $L/y_0$. Integrate successively, with this bound uniform in the earlier choices. After division by $k!$, translation by $L^{-3}$ in the first $k$ variables costs at most $L^{-2}$ from $c$. Capping the variables in the simplex, including the last, costs at most $(k+1)B_k(v,c-r/2)$ in term $k$, where $B_k$ is the summand of (11), by translating any offending variable by $r/2$. The sum of these losses for $k\le L$ is negligible by (11). Terms with $k>L$ are negligible by the factorials. This gives the lower bound $hx(1-o(1))B(L,C)$ for the logarithmic weight even with squarefree products. Divide by $\log x$, discarding $n\le x/(\log x)^2$ for the upper bound, to prove (9).

## 5. Which products actually change the census?

For W use (8) and (9) on the interval $(1/3,1/2)$ at scale three. Conversely the center and $s(n)\le G-\eta$ suffice to avoid even its endpoints. We may ignore coefficients without a factor $7\bmod24$ by the density saving in Section 3. With such a factor occurring once, neither a sum of two squares nor a beta norm is possible, since 7 modulo 24 is inert in both fields. Apart from $O(F_{0.65}(X))$ cases some W ratio lies in $(1/3,2/3)$ by the last row of the table and (6). It must therefore be in $(1/2,2/3)$, so the scale-three W boundary test passes. There is no acceptance in W since the coefficient is large and the interval for the construction has been missed. The only possible scales divide three. Theta and double-angle are excluded at these scales, and the [nine sparse rows](../../../docs/quantitative-density.md) cost $O(\sqrt X\log(2X))$. This proves the lower bound for $U$ from the squarefree version of (9). The upper bound follows because any balanced representation would be accepted. Summing $x=X/(9\cdot 2^i)$ in (9) gives $(1+1/2)/(9\cdot2)=1/12$, and $i=1$ alone gives $1/36$.

For beta every lost integer has $N=4d$ with a primitive norm representation, so (8) and (9) apply for the upper bound. For the lower bound take squarefree products with the required sign, center $1/2$ and
$$
 1-2T_3(2/3)<s(n)\le g-\eta .
$$
The lower cutoff costs $o(F_g(X))$ by (6). All angles are then strictly between $T_3(\rho)$ and $1-T_3(\rho)$, and the leftmost one is below $T_3(2/3)$. Thus every representation fails the quartic test and at least one passed all earlier tests by [the integer margins](../beta2/FOUR_PRIME.md#1-why-exactly-one-problem-remains-at-each-residual-integer). We may require a prime $11\bmod12$ by the density saving, ruling out a sum of two squares. The extra classical families are negligible. Squarefreeness of $d$ leaves only scales one and two. W at two gives only 28, theta and double-angle do not survive, and the sparse rows again cost $O(\sqrt X\log(2X))$. Every other such integer loses its last representation. With $x=X/(4\cdot2^i3^j)$, the factor is $(1+1/2)(1+1/3)/(4\cdot4)=1/8$. This proves (1).

## 6. Transfer to the full spectrum

Write $N=dm^2$ with $d$ squarefree. Use the arithmetic set $\mathcal C$ of [SPECTRUM §2](SPECTRUM.md#2-the-arithmetic-set-counted-by-the-three-terms), namely $A(d)$ or $m\ge3$ and either $W(d)$ or $B(d)$. That section counts it by $P$, or $P_2$ under the residue restriction, with error $O(X/(\log X)^{3/2})$.

Except for $O(H)$ integers, the members of $\mathcal C$ missed by the positive tests are precisely $U$. Indeed $A$ is accepted. For beta at $m\ge3$ use the balanced interval $(1/3,1/2)$ and for W at $m\ge4$ use $(1/4,2/3)$. Both give constructions. The bounds from (6) and the table sum to $O(H)$ at $X/m^2$ by summing $m^{-2}$ through $X^{1/4}$ and bounding the remaining tail trivially. At W scale three the wider necessary interval $(1/3,2/3)$ fails for at most $O(H)$ integers, so almost all missed cases retain a W row. Simultaneous beta candidates without a beta acceptance were already bounded. At $m=3$ neither theta nor double-angle can remain, and only the sparse rows can cause further ambiguity. Conversely $U$ lies in $\mathcal C$ and is missed. Acceptances outside $\mathcal C$ cost $O(X^{3/4}+\sqrt X\log(2X))$ by [SPECTRUM §3](SPECTRUM.md#3-transfer-to-tilings). This gives the two formulas for $Y$.

For the residual count use [SPECTRUM §§4–5](SPECTRUM.md#5-residual-counts). The divisor set loses $O(X/\log X)$ to acceptances. The set $\mathcal J_0$ of squarefree beta coefficients at scale two outside $A$, counted with multiplier four, has size $J_*+O(X/(\log X)^{3/2})$. It loses at most $O(H)$ since the balanced interval passes every beta exclusion and no other nonsparse acceptance applies apart from bounded cases. The remaining residuals outside these two sets come from $\mathcal C$ or sparse rows. The sets $\mathcal D,\mathcal J_0,U$ are pairwise disjoint by their square multipliers. Only $U$ can meet the stated residue class. This proves (2).

Finally, within $\mathcal C$ all failures apart from $O(H)$ integers are in $V$. Outside $\mathcal C$ actual tilings are covered by $\mathcal T,\mathcal J$ and the sparse or extra classical cases. The overlap of $\mathcal T$ with $\mathcal C$ costs $O(X/\log X)$, and $\mathcal J$ is disjoint from both. This proves (3). $\square$

Through one million the [finite check](gap_check.py) finds $E=208$, $U=1618$ and $U_2=592$. It verifies the interval comparisons and tests these set definitions, independently generating the W candidates by their parameters. These are finite controls only. The prime estimates, geometry and counting arguments are manuscript proofs.
