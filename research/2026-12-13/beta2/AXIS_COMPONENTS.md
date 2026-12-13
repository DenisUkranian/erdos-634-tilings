# Component restrictions after one axis reaches f

Assume [AXIS](AXIS.md) in the interval
$$
 (\sqrt5-1)/2<r=e/f<1/\sqrt2.
$$
Use $a=ef$, $b=f^2-e^2$, $c=f^2$, $d=f-e$, $L=f+e$ and the refined tree of [ORIENTATION](ORIENTATION.md). Stop the apex walk the first time an axis reaches $f$. Write $f+t$ for its number of steps, $P$ for the endpoint and
$$
 U=2fb-(f+t)c
$$
for the remaining height in units of [HEIGHT](HEIGHT.md). Normalize the apex rays to $R=-w^{-1}$ and $S=w$, reflecting if necessary. In statements on exponents reflect the $S$ components back to the $R$ convention by replacing $v$ by $-v$.

**Theorem.**

* Every component used by these steps is nonterminal and has an $a,c$ side of exponent $-7$ or $5$ in the indicated convention.
* Among the components used on the axis reaching $f$ there are at least
$$
 e-\left\lfloor\frac{U}{e^2}\right\rfloor>0
$$
distinct whole $a,c$ sides whose exponents satisfy $|\sin(v\delta)|/\sin\delta<r$, where $w=\exp(-i\delta)$. At least one of those sides has
$$
 \boxed{\qquad \frac{|\sin(v\delta)|}{\sin\delta}\le \frac{U}{e^2 f}.\qquad}
$$
In particular their maximum absolute exponent is unbounded along any hypothetical sequence of tilings with $r\to1/\sqrt2$ from below.
* If $r>\sqrt{(4-\sqrt7)/3}$, then at least one component used on that axis contains an $a,c$ side of exponent $8$ or $-13$ in the same convention.

## 1. Labels and descent

For an $R$ component change signs of the first coordinate and multiply the second coordinate by $e/f$ modulo $b$. For an $S$ component retain both original coordinates. Reduce first coordinates modulo $L$. Descending $c$ steps on the prefix now have increments $(1,f)$ in their own factors. On any side in one of those components, of reflected exponent $v=-1+3h$, the two types of increments up to sign are
$$
 I=(1,f),\qquad II=(-1,e).
$$
For $h$ even the $c$ side is type I, the $a$ side type II. For $h$ odd these assignments interchange. The sign is positive on descending steps when $\operatorname{Im}(w^v)$ has sign $(-1)^h$. This follows from $u=-e/f$ and $u^2=1$ modulo $b$ in ORIENTATION, using $v=2+3(h-1)$ on $R$ and $-v=1-3h$ on $S$.

Select any subset of the prefix components. Project the tree labels to the direct product of just these pairs, sending other factors to zero. Every exterior label projects to zero since the root has class zero. Starting at $P$, while the tuple is nonzero, switch to any vertex of that tuple with smallest height, breaking ties by smallest horizontal coordinate. This vertex is interior. At a full star the angles between consecutive true rays are less than $\pi$, so a whole edge leaves toward a lexicographically smaller vertex. At a T-junction the two opposite bounding rays of the true half-plane suffice. Every edge preserving the tuple is excluded by minimality, so the resulting step is a whole $a,c$ side of a selected component. Its exponent is nonzero and $w$ is not a root of unity. It therefore strictly decreases height. Repeat until the zero tuple is reached, which is necessary by finiteness.

All actual steps of this continuation are distinct and their combined height loss is at most $U$. If $A,B$ are the signed counts of increments I and II on the entire walk including its prefix, summed over the selected factors, then
$$
 A-B=nL,\qquad A-fn=B+en=dm
$$
for integers $m,n$. Indeed $fA+eB$ is a multiple of $b$, hence $d\mid fn+B$. It follows that
$$
 e^2 A+ef B=ebm,\qquad c A+a B=fb(m+n).
$$

## 2. Each prefix component

