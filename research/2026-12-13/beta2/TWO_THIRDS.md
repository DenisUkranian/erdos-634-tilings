# No scale-two beta tiling at or above two thirds

Let $0<e<f$ be coprime, $a=ef$, $b=f^2-e^2$, $c=f^2$, $d=f-e$, $L=f+e$ and $r=e/f$. Let the target have legs $2f^3$ and base $2e(3f^2-e^2)$, and the tiles have sides $a,b,c$. Reflections and T-junctions are allowed.

**Theorem.** A tiling requires
$$
\boxed{3e<2f.}
$$

We use the [component tree](FIBERS.md), [refined labels](ORIENTATION.md), [cut argument](AXIS_CLUSTERS.md) and [exterior estimate](ROOT_CURRENT.md). The [height descent](SPLIT.md) needs a negative correction on each axis. The corresponding orientations together require at least $16b$ tiles outside a reserved part of the exterior component, where at most $15b$ are available.

## 1. Two components to separate

Equality $3e=2f$ gives $(2,3)$, excluded by the [border test](EXACT_HEIGHT.md). Suppose $r>2/3$.

* $r<0.6706$, so $L/d>5$. In the [apex walk](AXIS.md) stop when one axis reaches $f$ steps. Its components follow a single chain away from the root. Every one is nonterminal by [the local descent](AXIS_COMPONENTS.md#2-each-prefix-component). The progression of lower exponents on $R$ contains $-1$, that on $S$ contains $-2$.
* By [the two possible totals](WINDOW.md), writing $\delta=3r-2>0$, the corrections on the axis reaching $f$ have either $x=-\delta$ or $y=-\delta$. Thus at least one correction has negative sign. On the other axis there are $t$ prefix steps with $0<t<f/60$. Its grouped parameter $n$ is zero by [SPLIT, Section 4](SPLIT.md#4-the-integer-margin). If $q\ge1$ then $y\ge1-r>0.329$, costing more than $0.09(0.329)$, whereas the first group already costs at least $0.09$ by the inequalities in WINDOW. Their sum exceeds $1/9$. Thus $q\le0$ and $x<0$.
* In the convention of $R$, the side indices $-3$ through $2$ have only positive signs by [the sign test](descent_check.py). A negative step requires an exponent $3h-1$ with $h\ge3$ or $h\le-4$. The lower exponent is this exponent or three less.

Mark each component of the walk whose progression reaches **at least 5 or at most $-13$** in the convention of its own ray. Each axis has a mark. Take consecutive marks $U,V$ of different axes in that order, with no intervening mark. Reflect if needed so that $U$ has the $R$ convention. Reflection sends a lower exponent $j$ to $-j-3$. It exchanges the two central root indices and preserves the tree, gaps and costs. Indeed if $i$ maps to $i^\prime\equiv-i\bmod3$, the second increments transform by the common multiplier $u^{-(i+i^\prime)/3}$ in that factor, with $u=-e/f\bmod b$ and $u^2=1$. One can perform the exterior estimate before reflection.

The lower progression of $U$ contains $-1$ and reaches $5$ or $-13$ (or farther). That of $V$ contains $-2$ and reaches $-8$ or $10$ (or farther). An intervening component of class $-1$ cannot reach $5$. We use this last fact even if its actual corrections do not use all available directions.

## 2. Accounting for a cut

We now count in units of **$2b$ tiles**. A charge of one means at least $2b$ tiles. Each occupied nonroot component costs at least one. For an integer interval $I$ use weight
$$
 \nu(I)=\left\lceil(\max I-\min I+2)/3\right\rceil .
$$
This dominates the number of gaps $(j,j+3)$ of any one class that $I$ meets, using integer points only. Each ordinary nonroot subtree has an interval cover of all its lower exponents of total weight at most its cost, by [the interval induction](AXIS_CLUSTERS.md#3-interval-induction).

For a gap in a nonroot component, take the sum of the local congruences on one side of it. Sum over the entire half-progression, with zero hand counts at unoccupied indices. In the notation of [the cut proof](AXIS_CLUSTERS.md#1-a-separate-balance-for-a-group-of-orientations), with class representative $i$ and $u=-e/f\bmod b$, the test is
$$
 \sum_{j=i+3m\ \text{on that side}} u^m(fA_{j,z}+eB_{j,z})=0\bmod b
$$
at each full label $z$. If it holds we can cut. Several valid cuts can be made simultaneously by differences. Every resulting nonempty part costs at least one. If the test fails, **at least two different labels** must violate it, since the sum over all labels is zero by the separate first moment at every lower exponent. At a nonattachment label a violation requires a descendant lower exponent in the open gap, by formula (2) of the cut proof.

For a component on the walk the same detection applies on the parent side **outside the gaps meeting $[-3,0]$**. Take the sum on the side away from the central index. For each included $j$ both $j+1,j+2$ are outside the exterior range $[-3,3]$. At the attachment, the negatives of the signed hand counts are the signed lengths in units of $b$ at these two directions on the complementary side of the tree. Indeed the only incidences across this cut are through the attachment. An owned block has all its $a,c$ sides in one component, and the $b$ sides on the other side of the cut share the attachment label. On an ownerless block opposite $b$ sides align. Internal cancellations on the complementary side and opposite pairs at the attachment therefore give the same boundary identity as for descendants. Only lower indices other than the two central root indices can contribute at these directions. They all have zero lower-arc endpoint measure, including in the root by [exterior telescoping](ROOT_CURRENT.md#1-current-on-the-exterior-component). Their four signed contributions at $h,\ldots,h+3$ are the integers $D_h,B_h,A_h,E_h$ of the cut proof. Its same substitution gives zero unless $h$ lies in the open gap. For the two central gaps we always allow a hit on the parent side.

## 3. The exterior side of the path

Let $z$ be the full label out of $U$ on the path to $V$. Let $\mathcal B$ consist of **all** child subtrees of $U$ attached there. The remainder contains $U$. We reserve part of the root as follows.

At the root, collect interval covers from all off-path children. Cut its progression whenever a gap is missed by all these intervals, except that we keep $-3,0$ together. The progression is unbroken since the initial leg edges supply $-3,0$, exterior owners can have only $-6,-3,0,3$, and internal joins change indices by at most three. For each proposed cut, take the outward side. At every full root label except the one leading along the path, the cut congruence follows from the same calculation as at a nonattachment label. Exterior directions have class zero, disjoint from the two classes of root $b$ edges. The separate first moments on the outward side supply the congruence at the omitted label too.

Reserve the root part containing $-3,0$. Each removed part costs at least one by the cut proof. Its population divided by $b$ is an integer of the same parity as its current by [the parity argument](ROOT_CURRENT.md#2-parity), applied to the part using its own congruence. After subtraction the remaining root phase difference is still divisible by $L$, its current has the original form with the constant reduced by the removed currents, and the up cells of the required grid at the prescribed index remain. Hence [the exterior lower bounds and parity](ROOT_CURRENT.md) hold with this new constant and the reserved population. In particular everything outside the reserve has at most $15b$ tiles.

Write $B$ for the cost of $\mathcal B$, and $A$ for the cost of everything outside the reserve and $\mathcal B$, including $U$. Thus
$$
 A+B\le 7.5. \tag{1}
$$

**Cover of the remainder apart from $U$.** We can cover all indices outside $\mathcal B$ and $U$, including the reserve, by intervals of weight at most $A-\operatorname{cost}(U)+2$. One distinguished interval contains $[-3,0]$. The intervals retain which incident label of $U$ they come from.

To see this, perform the interval induction of AXIS_CLUSTERS in the direction from the root toward $U$. At the root allow two free units for the central part. Indeed the hull argument needs one unit per part and one child interval hit for each internal gap in the part. Here the central part needs one additional unit for the gap between $-3$ and 0. Equivalently, in the hull calculation the $s-1$ internal gaps of that part are replaced by $s-2$, leaving the same bound with two free units. At each subsequent ancestor of $U$, take the incoming intervals and all off-path child covers. Cut whenever these intervals miss a gap. At every label except the full label leading to the next path component, Section 2 gives the congruence. The distinguished interval covers both special gaps for the parent side. At the omitted label sum the first moments as above. The ordinary hull induction now applies. Off-path branches at an omitted label can be included among the incoming covers even though no test at that label is needed. At $U$ stop before the hull operation, retaining the cover from the parent and adding the child covers away from $z$.

## 4. Cost on the side containing $U$

Write the progression of $U$ as $-1-3p,\ldots,-1+3q$ with step three and size $s=1+p+q$. Define two indicators
$$
 H=\mathbf1_{\{\mathcal B\text{ has a lower index in }\{0,1\}\}},\qquad
 J=\mathbf1_{\{\mathcal B\text{ has a lower index at least }3\}} .
$$
Then
$$
 A\ \ge\ s-\mathbf1_{\{p\ge1\}}-H\mathbf1_{\{q\ge1\}}
       +(1-J)\mathbf1_{\{q\ge2\}}. \tag{2}
$$

Count each interval hit at a gap separately. The distinguished interval already uses two of its weight on $(-4,-1),(-1,2)$, whether or not these gaps are internal to $U$. Cut $U$ at all valid internal gaps. An uncut gap requires two violating labels. Only one can be $z$. At a far gap this requires at least one paid interval hit from the cover in Section 3. At a central gap one hit may be free. If $H=0$ the upper central gap cannot have a violation at $z$, so blocking it needs another hit besides the free one. The number of parts plus the number of uncut gaps is $s$, proving the first three terms.

We record the endpoint observation used for the last term. If a component has maximal lower index $h\ge5$, some other component incident at a label of this component must have lower index at least $h-2$. Otherwise every $b$ side at this index (exponents $h+1,h+2$) pairs whole with the same hand and opposite sign within the index. No other component can own the block or supply an opposite $b$, by the list of exponents. Nor are these directions exterior. The pairs form parallelograms with boundary directions $h,h+3$. At direction $h+3$ all contacts are internal to this union, since a shared $a,c$ block has a common owner component and no other $b$ supplier is possible. A finite positive-area union cannot have its entire boundary parallel to $h$. The reflected assertion holds at a minimum $h\le-8$, with a supplier of index at most $h+2$.

Suppose now that $q\ge2$ and $J=0$. Any uncut gap above the two central ones requires **two** paid hits, giving the extra unit. If all such gaps are cut, the endpoint observation requires a supplier on the exterior side at an index at least 3. Its interval either meets an upper gap starting at 2 or higher, or is a singleton at a progression point there. Either way there is one unit of unused weight. This proves (2).

## 5. What an unsupported end costs

Suppose a nonroot component has $s$ occupied indices, minimum $l\le-8$ and maximum $v$, and **no other component incident at its attachment has lower index $\le l+2$**. Its subtree costs at least $s+1$. There is a reflected version for an unsupported maximum $v\ge5$ with no other incident index $\ge v-2$.

We give the stronger count needed below when $v\ge-2$ is in class $-2$. If $v=-2$, additionally charge one unit for a descendant index in $\{-1,0,1\}$. If $v=-2$ or 1, additionally charge one unit for a descendant index at least 3. These are separate charges, each made at most once.

Use the ordinary interval covers of the children. Assign each additional charge to one interval containing a witness. An interval meeting $g$ internal gaps of the progression has weight at least $g$ plus its assigned charges, plus one if it extends below $l$. Indeed internal gap hits use distinct gaps of the same class, and going below $l$ while meeting an internal gap also meets an external gap below $l$. For $g>0$ the left endpoint is at most $v-3g+2$, and an assignment on the right requires reaching at least $v+1$ for the first charge when $v=-2$, or at least $v+2$ for the second when $v=1$. Two assignments require reaching at least $v+5$. The formula for $\nu$ gives the bound in each case, also with a lower external gap counted as an extra hit. With no gap hits, two assignments require length at least two. An interval extending below $l$ and reaching an assigned point has ample length even without internal hits.

Cut at all internal gaps missed by the child intervals. The number of resulting parts plus the number of gaps hit is $s$. If there is no extra unit beyond $s$ and the assignments, then every hit gap has exactly one interval meeting it, no interval extends below $l$, and there is no spare singleton at $l$. This uses integer counts of parts and weights, even when actual costs are half-integral.

At index $l$ there are no unpaired $b$ sides at the attachment. Away from it a $b$ side without a matching partner in the component requires a descendant with lower index $l$, $l+1$ or $l+2$, since no descendant index is below $l$. Even for a partner of the same hand at index $l$ in another component, the covering interval must meet the first gap. Otherwise it is the unused singleton $[l,l]$. Hence there is at most one full label with nonzero signed hand counts at $l$. The individual first moment gives the separate cut congruence at that label. Thus if the first gap was hit, $l$ can still be cut off its part, adding one unit. If it was not hit, the paired parallelogram argument of Section 4 at the minimum applies directly. All contacts at exponent $l$ stay within the same index. This is impossible, proving the extra unit in both cases.

In particular for a subtree with a progression containing $-8,-5,-2$, let $H',J'$ indicate the presence anywhere in the subtree of an index in $\{-1,0,1\}$ and of an index at least 3 respectively. Then its cost is at least
$$
 3+H'+J',\qquad\text{increased by one if its minimum is unsupported}. \tag{3}
$$
For the bound without the extra unit use just the parts and assignments above. Reaching 1 or 4 in the component itself already pays the respective charge by the size of its progression.

## 6. The side containing $V$

A [separate two-coordinate lemma](THREE_INDICES.md) says that every nonterminal component with at least three lower indices has subtree cost at least four in our units. Thus $B\ge4$. If $p\ge4$ then (2) gives $A\ge4$ even if $H=1$, contradicting (1). We must therefore have $q\ge2$.

If $V$ reaches 10, then its progression has at least five terms. As $A\ge2$ by (2), (1) leaves room for just five whole units in $B$ and two in $A$. Necessarily $q=2$ and $V$ is the only child at $z$, since any other component outside its subtree in $\mathcal B$ would cost at least one. The highest index of $U$ is 5, so the top of $V$ is unsupported. Section 5 raises the charge to six, impossible.

Thus $V$ reaches $-8$. We claim
$$
 B\ge 3+H+J+\mathbf1_{\{p\le1\}}. \tag{4}
$$

First, the ordinary interval cover of $\mathcal B$ pays for $-8,-5,-2$ and whichever of $H,J$ are present. An interval containing $k$ of the chosen points has length at least $3(k-1)-1$, as the gaps between successive points are at least three except possibly one of size two. Therefore its weight is at least $k$. This proves (4) for $p\ge2$.

Let $p\le1$, so the minimum of $U$ is at least $-4$. If $\mathcal B$ consists just of the subtree starting at $V$, the minimum of $V$ is unsupported and (3) suffices. Otherwise the subtree of $V$ costs at least four by the separate lemma and there is at least one more component. We need only consider $H=J=1$ and $B<6$. In that case exactly one component $W$ lies in $\mathcal B$ outside the subtree of $V$. It costs less than two and therefore exactly one, by [the parity and current argument](ONE_RUN.md#1-cost-and-phases). The subtree of $V$ costs less than five.

* If $W$ is a sibling at $z$, it is a terminal component with just one index. If it supports the bottom of $V$ then both hits $H,J$ must come from the subtree of $V$, contradicting (3). Otherwise at least one hit comes from that subtree, which has an unsupported bottom, again contradicting (3).
* Otherwise $W$ lies on the walk strictly between $U$ and $V$. If the subtree of $V$ supplies both hits we already have a contradiction. Thus $W$ supplies a missing hit. In class $-1$ it cannot supply either, since it cannot reach 5 by the choice of consecutive marks. In class $-2$ it must reach 1. Because it costs one, none of its internal gaps can be cut. Therefore its only child subtree, that of $V$, must have a lower index strictly between $-2$ and 1. This gives $H'=1$ in (3). If $W$ reaches 4, its next gap also requires a hit strictly between 1 and 4. Such a hit at 2 or 3 charges the next gap, even if the index is 2. Indeed if $V$ reaches 4 the size already pays. If it ends at 1, the hit is in an external gap. If it ends at $-2$, the two hits are in two distinct external gaps. In each case the interval induction pays at least five. If $W$ does not reach 4, then the hit $J$ comes from the subtree of $V$ itself, and (3) gives five again.

This proves (4). Finally (2) with $q\ge2$ gives
$$
 A\ge4+p-\mathbf1_{\{p\ge1\}}-H-J .
$$
Adding (4) gives $A+B\ge8$ for every $p\ge0$, contrary to (1). $\square$

The [finite checks](two_thirds_check.py) verify the interval arithmetic, the two axial sign requirements and the final integer inequalities. The geometric and component arguments are manuscript proofs.
