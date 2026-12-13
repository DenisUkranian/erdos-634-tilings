# A componentwise descent at beta scale two

For coprime $0<e<f$ write $r=e/f$, $d=f-e$, $L=f+e$, $b=f^2-e^2$ and $c=f^2$. Assume $T_2(e,f)$ admits a tiling. As throughout, allow reflections and arbitrary T-junctions.

**Theorem.** Every such pair satisfies
$$
\boxed{5000e+1219<3353f.}
$$
The new geometric step excludes the simultaneous use of two inexpensive directions in a single component of a particular walk. They cannot be assigned to different components at the same price either.

If $3e<2f$, use $e\le 2f/3-1/3$. Equality $3e=2f$ leaves only $(2,3)$, excluded by [the border bound](EXACT_HEIGHT.md). By [the previous descent](DESCENT.md) we now work entirely in
$$
 2/3<r<33547/50000.
$$

## 1. Prices and coordinates

Use the [apex walk](AXIS.md) until one axis reaches $f$ steps. Call this the first group of steps, and call the $t$ steps on the other axis the second group. The axis that reaches $f$ need not be the initial ray. By [the first-ray theorem](FIRST_RAY.md) the walk must turn, so $t\ge1$. A component can occur on only one axis because the two classes differ. Successive distinct components form a chain down the tree, since every step in one factor on the same axis advances one unit in the same direction and there are fewer than $L$ such steps. The first component $F$ starts at the apex label of the root. It supplies the whole initial run $C_1^m$ on $R$ by the absence of common breakpoints in the first-ray theorem. Here $m\le b/f$.

