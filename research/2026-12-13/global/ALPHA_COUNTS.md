# Counting the alpha parameters left by two constructions

Take coprime $1\le e<f$ and a scale $g\ge1$. Set $d=f-e$, $b=f^2-e^2$ and $N=b(2f^2-e^2)g^2$. The [alpha target](GROUP1.md) has legs $gbf^2$ and base $gb(2f^2-e^2)$. A theta tiling at scale $gf$ gives this target with $N$ tiles of sides $(ef,b,f^2)$. We use Bonfioli's [notch bound](EXTERNAL.md) $U$ and the [first scale in his band construction](THETA_FRAME.md) $B$. Either suffices.

Let $R_1(X)$ and $R_2(X)$ count **triples** $(e,f,g)$ with $N\le X$ and $gf<\min(B,U)$, for $g=1$ and $g\ge2$ respectively. These triples may admit other constructions. Several triples may yield the same integer, and another family can also realize it.

## Result

At $g\ge2$ the two tests miss a triple exactly in the following cases.

* For $d\ge2$, one has $e>2(g-1)d^2$.
* For $d=1$, one has $e\ge2$ and $g\le\lceil e/2\rceil+1$.

Put $c=6/\pi^2$. The two counts satisfy
$$
\begin{aligned}
 R_1(X)&=C_1 X^{5/11}+O(X^{4/11}),\\
 R_2(X)&=C_2 X^{3/7}+C_3 X^{2/5}+O(X^{1/3}),
\end{aligned}
$$
where
$$
\begin{aligned}
 C_1&=c\,\frac{11}{10}\,2^{-7/11},\\
 C_2&=c\,\frac76\,2^{-5/7}\sum_{g=2}^\infty (g-1)^{-2/7}g^{-6/7},\\
 C_3&=5\,2^{-8/5}\frac{\zeta(4/5)}{\zeta(9/5)}<0 .
\end{aligned}
$$

In particular the two constructions together cover a proportion tending to one. Indeed even a single fixed pair has order $\sqrt X$ admissible parameter records before the tests. The number of distinct integers represented by the triples in $R_1+R_2$ is $X^{5/11+o(1)}$. For each $N$, the data $g^2\mid N$ and $b\mid N/g^2$ recover $f^2=N/(g^2 b)-b$ and $e^2=f^2-b$. The multiplicity is at most the square of the divisor function, hence $O_\varepsilon(X^\varepsilon)$ for each $\varepsilon>0$. This concerns the specified triples before applying any other tests.

## 1. Exact reduction at scales at least two

Write $n=\lceil e/d\rceil$. We have
$$
 U=f\lceil en/b\rceil+V,\qquad
 V=\max(\lceil fn/e\rceil,n+\lceil en/f\rceil).
$$
If $e=1$ then $U=2f$. For $e,d\ge2$ we have $0<V<f$. Indeed for $d\ge e$ we have $n=1$, and otherwise $V\le 2n\le e+1<f$. Thus $gf<U$ exactly when $en>(g-1)b$. Write $e=2(g-1)d^2+x$. The inequality becomes
$$
 e\lceil x/d\rceil>(g-1)d^2 ,
$$
equivalent to $x>0$.

In that range put $z=e/d$. The explicit formula for $j_*$ in the [band proof](THETA_FRAME.md) gives $j_*\ge z^2/2$. For $n=2h$ use $z\le2h$. For $n=2h+1$ the concave function $(h+1)z-h-z^2/2$ is nonnegative at both endpoints of $[2h,2h+1]$. Since $M\ge e+n$, $n\ge gd$ and $j_*f/e>(g-1)e$, we obtain $B>gf$ as well.

For $d=1$ and $e\ge2$ direct substitution gives $U=f\lceil e/2\rceil+2e$ and $B=2e+\lceil f\lceil e^2/2\rceil/e\rceil$. Thus $gf<U$ exactly for $g\le\lceil e/2\rceil+1$. Throughout this range $gf<B$ since $B\ge2e+fe/2$ and $2e>3f/2$ for $e\ge4$. The two remaining pairs have $B=7,13$ at $e=2,3$ respectively.

## 2. Scale one and the size condition

At $g=1$ always $U>f$. For $d\ge e$ and $e\ge3$ the band construction gives $B\le f$. Indeed $q=\lceil f/e\rceil$ satisfies $q\le f/2$ and $q\le d-1$ since $d(e-1)\ge2e$. Thus $q+\max(q,e+1)\le f$, with the maximum strictly less than $f$. The remaining $e=1,2$ give at most $O(X^{1/4})$ records in this sector.

For $d<e$ the formula for $B$ has $A=e+n$, since $\lceil fn/e\rceil=n+\lceil n/z\rceil\le n+2$. Both parities give $j_*=z^2/2+O(z)$ with $z=e/d$. Therefore
$$
 B=e+\frac{e^2}{2d^2}+O(e/d).
$$
Comparing with $f=e+d$ gives the lower boundary $e=\sqrt{2}\,d^{3/2}+O(d)$. More precisely, outside a strip of width $O(d)$ the strict test agrees with being above the displayed main term. Multiply by $2d^2$ and factor $e^2-2d^3$ to see this.

At every scale
$$
 N/g^2=2de^3+9d^2e^2+8d^3e+2d^4 .
$$
This lies between $2de^3$ and $2d(e+2d)^3$. The upper boundary is consequently $e=H_gd^{-1/3}+O(d)$ where $H_g=(X/(2g^2))^{1/3}$.

## 3. Reduction to weighted sums

Write $a_d=\varphi(d)/d$ and $w_+=\max(w,0)$. Put
$$
 P_1(y)=\sqrt2\,y^{3/2},\qquad P_g(y)=2(g-1)y^2\quad(g\ge2),
