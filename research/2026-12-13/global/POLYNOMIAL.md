# One coefficient test across the thirteen rows

This is a finite arithmetic expression for membership, using a formal version of the matrix pairing expansion for orientable surfaces. It can be very expensive. An explicit short list of parameter conditions would be stronger for classification purposes. We give the full argument since the elimination of unwanted surfaces depends on the cap and area constraint.

For integer triangles $R,T$ with $[T]=N[R]$, put $D=4N+2$. Use eight mark types, the three corners and one straight mark for each face type. For each type $j$ put $Z_j=\mathrm{diag}(z_{1j},\dots,z_{Dj})$ in commuting variables. Introduce a $D\times D$ matrix $X_\ell$ of independent commuting variables for each possible positive length $\ell\le\max(R,T)$, with maximum taken over the six sides. Work modulo $q^{D+1}$.

For an ordinary side use the flat label $f$ of the tile, and for a cap side the flat label of the cap. Define

$$
U_f(s)=qX_s+\sum_{0<\ell<s}qX_\ell Z_f U_f(s-\ell).
$$

For a triangle in a given order, let $s_i$ be the length **from** corner $j_i$ to the next corner. Form the trace

$$
\mathrm{tr}\bigl(Z_{j_1} U_f(s_1) Z_{j_2} U_f(s_2) Z_{j_3} U_f(s_3)\bigr).
$$

Let $P_R$ be the sum of the traces for the two cyclic orders starting at a distinguished corner of $R$. Take a single order for $P_T$ using cap labels. Reversing the entire surface permits fixing that order. Each term enumerates cuts with a color from 1 to $D$ at each start. The exponent of $q$ counts darts.

## Two elementary linear operations

**Pairing functional $W$.** On a monomial in the $X$ entries use the following factors and multiply them over all lengths and indices. Leave $q,z$ untouched.

* A diagonal entry to power $2k$ contributes $(2k-1)!!$, with the empty factor equal to 1. Any odd power contributes zero.
* For $i<j$ the two entries $X_{\ell,ij},X_{\ell,ji}$ contribute zero unless their exponents coincide. For common exponent $k$ they contribute $k!$.

These are exactly the numbers of pairings of occurrences of opposite directed colors at equal length. In the trace expansion a fixed pairing identifies colors precisely along the cycles of $FJ$ in [the local theorem](LOCAL.md). Each cycle may independently take any color, including one already used. Hence each cycle with vector $\nu$ of eight mark counts contributes

$$
p_\nu=\sum_{i=1}^D\prod_{j=1}^8 z_{ij}^{\nu_j}.
$$

**Angle functional $A$.** Rewrite each coefficient in the products of these power sums with $\nu\ne0$. On such a product multiply the local angle tests (zero or one) for the individual factors, then extend linearly. Use [integer arithmetic](LOCAL.md#2-exact-angle-arithmetic) for the tests.

This is unambiguous in total degree at most $D$. Indeed in a product of $k$ power sums, the terms involving $k$ distinct colors have exactly the given multiset of exponent vectors. Such terms exist since $k\le D$, and different multisets give disjoint supports there. All other terms use fewer colors. Descending elimination in $k$ both proves linear independence and computes the expansion. Existence follows from the pairing argument. In particular no unproved multiplicative specialization of arbitrary symmetric polynomials is needed.

## Criterion

Define the nonnegative integer

$$
C_N(R,T)=\sum_{j=0}^{D} A\bigl([q^j]W(P_R^N P_T)\bigr).
$$

By expansion this counts labelled local solutions with multiplicities. Each contributes a positive unit. The [cap argument](LOCAL.md#1-an-exterior-face-removes-the-topology-tests) proves that every such solution develops to an actual tiling. Conversely, every tiling yields a retained term, including tilings with reflections and partial contacts. Thus $C_N(R,T)>0$ is necessary and sufficient. The value need not be the number of geometrically distinct tilings.

Let $c(N)$ be the indicator of a sum of two integer squares (zero allowed), three times a square or six times a square. Let $\mathcal R(N)$ be the explicit [arithmetic list](../../uniform-reduction/PROOF.md) with both leg orders and with all scales, including the optional scale-one rows. Then the criterion for a positive integer is

$$
\boxed{\displaystyle c(N)+\sum_{(R,T)\in\mathcal R(N)}C_N(R,T)>0.}
$$

The dependence on the published angular classification and rationality enters only in completeness of the outer list. The local equivalence for one pair is independent of those sources. This expression contains only integer or rational polynomial operations, comparisons and bounded loops, with no input tilings, coordinates or unresolved geometric predicates. It encodes a potentially enormous enumeration. The [separator recurrence](LOCAL.md#4-arithmetic-recurrence) bounds the cost of deciding positivity, **not** of expanding the polynomial literally. We make no priority claim or claim of a simple number-theoretic classification.
