# No double-angle tiling at scale four

**Theorem.** For every coprime pair $u<v<2u$ the triangle $\Omega_4$ has no tiling. Use the tile, target and component notation of [the scale-three proof](DOUBLE_THREE.md). By [the sharpened estimate](DOUBLE_FOUR_SHARP.md) it suffices to study
$$
3<R=L/d\le37/11,\qquad L=u+v,\quad d=v-u,\quad b=dL .
$$

Use [the refined labels](DOUBLE_FOUR_EDGE.md#refined-labels) throughout. We use the [reflection bound](DOUBLE_FOUR.md) (4), the [integral bounds and residue sums](DOUBLE_FOUR_BAND.md) (7)–(12), and the [single-label estimate](DOUBLE_FOUR_SHARP.md) (15). At an active label write $B_t=Rb_t$. Call it small if its whole branch costs two. We use two further lemmas, [the moment and square estimate](DOUBLE_MOMENT.md) and [small branches](DOUBLE_FOUR_SMALL.md). The latter is needed only for $(r,p,k)=(3,1,7),(4,1,10),(4,2,8)$ when all active labels are small.

## 1. Budget and signs

A component has cost $k$, unsigned winding $r$ and $p$ active labels. Thus $k>3r/(p+1)$ with $k\equiv r\bmod2$. Each subtree costs at least two, and at least three branches start at the root. Thus any subtree costs at most twelve and $p\le5$. The entries are the least permitted $k$.

| $r$ | $p=0$ | $1$ | $2$ | $3$ | $4$ | $5$ | minimum $k+2p$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
|0|2|2|2|2|2|2|2|
|1|5|3|3|1|1|1|5|
|2|8|4|4|2|2|2|6|
|3|11|5|5|3|3|3|7|
|4|14|8|6|4|4|4|10|
|5|17|9|7|5|5|3|11|
|6|20|10|8|6|4|4|12|

For $r\ge7$ one has $k+2p>12$. Since every active label accounts for at least one child, $\sum_F(k_F+2p_F-2)\le16-6=10$. The positive windings must sum to an even integer at least four. The possible lists are
$$
 (6),\quad(3,3),\quad(4),\quad(3,1),\quad(2,2),\quad(2,1,1).
$$
For a union of child subtrees attached through the same label the costs and windings add. In each of the first two lists the budget is tight. Take a deepest positive component. Its active labels are all small since all zero components cost two and have no active labels, with children charged separately. By the capacity proof of (5), reversing according to each current sign, each small label has capacity at most one since the sum of absolute jumps is at most $L$. Hence
$$
 k\ge(R/r)((r-p)^2+p)
$$
when $p\le r-1$, by minimizing the sum of squares with $p$ entries bounded by one and one unrestricted entry. For $r=6$, $p=1,2,3,4$ this exceeds $12-2p$. For $r=3$, $p=1$ this exceeds five. This excludes the first two lists. All remaining currents are aligned by the target polynomial.

## 2. A cost-four branch of zero winding

We claim that $|E_i|\le2$ for every residue. This holds for a leaf and for two cost-two leaves by the leaf estimate. Otherwise a component of cost two has one child of cost two. A zero child polynomial or a label projecting to phase zero is already covered by the projected leaf argument in [the refined tree proof](DOUBLE_FOUR_EDGE.md#refined-labels).

For a nonzero phase with no jump ($a_t=b_t=0$ and every individual jump zero), (11)–(12) give the claim. Otherwise the two jumps have the same sign and magnitudes $u,v$. Reverse all cyclic indices and swap the two directions if necessary to make them positive. Put the label at phase $L-s$ with $1\le s<L$. The zero-current recurrences give
$$
 2b=2Ls+2L\sum_j P_{j,0},\qquad s\le d .
$$
Thus for the jump of size $u$, $0\le P_{j,0}\le d-s$. The [moment lemma](DOUBLE_MOMENT.md) puts the label in its square (the $q$ of (17) is this $P_{j,0}$ since (17) reverses the phase once more). Put $C_0=\sum_j(|A_{j,0}|+|B_{j,0}|)$ for the attachment counts. If $s=d$, (17) gives $x=0$ and we use the endpoint case of (21). The square estimate (21) applied to the set of all occupied lower exponents, including the full attachment contribution, gives
$$
 2b\ge LC_0-L^2+2Ls+(2L/d)u(d-s)\ge LC_0-L^2+2Ld.
$$
Hence $C_0\le L$. In the proof of (11) the signed sum at the attachment itself (before grouping all refined labels of phase zero) gives $|E_i-E_{i+1}|\le C_0/d\le R$ for the initial class $i$. The remaining residue receives only the child contribution, of absolute value at most one. Since all three sum to zero, each has absolute value at most $(R+1)/2<3$. Integrality proves the claim.

## 3. Small positive subtrees

A winding-one subtree costs at least five. At cost five it is a leaf by the two-jump calculation in Section 3 of [the band proof](DOUBLE_FOUR_BAND.md), which uses only $R>3$. All $|E_i|\le3$, so $B_t<0$ when it is a branch by (10).

Winding two costs at least eight. The only possible subtree of cost six with winding two has $r=2$, $k=4$ and one small active label, excluded by (8) giving $k\ge(3R-1)/2>4$. Two positive components would need at least $5+5-2=8$.

Winding three costs at least eleven. Assume otherwise and take a least-cost counterexample. A zero start would require a smaller counterexample or a split costing at least thirteen. An initial winding one above a winding-two subtree needs at least $5+8-2=11$ by charging the first two units of the child as part of the initial budget. If the initial winding is two with a child of winding one, $k\ge4$ for $p=1$ and the child's cost is at least five. At total cost nine it must have $p=1,k=4$ and the child's $B_t<0$, giving $k\ge3R/2>4$. For $p\ge2$ even the table with one cost-five branch exceeds nine. Three winding-one components cost at least $5+5+5-4=11$.

It remains to treat an initial $r=3$. At cost at most nine all small labels give $p=1,2,3$. At $p=2,3$ use $k\ge 2R-1,2R-2$ respectively by (8). At $p=1$, (8) forces $k=7$ and the [small-branch proof](DOUBLE_FOUR_SMALL.md) excludes equality. The only other possibility is a cost-four branch with $k=5,p=1$. Formula (15) with $B=2$ gives $k\ge9R/4-1-1/(3R)>5$.

## 4. The last component

Winding two costs eight and winding three costs eleven at a minimum, so there must be a single winding-four root branch costing at most twelve. Choose a smallest subtree of winding four within it. The starting component cannot have zero winding, since it would have to split the winding into subtrees of total cost at least sixteen or contain a smaller such subtree. A start of winding one would need at least eleven units for the children, leaving one unit, which requires three active labels and cannot fit.

**Start of winding two.** A single child of winding two costs at least eight. Two of winding one would cost ten and cannot fit by the table. Thus $p=1,k=4$, with a single child of cost eight. This uses all twelve units. At the class $i+2$ missing from the initial component, the other two root branches contribute at most one each in absolute value. The global quotient $4x^{-1}$ gives zero or $-4$ there, so the child contributes at least $-6$. Thus $B_t\le-2R+6<0$, and (4) gives $k\ge3R/2>4$.

**Start of winding three.** If the positive child lies under an inactive label, it would have zero winding by evaluation at $-1$, impossible. With a single cost-five branch of winding one and all other active labels small, $p=1,2,3$ and $k\le9-2p$. At $p=1$ replace $b_t$ by zero in (7). Use the integer $m_t$ in the proof of (15). The maximum of $m_t(1-m_t/3)$ for $m_t=1,2$ is $2/3$, and the other choices save nothing. Thus $k\ge7R/3>7$. For $p=2,3$ use (4) to obtain $k\ge2R-(p-1)>9-2p$. The only other possibility is $k=5,p=1$ with a branch of cost seven and winding one. This uses twelve units. Again the other two roots each cost two, so the branch has $E_{i+2}\ge-6$ in the missing class by the global quotient. It follows that $B_t\le6-R<3$. Formula (15) with $B=3$ gives $k\ge9R/4-3/2-3/(4R)>5$.

**Start of winding four.** There are at most four active labels. With all labels small, (8) gives
$$
k\ge (13R-3)/4,\quad(11R-5)/4,\quad(5R-3)/2,\quad(5R-5)/2
$$
in order of increasing $p$. With parity and $k+2p\le12$, the only options are $(p,k)=(1,10),(2,8)$, both excluded in [the small-branch proof](DOUBLE_FOUR_SMALL.md).

Otherwise the table leaves one active label of cost four, $h=0,1,2$ additional small labels and $k=8-2h$. By Section 2 the larger branch has $B_t\le2$. At $h=0$ use (15) with $B=2$ to obtain $k\ge3R-1-1/(4R)$. For the integer $m_t$ the sharper bound is $k\ge3R-1>8$, since the maximum of $(m_t+2/R)(1-m_t/4)$ over $m_t=1,2,3$ is $1+1/R$, attained at two. At $h=2$ the argument for (9) with two instead of three gives $k\ge5R/2-2-6/4>4$.

For $h=1$ replace the two $b$ values by $1/R,2/R$ in (7). Put $Y=2H+8y$. We have $S(y)\le\lfloor Y\rfloor$. To save at least $6/R$ in the integral in the variable $Y$, distinguish two cases.

* If the large label contributes an integer $m\le2$, then $S\ge1,2,3$ requires $Y\ge1+1/R,2+2/R,3+3/R$ respectively. Indeed at two one needs the larger label, and at three one needs both. Higher values are impossible.
* If $m\ge3$ and the small label contributes a nonnegative integer, $S\ge2$ requires $S\ge3$ and $Y\ge3+2/R$. Thus at integer part one the saving has length at least $1/R$, at two the entire unit, and at three or higher at least $2/R$. If the small label contributes a negative integer, each positive value requires the large label, so at every positive integer part the saving has length at least $2/R$.

In the second case with a nonnegative small contribution, one may count just $2/R$ in every unit starting at three and just $3/R$ in the unit starting at two. This gives $6/R$ on $[0,4]$. To handle an arbitrary start $2H$, if it lies below one no saving is lost. If it is at least one, in this case every positive unit from two onward saves at least the initial $2/R$, and the first unit from one saves $1/R$. Hence any such four-unit interval saves at least $6/R$. In the other cases the per-unit lower bounds on the initial saved lengths are nondecreasing, so the same conclusion holds. The integral in (7) therefore gives
$$
 k\ge5R/2-3+6/4>6.
$$
This exhausts the budget and proves the theorem. $\square$
