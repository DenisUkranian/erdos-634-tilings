# One exceptional cell in the seven norm families

Consider a primitive, non-equilateral tile with positive integer sides
$$
 c^2=a^2+sab+b^2,\qquad s=1\ \text{or}\ -1,\qquad \gcd(a,b)=1.
$$
Its angle opposite $c$ is $120^\circ$ or $60^\circ$ respectively. No primality or relative size assumption on $c$ is needed. Put
$$
 \rho=e^{i\pi/3},\quad R=\mathbb Z[\rho],\quad
 \alpha=a+s b\rho,\qquad z=\alpha/c .
$$
A direction $\rho^j z^h$ has **height** $h$. The height of a tile is the common height of its $a,b$ sides. Its $c$ side has height one greater or one less. For a fixed height $h$ a **cell** is a translate $L$ of $z^hR$. We count the tiles of height $h$ whose vertices are in $L$. Each such tile belongs to exactly one cell at its height, since $cz^{\pm1}\in R$. No connectedness of the tiles of a cell is presumed.

**Theorem.** In any tiling in the table below, use the given rotation and put one target corner at zero. The only exceptional cell is allowed to be $(0,R)$. In every other cell the two sign populations defined in Section 3 are **separately divisible by $c$**. A nonempty such cell contains **at least $2c$ tiles**. In particular the exceptional population is congruent to $N$ modulo $c$. The total number of occupied cells is at most $1+\lfloor N/(2c)\rfloor$. All physical edge heights together have span at most
$$
 \boxed{\displaystyle 2+\left\lfloor\frac N{2c}\right\rfloor+
                 \left\lfloor\frac N{c^2}\right\rfloor .}
$$
Each height gives at most three unoriented directions. These are necessary conditions for actual tilings, allowing reflections and T-junctions.

The proof combines [whole-edge cuts](../../../docs/height-cut-area.md), [height divisibility](../../i120-global-oct7/HEIGHT_LEVELS.md), [joint-cell areas](../../2026-11-26/semiprimes/joint-cell-tree/MOMENTS.md), [line counts](../../2026-11-20/semiprimes/LINE_COUNTS.md) and [missing heights](../../closure-position-oct7/heights/HEIGHT_GAPS.md). The two key steps here are a single choice of exceptional cell for all seven rows and a short ideal argument for the one-block exclusion for both signs.

## 1. Normalization

We have $c>1$ and $\gcd(c,6ab)=1$. Indeed the norm is odd, and if $3\mid c$ then $3\mid a-s b$ and $c^2=(a-s b)^2+3s ab$ forces $3\mid ab$, impossible by primitivity. The direction $z$ has infinite order. Otherwise $z+\bar z=(2a+s b)/c$ would be a rational algebraic integer and $c$ would divide $2a+s b$. Squaring and using $(2a+s b)^2=4c^2-3b^2$ gives a contradiction. Thus the exponent $h$ is unique. The angle between the $a,b$ sides and the identity $cz=\alpha$ give the asserted tile heights. They propagate from an exterior edge to the whole tiling because positive-length contacts connect the tiles. A generic path inside the target avoids the finitely many vertices.

Put $p=a+2b$, $q=2a+b$ and $w=a+b$. Here are directed exterior triples up to a common positive integer multiplier, rotation and reflection. Products use $\rho^2=\rho-1$ and $z^{-1}=\bar\alpha/c$. The equilateral length $\ell$ in the primitive row is $ab$.

| Row | Three vectors summing to zero |
|---|---|
| E60 or E120 | $\ell,\ \ell\rho^2,\ -\ell\rho$ |
| F1 | $bw,\ -ab\rho,\ -bc\rho^{-1}z$ |
| I120 | $bp,\ bc\rho^2 z,\ -bc\rho z^{-1}$ |
| F2 | $c^2 z^{-2},\ bq\rho,\ -ap$ |
| F3 | $c^2 z^{-2},\ 3bw\rho,\ -cpz$ |
| F4 | $cwz,\ -ac z^{-1},\ -bq\rho$ |

The side lengths are the [classification triples](../../uniform-reduction/PROOF.md). The key property is that **each exterior length at height $j$ is divisible by $c^{|j|}$**, with at least one exterior side at height zero. In particular all target corners are in $R$. The proof applies to any triangle with this property.

## 2. Area in one cell

Fix $h\ge0$. Use the counterclockwise boundaries of all tiles with height at least $k$ for $k=h$ and $k=h+1$. In either case their sum as a geometric chain is
$$
 Q_k=B_{\ge k}+
 \sum_{\text{tile height }k,\ c\text{ height } k-1} e_c
 -\sum_{\text{tile height }k-1,\ c\text{ height } k} e_c ,
$$
where $B_{\ge k}$ consists of the selected **whole** exterior sides of physical height at least $k$ and $e_c$ denotes a directed whole $c$ side. Indeed, subtract the sum of all physical edges of height at least $k$ from the selected tile boundaries. Only the indicated crossing edges survive. Interior contacts in the physical sum cancel after subdivision, leaving $B_{\ge k}$. Each $Q_k$ is closed, meaning equality of arrivals and departures at every endpoint.

Rotate by $z^{-h}$. For $h>0$ all steps of $Q_h$ lie in the ideal $(c,\bar\alpha)$ and all steps of $Q_{h+1}$ lie in $(c,\alpha)$. Even the whole exterior steps of either chain lie in $cR$ in this frame, by the length property. For $h=0$ and $L\ne R$, first discard the exterior arrows **when restricting to $L$**. Both their endpoints lie in $R$. In this case the crossing arrows in each chain still lie in the stated ideal.

