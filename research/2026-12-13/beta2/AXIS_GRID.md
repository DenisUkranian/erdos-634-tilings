# Subtracting the apex grid from a cyclic row count

Assume the hypotheses of [AXIS](AXIS.md) and use the angle, signs and intervals of [the cluster bound](AXIS_CLUSTERS.md). In the convention reflecting $S$ to $R$ when needed, the exponent $23$ cannot occur on an $a,c$ side of any of the components used on the axis reaching $f$.

## 1. Equality in the cluster bound

The component $F$ containing that exponent would have lower exponents $-1$ and either $20$ or $23$. Since at most eight lower exponents are available in its class, its progression is exactly $-1,2,\ldots,20$ in this convention. Its subtree costs at least $16b$ by the cluster bound. All nonroot components together cost less than $18b$, and each costs at least $2b$ separately. Hence every nonroot component is in the subtree of $F$.

In particular $F$ must be the first component of the walk. Indeed the middle tile at the apex lies in a nonroot component whose coset contains the apex label of the root, so this component has no nonroot ancestor. Thus the axis is $R$ and we use the exponents as they stand, with $R=-w^{-1}$ and $L=w^{-3}$.

All descendant lower exponents lie in $[-1,20]$. To see this, at the induction step for $F$ let $p$ be its number of nonempty parts. The $8-p$ open gaps internal to the parts must be met by the child intervals. Those intervals have total weight less than $9-p$ since $F$ itself costs at least $2bp$. Hence all their weight is already required for these internal gaps. Any interval containing an integer below $-1$ or above $20$ would also meet an extra gap of the same progression, or contain only a lattice endpoint outside the range. In the latter case a singleton at such an endpoint has weight one and contributes nothing to the internal gaps. More explicitly, each interval must meet an internal gap and have no unused weight, so one extending to the left of $-1$ must meet $(-4,-1)$, and one extending to the right of $20$ must meet $(20,23)$. Either is impossible.

## 2. Total signed counts at the low levels

Write $A_j,B_j$ for the signed hand counts of lower exponent $j$ among all tiles and $g_h$ for the signed $b$ count of level $h$. Thus $g_h=A_{h-2}+B_{h-1}$. Signed length in each direction equals the oriented exterior length by cancellation on internal segments.

Every lower exponent below $-1$ must now belong to the root, hence is a multiple of three. At exponents $-5,-4,-2$ there are no $a,c$ sides, and no exterior contributions. Each of these directions admits only one hand of $b$ sides, so respectively
$$
 B_{-6}=0,\qquad A_{-6}=0,\qquad B_{-3}=0 .
$$
Here the last equation allows actual root $b$ sides of level $-2$, whose signed sum is zero. At exponent $-3$ no $b$ side is possible. Signed length therefore gives
$$
 c A_{-3}+a B_{-3}+a A_{-6}+c B_{-6}=2fc.
$$
Consequently $A_{-3}=2f$ and $g_{-1}=A_{-3}+B_{-2}=2f$. All $b$ sides at level $-1$ belong to the root.

## 3. Removing the known row counts

Apply [ROW_CUT, Sections 1–2](ROW_CUT.md#1-projection-and-the-two-banks) with row index $-2$. The combined signed count is $G_{-2}=g_{-3}+g_{-1}=2f$. There are only level $-1$ sides in this pair. The projection $Y$ onto the first coordinate in the basis $(w^{-3},w^{-2})$ has $Y(L)=Y(R)=1$. Take the orbit starting at $Y(O)$ and number its rows $Y(O)+ib\pmod f$.

In the known grid from [APEX](APEX.md) the vertices are $O+ibR+jcL$ and therefore have row $i$. The up triangle in column $i$ has its counterclockwise $b$ side along $w^{-1}$ from row $i+1$ to row $i$, and its complementary down triangle has the reverse side. The contributions to the row counts of ROW_CUT are exactly
$$
 P_i^{\rm grid}=f-i,\qquad Q_i^{\rm grid}=f-1-i\qquad(0\le i<f).
$$
They have constant difference one and $P_i^{\rm grid}-Q_{i-1}^{\rm grid}\equiv0\pmod f$ also at the cyclic wrap.

Subtract these contributions from the indicated orbit. The remaining counts are nonnegative, still have constant difference in each orbit and satisfy the same homogeneous row congruence. Their orbit constants sum to $G_{-2}/f-1=1$. The cyclic estimate of ROW_CUT applied to a nonzero orbit requires at least $f^2$ further tiles, all in the root.

Therefore the total number of tiles is at least $2f^2+16b$. This exceeds $4(3f^2-e^2)$ by $6(f^2-2e^2)>0$, a contradiction.