$$
and let $D_g$ satisfy $H_gD_g^{-1/3}=P_g(D_g)$. Thus
$$
 D_1=2^{-5/11}X^{2/11},\qquad
 D_g=\left(\frac X{16g^2(g-1)^3}\right)^{1/7}\quad(g\ge2).
$$
For fixed $g,d$, counting integers $e$ coprime to $d$ between the boundaries gives
$$
 a_d\big(H_g d^{-1/3}-P_g(d)\big)_+ + O(d+\tau(d))
$$
by inclusion and exclusion, with the separate scale-one exceptions above. Here $\tau$ counts positive divisors. At $g\ge2,d=1$ the exact lower boundary differs from $P_g(1)$ by at most a constant. The true and model intervals are both empty for $d\gg D_g$ with a sufficiently large absolute constant, by the lower bounds on $e$ and the size condition. In particular $g\ll X^{1/5}$ for the nonempty intervals at $g\ge2$. Since $\tau(d)\le d$, the total error at $g=1$ is $O(X^{4/11})$ and for all $g\ge2$ it is $O(X^{2/7})$ by summing $D_g^2$.

Use
$$
 E(y)=\sum_{d\le y}a_d-cy=O(\log(2y))\quad(y\ge1)
$$
by summing $a_d=\sum_{k\mid d}\mu(k)/k$. For $0<y<1$ we have $E(y)=-cy$. In the weighted sum for a single scale, replacing $a_d$ by density $c$ and integrating the weight costs $O(H_g)$. Indeed partial summation bounds the error by
$$
 \int_0^{D_g}|E(y)|\left(\frac{H_g}{3}y^{-4/3}+P'_g(y)\right)dy .
$$
The first integral is $O(H_g)$ by convergence. For $D_g\ge1$ the second is $O(P_g(D_g)\log(2D_g))=O(H_g)$, and for $D_g<1$ use $|E(y)|=cy$ directly.

The integral of the weight at scale one is $(3/2-2/5)D_1P_1(D_1)$, giving $C_1$. For $g\ge2$ it is $(3/2-1/3)D_g P_g(D_g)$, giving $C_2$ upon summation. We retain the discrepancy at these scales to compute the next term.

## 4. The secondary term for scales at least two

With $T>0$ define
$$
 F(T)=\sum_{d\ge1} a_d(T^{1/3}d^{-1/3}-d^2)_+ -\frac{7c}6 T^{3/7}.
$$
The discrepancy remaining after removing $C_2 X^{3/7}$ from the model sum is
$$
 2\sum_{g\ge2}(g-1)F\left(\frac{Z}{g^2(g-1)^3}\right),\qquad Z=X/16 .
$$
The previous estimate gives $F(T)=O(T^{1/3})$. The function is locally absolutely continuous on $(0,\infty)$ and $TF'(T)=O(T^{1/3})$ almost everywhere. For the latter statement differentiate away from the breakpoints and use $\sum_{d\le Y} a_d d^{-1/3}=(3c/2)Y^{2/3}+O(1)$ by partial summation.

Replacing $g-1$ by $g$ in both places costs $O(Z^{1/3})$, since each change costs $O(Z^{1/3}g^{-5/3})$ by the derivative bound and the relative change in argument is $O(1/g)$. Replacing the resulting sum by an integral costs the same. Indeed on $y\ge1$ the derivative of $yF(Z/y^5)$ is $O(Z^{1/3}y^{-5/3})$ almost everywhere, and on $(0,1)$ the function is $O(Z^{1/3}y^{-2/3})$. At infinity the integral converges since $F(T)=-7cT^{3/7}/6$ for $T<1$. We obtain
$$
 2\int_0^\infty y F(Z/y^5)\,dy
 =\frac25 Z^{2/5}\int_0^\infty F(T)T^{-7/5}\,dT .
$$
By partial summation,
$$
 F(T)=\int_0^{T^{1/7}} E(y)\left(\frac{T^{1/3}}{3y^{4/3}}+2y\right)dy .
$$
Changing the order of integration in the preceding moment gives
$$
 \int_0^\infty F(T)T^{-7/5}\,dT
 =10\int_0^\infty E(y)y^{-9/5}\,dy
 =\frac{25}{2}\frac{\zeta(4/5)}{\zeta(9/5)}.
$$
Indeed each term in parentheses contributes $5y^{-9/5}$ after integrating over $T\ge y^7$. Absolute convergence follows from the bounds on $E$. To see the last equality, write $E(y)=-\sum_{k\ge1}\mu(k)\{y/k\}/k$ with braces denoting fractional part. After $y=ku$ the series converges absolutely in the integral and contributes $1/\zeta(9/5)$. The remaining factor is $-\int_0^\infty\{u\}u^{-1-s}du=\zeta(s)/s$ at $s=4/5$, by the fractional-part formula for zeta. This also proves the negative sign. Inserting $Z=X/16$ proves the stated formula for $R_2$. $\square$

## Finite arithmetic controls

[The checker](alpha_counts.py) enumerates coprime pairs and counts all scales up to the size bound by integer square roots. It checks the exact reduction for $g\ge2$ against both original cutoffs. The table counts parameter records and does not deduplicate integers or apply other rows.

| $X$ | All alpha triples | Left by notch alone | $R_1$ | $R_2$ |
| ---: | ---: | ---: | ---: | ---: |
| $10^4$ | 99 | 47 | 31 | 13 |
| $10^6$ | 1,866 | 562 | 253 | 186 |
| $10^8$ | 27,565 | 5,894 | 1,932 | 2,006 |
| $10^{10}$ | 366,122 | 58,545 | 15,262 | 19,154 |
| $10^{12}$ | 4,572,732 | 565,121 | 122,751 | 168,756 |
