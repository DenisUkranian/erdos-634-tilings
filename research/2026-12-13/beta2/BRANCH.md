# A current bound for all nonroot components

Use the [component tree and signs](FIBERS.md). Put $L=f+e$, $d=f-e$. Let $F$ be **any** nonroot component, of class $i$. Write $q=Lg_F$ for its factor order, with order zero meaning infinite, and $t=0$ for the attachment toward the root. For lower exponent $j$ use $P_{j,t}$ and $Q_{j,t}$ for its positive and negative lower-side arcs from $t$.

The argument with endpoint measures in Section 4 of the component proof works without terminality because all $a,c$ edges on any block of $F$ belong to $F$, and each $b$ edge has identical endpoint labels. Consequently
$$
P_{j,t}-Q_{j,t+1}=J_j
$$
is independent of $t$ for each $j$. In the infinite case every $J_j$ vanishes by finite support. Write
$$
P_t=\sum_jP_{j,t},\qquad Q_t=\sum_jQ_{j,t},\qquad J=\sum_j J_j .
$$

**Theorem.** For all labels $t$ of $F$, including those carrying child components,
$$
P_t-Q_t\equiv0\pmod L.
$$
For finite $q$ one has
$$
\boxed{\quad |F|\ \ge\ q\bigl(|J|+L-\gcd(L,|J|)\bigr).\quad}
$$
In particular any nonzero total current costs at least $qL\ge L^2$ tiles. If the total current vanishes, all $Q_t=P_{t-1}$ are congruent modulo $L$. In the infinite case these counts are all multiples of $L$.

## 1. The whole-edge boundary at a label

Fix $t\ne0$. Let $B_t$ be the union of the descendants reached from $F$ by passing through this label, possibly empty. Sum their counterclockwise tile boundaries. At every block whose $a,c$ owners are in $B_t$, replace those $a,c$ edges by the negatives of all $b$ edges on the block. As in the area law, the replacement gives a closed integral chain of whole $b$ sides.

We identify the surviving terms. A tile whose $b$ is on a block with an $a,c$ owner has its $b$ label in the owner's coset. On a block without such owners the $b$ sides pair exactly, with their common label incident to both tile cosets. Two distinct components on opposite sides of this cut in the incidence tree can share a label only if the component outside $B_t$ is $F$ and that label is $t$. No tile of $B_t$ has an exterior side because the exterior labels all belong to the root coset and $t\ne0$ is on the far side of $F$.

Thus the resulting signed chain is exactly

* the negatives of the $b$ sides of $F$ with label $t$, and
* the $b$ sides of $B_t$ lying on blocks with $a,c$ owners in $F$.

In the first term two opposite $b$ sides of $F$ on a block with no owners cancel. A $b$ side of $F$ cannot lie on a block owned by $F$, because its class differs from $i$.

Let $Z_v$ be the signed coefficient of $w^v$ in the displacement of this chain divided by $b$. Then $\sum_v Z_v w^v=0$. The second term contributes only at $v\equiv i\pmod3$. The first term contributes the negatives of the signed $b$ counts of $F$ at $t$ in hand $A$ for $v\equiv i+2$ and in hand $B$ for $v\equiv i+1$.

## 2. Reduction and cyclic cost

By Gauss's lemma the finite Laurent polynomial $Z(x)=\sum_v Z_vx^v$ is divisible in $\mathbb Z[x,x^{-1}]$ by $fx^2-ex+f$, the primitive minimal polynomial of $w$. In particular, whenever $Z\ne0$, its two extreme coefficients are nonzero multiples of $f$. The chain then contains at least $2f$ whole sides counted before cancellation.

Modulo $L$ the divisor becomes $f(x^2+x+1)$. Upon reducing exponents modulo three, each monomial multiple contributes equally to all three residue classes. Thus the two signed hand counts of $F$ at $t$ agree modulo $L$. Their difference is exactly $P_t-Q_t$ because the lower $c$ side in hand $A$ contributes the sign of the tile and the lower $a$ side in hand $B$ contributes its negative. This proves the congruence for $t\ne0$. It extends to $t=0$ by summation, since $\sum_t(P_t-Q_t)$ equals $qJ$ in the finite case and zero in the infinite case.

Now $P_t-Q_{t+1}=J$ gives
$$
Q_{t+1}\equiv Q_t-J\pmod L.
$$
For finite $q$, let $D=\gcd(L,|J|)$. The nonnegative counts $\min(P_t,Q_{t+1})=Q_{t+1}+\min(J,0)$ run modulo $L$ through a single residue class modulo $D$, with each admissible residue appearing $qD/L$ times. Their sum is at least $q(L-D)/2$. Adding the compulsory $q|J|$ and twice this minimum gives the stated bound. For an infinite factor the congruence and finite support give the last assertion directly.