Project to the direct product of the pairs for **all** these components. Use the simultaneous [extremal descent](AXIS_COMPONENTS.md#1-labels-and-descent) from the endpoint. Reflect the $S$ exponents into the $R$ convention. Each descending step costs height for just one component. In units of $fc$ the available total is at most
$$
D-t/f,\qquad D=1-2r^2 .
$$

For a component with $zf$ prefix steps let $x,y$ be the signed counts of types I and II in its continuation divided by $f$. The two coordinates give
$$
 x=n-z+(1-r)q,\qquad y=-rn+(1-r)q,\qquad n,q\in\mathbb Z. \tag{1}
$$
The same formula holds for a group by summing all four quantities. We use $n,q$ only for these walk parameters below.

A side index $h$ means exponent $3h-1$ in the reflected convention. For each prefix component $h$ belongs to $[-6,7]$ by [the root bound](ROOT_CURRENT.md), since its lower progression contains $-1$ and has at most seven terms. The following strict lower bounds for prices in units of $c$ follow from [the rational sign test](split_check.py). Each decimal here is exact.

| Indices | positive I | positive II | negative I | negative II |
|---|---:|---:|---:|---:|
| All | 0.1358 | 0.09 | 0.278 | 0.185 |
| Omit $-4$ | | | | 0.418 |
| Omit $2$ | 0.1795 | | | |

Thus for prices $p_1,p_2,q_1,q_2$ in this order the normalized cost is bounded below by
$$
 C(x,y)=p_1[x]_++p_2[y]_++q_1[-x]_++q_2[-y]_+ .
$$

## 2. When one component uses six lower indices

Suppose a prefix component $G$ other than $F$ uses both $h=-4$ and $h=2$. Its progression then contains at least six lower indices. The [cluster estimate](AXIS_CLUSTERS.md) charges at least twelve units of $b$ to its subtree. The entire population outside the root is at most fifteen units by ROOT_CURRENT. Every other component costs at least two and a cost of three is impossible by [the phase argument](ONE_RUN.md#1-cost-and-phases) since $L/d>5$. Consequently $F$ costs exactly two, $G$ is its only child, and all nonroot components are in the subtree starting at $F$. In particular the only nonroot coset adjacent to the root coset through a label is $F$ through the apex label.

**Claim.** The only possible lower indices in the root are $-3,0$.

Indeed the root size $N_R$ satisfies
$$
 N_R\le N-14b=10e^2-2f^2<L^2,\qquad N=4(3f^2-e^2).
$$
At every full root label other than the apex label the root's $b$ edges pair with opposite edges of the same hand. There is no other incident component there and the root's $b$ edges cannot be exterior because of their classes. At an index $j$ other than $-3,0$ the lower arcs of the root have zero endpoint measure by the exterior calculation in ROOT_CURRENT. This holds in both coordinates, since the three exterior endpoints telescope in the same order. In particular the signed hand counts vanish off the apex label. The cyclic estimate and second moment of [the cut law](AXIS_CLUSTERS.md#2-the-cost-of-a-nonempty-part) therefore apply to this index alone. The mixed term vanishes at the apex by translating it to zero. A nonzero current costs at least $L^2$, so the current vanishes and the index if occupied costs at least $2b$.

At each such index zero current gives zero total signed hand difference. As this difference already vanishes off the apex label, it also vanishes there. Subtract all these indices. The remaining root counts still satisfy the congruence and recurrence of ROOT_CURRENT with unchanged current parameter. All the up cells of the prescribed apex grid have index $-3$ and remain. Thus the same proof gives at least $L^2-2Ld+2d^2$ remaining tiles, the least of the three bounds there since $d/L>1/6$. But
$$
 N-14b-(L^2-2Ld+2d^2)=b+2L(3e-2f)<2b
$$
since $7e<5f$. This proves the claim.

**Restriction on $F$.** In the original $R$ convention, the only possible lower indices of $F$ are $-4,-1,2$. To see this, take an index $j\equiv-1\bmod3$ outside that set. The two $b$ directions $j+1,j+2$ lie outside $[-3,3]$. At the attachment of $F$, these sides cannot be on the exterior or meet any root edge in the same line, by the claim. No descendant of $F$ is incident at its attachment. Thus the signed hand counts here vanish. Indeed an $a,c$ owner of such a block would have to share this label, and $F$ itself is of the wrong class to be that owner. In the absence of owners the $b$ edges align and pair.

The only other label where the signed counts could be nonzero is the attachment of $G$ in $F$. It has nonzero phase since $0<m<L$. At $j$ the constant current vanishes. Otherwise cutting the projected $L$-cycle at zero and the child phase gives at least $L^2/2>2b$ arcs by [the interval estimate](../global/DOUBLE_THREE.md#4-how-much-area-a-branch-consumes). This estimate uses only opposite pairs off the two cuts and zero endpoint measure. The total signed hand difference at $j$ is therefore zero, so the counts at the child label are equal. Their common value is divisible by $d$ by the first moment. The projected forward and backward counts are equal at every phase and hence constant. Their value is strictly below $d$ since $F$ costs two and has the distinct occupied index $-1$. Thus the signed counts vanish at the child as well. The separate second moment would charge at least $2b$ to $j$ alone, impossible.

It follows that the side indices of $F$ belong to $\{-1,0,1,2\}$, where **only positive types occur** by the signed sine test. This is the consequence of the six-index assumption we will need.

## 3. Removing the cheapest negative type II

Take totals in (1) for the first group, so $z=1$. We prove that **when $(n,q)=(1,2)$**, we may replace the price for negative II by $2/5$ in the lower bound on this group's cost.

For each component, $|x-y|=|(1+r)n-z|$. A component with $n\le-1$ or $n\ge2$ alone costs more than $0.09(1+r)>1/9$. Hence every $n$ is zero or one. Each $q$ is nonnegative. For $q\le-1$ and $n=0$ the two negative costs total at least $(0.278+0.185)(1-r)>1/9$. For $n=1$ the second coordinate alone costs at least $0.185$.

There is a unique first-group component $G$ with $n=1$. It must have $q=2$. Otherwise $y\le1-2r<-1/3$ in that component and some other first-group component contributes at least $1-r$ positive II. Together with the net positive I amount $2(1-r)$ the price is at least
$$
0.185/3+(0.09+2(0.1358))(1-r)>1/9.
$$
Thus $G$ supplies the entire net negative II amount, and its positive I amount is at least $2(1-r)$. It must use $h=2$, since $0.1795\cdot2(1-r)>1/9$. It cannot be $F$ since then its $z\le1-r^2$, and its positive I cost alone is at least $0.1358(r^2+2(1-r))>1/9$.

Suppose $G$ also uses $h=-4$. By Section 2 it is the immediate child of $F$, hence is on $S$ because the first change to $S$ uses a new factor. The initial component $F$ is therefore in the second group. Its $z=m/f$ is positive and at most $t/f\le D<1/9$. All its correction steps have positive types. If its $n=1$ then $x-y=1+r-z$ costs more than $0.09(1+r-1/9)>1/9$. If $n=0$, then $x\ge0$ requires $q\ge1$, so this component costs at least $0.09(1-r)$. The first group already costs at least $2(0.1358)(1-r)$, again exceeding $1/9$ together. This contradiction excludes $h=-4$ in $G$, so the negative II price there exceeds $0.418$. This proves the asserted replacement.

## 4. The integer margin

The second group costs at least $0.278/f$ in the continuation. In fact $|x-y|\ge t/f$ for the grouped pair. For $n\ne0$ the minimum price $0.09$ times $1+r-t/f$ already exceeds $1/9$. For $n=0,q\le0$ use the negative I price. For $n=0,q\ge1$ use $x\ge1-r-t/f>0.21$ and $y\ge1-r>0.329$, which together cost more than $0.278t/f$ since $t/f<1/9$. Thus the prefix and continuation of this group together cost at least $1.278t/f$.

For the first group the [rational checker](split_check.py) proves
$$
 C(x,y)>D-\frac{131}{25}\max(0,3353/5000-r)
$$
throughout the closed interval $[2/3,33547/50000]$, with the above replacement only for $(1,2)$. It uses the polynomial coefficient bounds of [DESCENT](DESCENT.md#3-exact-arithmetic-certificate) on 513 subintervals. For $n\le-1$ or $n\ge2$ it uses the difference of coordinates. For $n=0,1$ the integer parameter $q$ need only range over $0,\ldots,4$ since the cost is monotone outwards beyond these endpoints.

Consequently $r<3353/5000$ and
$$
 \frac{1.278}{f}<\frac{131}{25}(3353/5000-r).
$$
As $1.278>(131/25)(1219/5000)$, the theorem follows. $\square$