In detail, restrict each whole-arrow list to the endpoints in a fixed translate $L$ of $z^hR$ before taking areas. Each arrow has both ends in the same translate, so both restricted lists are closed. The difference $Q_h-Q_{h+1}$ on that translate is the boundary of the tiles counted at $(h,L)$. To see this, the exterior difference retains just physical height $h$. The remaining arrows are the $c$ sides of height-$h$ tiles minus the $c$ sides of neighboring levels occurring at physical height $h$. On each straight block of physical height $h$, all endpoints of the whole edges on both banks are integral steps from the same end, since every edge length is integral. They are in a single translate. This also holds on an exterior side. Thus the missing $a,b$ sides are recovered by cancellation in that very translate, even if subdivisions on opposite banks differ. Intersection points that merely subdivide a straight arrow are not extra endpoints in the whole-arrow list.

Both ideals have index $c$ in $R$. For example, the quotient by $(c,\alpha)$ sets $\rho=-s a/b\bmod c$, a root of $X^2-X+1$ by the norm identity, and leaves precisely $\mathbb Z/c\mathbb Z$. Decompose the restricted closed lists into walks. In the basis $1,\rho$ the doubled signed area of each walk is divisible by $c$, by translating its origin to zero and taking determinants in the ideal. This applies to the difference of the lists too. Each selected tile contributes $ab$ in these units, so $c$ divides the cell population. For $h<0$ use the reversed height order and exchange $\alpha,\bar\alpha$.

## 3. Why one block cannot occur

Use the character $\chi(\rho^j z^h)=(-1)^j$ on directed edges. With every tile oriented counterclockwise, its sign is the character on its $a$ side. The character on its $b$ side is $-s$ times this sign, since the turn at their common vertex is $60^\circ$ or $120^\circ$. Let $G$ be the sum of tile signs in the chosen nonexceptional cell.

On each supporting line of physical height $h$, lengths weighted by the direction character cancel on the interior. Any $c$ side contributes a multiple of $c$. So does any exterior term, since at $h=0$ the height-zero exterior edges belong to the exceptional translate and otherwise $c\mid c^{|h|}$. Using the same block argument for the cell and summing lines gives $(a-s b)G\equiv0\bmod c$. Since $(a-s b)^2\equiv-3s ab\bmod c$, we have $c\mid G$. Together with Section 2 and oddness of $c$ this proves separate sign divisibility.

Suppose exactly $c$ tiles occur. They all have the same sign. Take the $r$ distinct lines carrying their $a,b$ sides. On any used line let $M,L'$ be the counts of these two sides. Then
$$
 aM-s bL'\equiv0\bmod c,\qquad
 \sum M=\sum L'=c,\qquad M,L'<r .
$$
Indeed, an ordered pair of supporting lines for $a$ and $b$ fixes their intersection. The two possible sectors of the required opening angle are opposite and give opposite signs. At most one is available, and identical placements cannot overlap. This proves both strict bounds.

Now $M+\rho L'$ is in the kernel of evaluation at $\rho=-s b/a\bmod c$. This is again an ideal of index $c$. The norm $x^2+xy+y^2$ is Euclidean by rounding both coordinates of a quotient, giving squared error at most $3/4$. Thus the ideal has a generator $u+v\rho$ of norm $c$. Rotate by a unit to take $u,v\ge0$. If necessary, interchange the coordinates on every line by the map $x\mapsto\rho\bar x$, replacing the ideal by its conjugate. We may take $u>v$ since $3\nmid c$.

Use the ideal basis $(u,v),(-v,u+v)$. Each line gives integers $x,y$ with
$$
 (M,L')=x(u,v)+y(-v,u+v),\quad
 x=\frac{(u+v)M+vL'}{c},\qquad y=\frac{uL'-vM}{c}.
$$
In fact $v>0$, since an integer generator $u>1$ could not divide the kernel element with coordinates $(s b/a\bmod c,1)$ before the possible interchange, or its swapped version afterwards. Hence $x\ge1$ on every used line. Summing gives
$$
 r\le\sum x=u+2v,\qquad \sum y=u-v>0.
$$
Some line has $y\ge1$, forcing $L'=vx+(u+v)y\ge u+2v\ge r$, a contradiction.

## 4. Missing heights and the span

If $h>0$ is unoccupied, use $Q_{h+1}$ again. There is no negative bank. The remaining crossing steps and the exterior steps are all in $cR$ after rotation by $z^{-h}$. Thus $c^2$ divides the population strictly above $h$. The reflected statement holds at every missing $h<0$.

Adjoin zero to the set of occupied tile heights. A side of height zero has a tile of height $-1,0$ or $1$ incident to it. Adjacent tiles differ in height by at most two. Hence there cannot be consecutive missing integers inside this augmented span. Successive gaps on one side of zero give strictly nested tails. Taking differences, and including the last tail, assigns at least $c^2$ disjoint tiles to each gap. The two sides of zero are disjoint as well. There are at most $\lfloor N/c^2\rfloor$ gaps and at most $\lfloor N/(2c)\rfloor$ occupied nonzero heights. The span of the augmented set is bounded by their sum. Allow one further step at each end for the $c$ sides. This proves the theorem. $\square$

For example, the I120 instance $N=154$, $(a,b,c)=(8,7,13)$, admits at most six occupied cells. No height between zero and an occupied height can be missing. The numerical population $(141,13)$ at heights $(0,1)$, which passed divisibility alone, is ruled out. Other inventories remain possible under this test.