Select only one component, with $1\le k\le f$ steps on the prefix. If its $a,c$ exponents all belong to $-4,-1,2$, then both increments are positive on descending steps, with height losses at least $e^2$ and $ef$ respectively. Indeed the respective vertical coefficients are $-(2r-r^3),1,-r$. Thus $A\ge k$, $B\ge0$ and
$$
 U\ge ebm-e^2 k.
$$
For $n\le0$ we have $dm\ge k$, so $m\ge1$ and the right side is at least $efdm\ge efd$. This exceeds $U$ since $e^2+ef>f^2$. For $n\ge1$, $dm\ge e>d$ and the right side is at least $2eb-e^2f>f(f^2-2e^2)\ge U$ since $2e>f$. Thus the restricted exponents are impossible. The up cell of a prefix step has lower exponent $-1$ in the reflected convention. Connectivity by joins of $a,c$ sides changes the lower exponent by at most three at each join, proving the first direction requirement.

For the terminal assertion, distinct consecutive components on the prefix lead strictly down the tree. In fact in a single factor a sequence of $k$ prefix steps cannot return to the starting label since $k\le f<L$. Hence the successive maximal runs in one factor form a reduced free product word, and the tree path cannot turn back to an earlier coset. Thus only the last component could be terminal.

Suppose it were terminal. At $P$ the last up cell supplies a $\beta$ corner with reflected lower exponent $-1$. Its label in that factor is nonzero, and the local balance of [HEIGHT, Section 1](HEIGHT.md#1-a-local-balance-at-each-physical-point) gives a paired diagonal at that very point of the same lower exponent. One of the two tips is strictly below it. Continue to that tip, and similarly at each new tip until the attachment label is reached, necessarily by strict descent and finiteness. All steps are at the same lower exponent. Thus for this component alone the calculation with $A\ge k$, $B\ge0$ just made applies to this descent, a contradiction. This argument uses no restrictions on the other exponents of the terminal component.

## 3. How close to horizontal

Select all components used on the axis that reached $f$. The sum of their first coordinates at $P$ is $f$ modulo $L$, at cyclic distance $e$ from zero. Each actual step changes this sum by one in absolute value, so the continuation has at least $e$ steps. Each side whose normalized absolute vertical coefficient is at least $r$ costs at least $ar=e^2$. Thus the number with smaller coefficient is at least the asserted bound, which is positive because
$$
 e^3-f(f^2-2e^2)=(e+f)(e^2+ef-f^2)>0.
$$
The least coefficient is at most $U/(ae)$. At $r=1/\sqrt2$ the angle $\delta$ is still irrational in units of $\pi$, since $2\cos\delta=1/\sqrt2$ is not an algebraic integer. Every finite set of nonzero exponents therefore has coefficients bounded away from zero near this limit, proving unboundedness.

## 4. A further angular test

Again select the components on the axis reaching $f$. Suppose all their $a,c$ exponents are in $-10,-7,-4,-1,2,5$. Set $H=3r^2-r^4-1>0$. The two increments have positive signs on descending steps and height losses at least $cH,aH$, respectively.

Indeed at $-1,5$ the normalized signed vertical coefficients are $1,H$. At $-7$ the coefficient is $H+r^2(1-r^2)(3-r^2)$. The coefficients at $-4,2$ are negative of magnitude at least $r$, and $r^2-H=(1-r^2)^2$. At $-10$ the coefficient is $-2\cos(5\delta)H$ with
$$
 2r\cos(5\delta)-1=(r^2-1)(r^4-4r^2+1)>0.
$$
Hence the three odd-$h$ exponents have absolute coefficients at least $H/r$, accounting for the exchange of lengths.

Now $A\ge f$, $B\ge0$ and $d(m+n)=A-en=B+fn\ge f$, using the first expression for $n\le0$ and the second for $n\ge1$. Therefore $m+n\ge3$. The remaining height bound gives
$$
 2fb-fc\ge U\ge H(cA+aB-fc)\ge H(3fb-fc).
$$
Division by $f^3$ yields
$$
 0\ge 1+H(3(1-r^2)-1)-2(1-r^2)=(r^2-1)(3r^4-8r^2+3).
$$
This is impossible for $r>\sqrt{(4-\sqrt7)/3}$. Connectivity again gives one of the two first omitted exponents.
