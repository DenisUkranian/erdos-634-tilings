# A quartic obstruction at beta scale two

Let $0<e<f$ be coprime. As in the [scale-two setup](README.md), write $a=ef$, $b=f^2-e^2$, $c=f^2$, $d=f-e$ and $L=f+e$. Allow reflections and T-junctions.

**Theorem.** If the isosceles triangle with legs $2fc$ and base $2e(3f^2-e^2)$ is tiled by triangles with sides $a,b,c$, then
$$
\boxed{4e^4-11e^2f^2+4f^4>f(2f^2-e^2).} \tag{1}
$$
In particular $r=e/f<\sqrt{(11-\sqrt{57})/8}=0.65671\ldots$. The result is a necessary condition. It uses the earlier manuscript lemmas linked below.

## 1. The two directions of the walk

By [the exclusion at two thirds](TWO_THIRDS.md), $3e<2f$. For $f\le4$ substitute directly. For $f\ge5$, equality in (1) is impossible since it would give $f\mid4$ by coprimality. If $r<13/20$, the decreasing polynomial $4r^4-11r^2+4$ exceeds $2661/40000$ and $31\cdot2661>80000$. This proves (1) for $f\ge31$ in this interval. Direct substitution for $5\le f\le30$ gives the same result.

Assume (1) fails and $13/20\le r<2/3$. Write $u=1-r$, $\lambda=1-r^2$, $H=3r^2-r^4-1$ and $D=1-2r^2\le0.155$. Use the simultaneous extremal descent of [SPLIT §1](SPLIT.md#1-prices-and-coordinates) for the [apex walk](AXIS.md) up to the first $f$ steps on a single axis, called the long axis. The other axis has at least one step by [the first-ray theorem](FIRST_RAY.md). These labels and the prices apply to all prefix components. Since [the exterior estimate](ROOT_CURRENT.md) allows six lower indices per class, the side indices $h$ in their own ray convention lie in $[-5,6]$.

The prices of positive types I, II and negative types I, II, in units of $c$, are at least
$$
 H,\qquad rH,\qquad 2H,\qquad 2rH.
$$
Indeed $0<H\le11/81$ by monotonicity. At $h=2,-3$ the positive prices are at least $H,rH$ by [AXIS_COMPONENTS §4](AXIS_COMPONENTS.md#4-a-further-angular-test). Omitting these two indices, the one-box sign test of [DESCENT](DESCENT.md#3-exact-arithmetic-certificate) on this interval gives prices above $0.422,0.466,0.282,0.200$ respectively. Only positive types occur for $-3\le h\le2$. On $-2\le h\le1$ the positive prices exceed $0.422$ and $0.466$ respectively.

Write $(x,y)$ for the signed totals of continuation steps divided by $f$ in any one component or group that contributed $zf$ prefix steps. Using the two label coordinates,
$$
 x=n-z+uq,\qquad y=-rn+uq
$$
for integers $n,q$. For the whole long axis, $z=1$, and its continuation cost in units of $fc$ is at least $(3\lambda-1)H$. Indeed for $n+q\ge3$ use $x+ry=\lambda(n+q)-1$. For $n\notin\{0,1\}$ use $r|x-y|=r|(1+r)n-1|>3\lambda-1$. For $n=0$ and $q\le2$ the minimum of $[x]_++r[y]_++2[-x]_++2r[-y]_+$ occurs at $q=2$ by monotonicity and is $2(2r-1)+2ru$. For $n=1$ and $q\le1$ the minimum occurs at $q=1$ and is $u+2r(2r-1)$. Both are at least $0.74$, whereas $3\lambda-1\le0.7325$.

If any one component of the short axis has no negative correction, then $n+q\ge1$ since $x+ry=\lambda(n+q)-z$ and $z>0$. Including that component's prefix its cost is at least $z+(\lambda-z)H\ge\lambda H+(1-H)/f$. The total after charging the first $f$ steps would therefore satisfy
$$
 D\ge(4\lambda-1)H+(1-H)/f.
$$
But $1-H=\lambda(2-r^2)$ and $D-(4\lambda-1)H=\lambda(4r^4-11r^2+4)$, so this would give (1) since equality is impossible. Thus every short-axis component has a side index $h\ge3$ or $h\le-4$, forcing its lower progression in the reflected convention to reach $5$ or $-13$.

For every long-axis component one must have $h\ge2$ or $h\le-3$. Otherwise all corrections are positive. For $n\le0$ nonnegative $x$ gives $q\ge1$, hence $y\ge u$. For $n\ge1$ nonnegative $y$ gives $q\ge2$, hence $x\ge2u$ since $z\le1$. Either case exceeds the available budget since $0.466u>D$ and $0.422\cdot2u>D$. After orienting the short axis as $R$, every long-axis component therefore reaches lower exponent $-5$ or $7$ in the common convention.

## 2. The entire area allowance is needed

Use units of $2b$ tiles. Each prefix component is nonterminal by [AXIS_COMPONENTS §2](AXIS_COMPONENTS.md#2-each-prefix-component). The successive distinct components form a chain down the refined tree. Each has steps on just one axis. Let $U$ be the **first** short-axis component. The last step is on the long axis, so there is a later long-axis component $V$. Orient the short axis as $R$ for the following count. Reflection changes a lower index $j$ to $-j-3$ and preserves the tree and costs, as in [TWO_THIRDS §1](TWO_THIRDS.md#1-two-components-to-separate).

Let $z$ be the full label of $U$ leading to $V$ and $\mathcal B$ the forest of **all** child subtrees of $U$ at $z$. Use the same root reserve, costs $A,B$ and indicators as in [TWO_THIRDS §§2–4](TWO_THIRDS.md#2-accounting-for-a-cut). Specifically $B$ counts $\mathcal B$ and $A$ counts everything outside this forest and the reserve, including $U$. The reserve retains the two central root indices. Its current and parity estimates now give $A+B\le13/2$ by [ROOT_CURRENT §5](ROOT_CURRENT.md#5-consequences), using $r<2/3$. The cut and interval arguments themselves are unchanged. Denote by $I,J$ the indicators that $\mathcal B$ contains an index in $\{0,1\}$ and an index at least $3$, respectively.

Write the progression of $U$ as $-1-3p,\ldots,-1+3q$. Section 1 gives $p\ge4$ or $q\ge2$. The [bound on the side containing $U$](TWO_THIRDS.md#4-cost-on-the-side-containing-u) gives
$$
 A\ge 1+p+q-\mathbf1_{p\ge1}-I\mathbf1_{q\ge1}+(1-J)\mathbf1_{q\ge2}. \tag{2}
$$
Meanwhile
$$
 B\ge 2+I+J,\qquad B\ge3. \tag{3}
$$
Indeed the progression of $V$ contains $-2$ and reaches $-5$ or $7$. In the first case take $-5,-2$ and one witness for each of $I,J$ present. Their spacings are at least three except possibly one of size two. Thus any interval containing $k$ of the chosen points has weight at least $k$. In the second case use $-2,1,4,7$. This proves the first bound by the interval cover theorem. If $B<3$, its floor would have to be two, so the [equality lemma](SATURATION.md) applies. Then the two indices of $V$ alone cost two and a child costs at least one more, impossible.

If $p\ge4$, (2) gives $A\ge4$. Thus $q\ge2$, and now (2)–(3) force
$$
 p\le1,\qquad q=2,\qquad
 \lfloor A\rfloor=4-I-J,\qquad \lfloor B\rfloor=2+I+J.
$$
In particular the packed indices in (3) meet the hypothesis of the equality lemma. **Every index in each component of $\mathcal B$ has exactly $d$ departures of each sign at every phase.**

## 3. Which axis starts the walk?

We record explicitly two consequences of equality in the integer charges of (2). The possible gaps in $U$ are the optional $(-4,-1)$, the middle $(-1,2)$ and the upper $(2,5)$. The parent side of $U$ means everything outside the subtree of $U$, with the reserve omitted from its cost. All its contributions to $U$ are at the same attachment label. Other than $\mathcal B$, the remaining child subtrees will be called the other children.

* The optional gap saves at most one unit in the part count, already allowed for in (2). Each uncut gap needs two violating labels. At the middle gap, if $I=0$, an uncut gap needs at least one interval hit from the other children, since at most one violation is at the attachment. This restores the unit lost by failing to cut. If $I=1$ we already allow that loss.
* For the upper gap, if uncut, at least $2-J$ hits from outside $\mathcal B$ are needed. At most one can come from the parent side. A parent-side hit requires an actual lower index in $(2,5)$ by [the attachment test](TWO_THIRDS.md#2-accounting-for-a-cut). If the gap is cut and $J=0$, an incident supplier at an index at least $3$ is required by [the endpoint observation](TWO_THIRDS.md#4-cost-on-the-side-containing-u). It costs one unit, again with at most one use of the parent side.
* These charges are simultaneous. For the other children use their ordinary covers. Hits at the two gaps use distinct units of interval weight. In the supplier case a point in $\{0,1\}$ and one at least $3$ also require two units. For the parent side the two central gaps are allowed for free. Any use at the upper gap or for the supplier costs at least one, since the [parent-side cover](TWO_THIRDS.md#3-the-exterior-side-of-the-path) must include $[-3,0]$ and a point at least $3$, of combined weight at least three, with only two free units.

Adding the part count of $U$ gives $4-I-J$ as in (2). Therefore the parent side can cost at most one and a half. If it costs at least one, it **must** supply an index at least $3$. Also no other child subtree can contain $-2$. An interval containing $-2$ needs an additional unit beyond the middle and upper charges. Indeed the distances from $-2$ to the middle witness and from the middle witness to the upper witness are both at least two, and the distance from $-2$ to an upper witness alone is at least five.

Suppose the walk began on the long axis. Its first component $F$ would be on the parent side. Every nonempty component or cut-off root part costs at least one and a cost strictly between one and two is impossible by the parity and current bounds. Thus $F$ costs one, there are no other paid parts on that side, and the root reserve has only $-3,0$ because there are no off-path children at the root. In particular $F$ is immediately before $U$. Its progression contains $-2$. To supply an index at least $3$ it must reach $4$. But the gap $(1,4)$ in $F$ can be cut. The outward test uses exponents at least $5$ for the signed $b$ counts, beyond all contributions of the two central root indices. Thus the attachment cannot violate it. There is at most one other label with descendants, the label leading to $U$, and a single violation is impossible. Two parts would cost at least two, a contradiction.

## 4. The first straight bank

The first axis is therefore the short one and $U$ is its initial component. On the bank of the first ray use [FIRST_RAY](FIRST_RAY.md) up to its $f$-th $b$. All its $c$ edges are in $U$ since there is no earlier common breakpoint. By [RUN_COUNTS §2](RUN_COUNTS.md#2-distinct-branches) the successive runs of $b$ start child subtrees at distinct nonattachment labels of $U$, each containing $-2$. The first such run starts at the turn of the walk, so it is at $z$. Section 3 excludes any other one. The word is consequently
$$
 C_1^m B_1^f .
$$

The $f$ consecutive $B_1$ tiles have horizontal step $bR$, transverse step $cS$ and lower index $-2$. Their internal junctions have the standard down cells by [FIRST_RAY §4](FIRST_RAY.md#4-reaching-the-f-th-b-edge), since all the tested widths are below $f$. Each such down cell joins the preceding up cell across its $a$ and the next up cell across its $c$. Thus all $f$ up cells lie in the same component of $\mathcal B$. Their $b$ endpoints have the same label $z$ since each $b$ increment is trivial. They are translates with the same sign of lower arc. This forces at least $f$ departures of one sign at one phase of a single index. Section 2 permits just $d=f-e<f$. This proves (1). $\square$

[Arithmetic verification](quartic_check.py) checks the sign bounds, the polynomial calculation, the integer charges, the local table at a phase drop and the small denominators. The geometric walk and the component-tree lemmas are manuscript arguments.
