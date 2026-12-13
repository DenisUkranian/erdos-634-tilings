# A scale-five bound from the global direction polynomial

**Theorem.** If $\Omega_5$ is tiled then $R\le7$, or equivalently $3v\ge4u$.

This uses the component argument of [DOUBLE_THREE](DOUBLE_THREE.md), the two bounds of [DOUBLE_FOUR](DOUBLE_FOUR.md) and the reflection and residue sums of [DOUBLE_FOUR_BAND](DOUBLE_FOUR_BAND.md). We use Bonfioli's [Theorem F](EXTERNAL.md#a-single-threshold-for-two-different-tile-families) for $R>9$ and assume
$$
7<R\le9.
$$

## 1. The component budget

A component has winding $r$, cost $k$ and $p$ active labels. The total cost is twenty-five. There are at least three root branches and every subtree costs at least two. Thus each subtree costs at most twenty-one and $p\le10$. For $r>0$ we have $k>7r/(p+1)$ with $k\equiv r\bmod2$. Taking the minimum of $k+2p$ gives the following lower bounds $B(r)$.

| $r$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $B(r)$ | 7 | 10 | 13 | 14 | 15 | 18 | 19 | 20 | 21 |

Each entry is the minimum over $0\le p\le10$ of
$$
2p+2+e+2\left\lfloor\tfrac12(7r/(p+1)-e)\right\rfloor,\qquad e=r\bmod2.
$$
For $r\ge10$ we already have $k+2p>70/(p+1)+2p>21$.

The sum of the $p$ over all components is at most the number of components minus the number of root branches, since each active label has at least one distinct child. Every zero-winding component has $k\ge2$. Thus
$$
25\ge6+\sum_{F:r_F>0}(k_F+2p_F-2)\ge6+\sum_{F:r_F>0}(B(r_F)-2).
$$
The target requires odd total winding at least five. The only possible lists of **all positive component windings** are
$$
(5),\quad (7),\quad (9),\quad (4,1),\quad (3,2).
$$
For example with three or more entries and sum at least five the last sum alone is at least twenty-one. With two entries summing to at least seven it likewise exceeds nineteen.

## 2. Branch estimates

For a component define its signed winding $I=\sum_j(-1)^jJ_{F,j}$. For $I>0$ the reflection inequality (4) of DOUBLE_FOUR remains valid with $I$ in place of $r$, even if some currents have opposite signs. In the derivation reverse the odd indices as before and keep the resulting signed currents in the recurrence for $\widetilde Q_s$ and $n_j$. These are exact equalities for either sign. Their sum uses $I$, and the floor integral requires just that $I$ be a positive integer. In particular,
$$
k\ge (I+1)R/2-\sum_t \max(0,B_t),\qquad B_t=R b_t. \tag{13}
$$
Here $B_t$ is a branch value, separate from the cost function $B(r)$. For a component of class $i$, by (10) of DOUBLE_FOUR_BAND we have
$$
B_t=-R W(D)-E_{i+2}(D) \tag{14}
$$
for a branch $D$ of **aligned** winding $W(D)$. All descendant branches used below are aligned, including those with zero winding.

Call a cost-two active label small. For a small label $|B_t|\le1$, $|a_t|\le1$ and $c_t\le v/L<4/7$, by the calculation for a leaf with $Q_D=\pm x^h(1+x)$. Its three $|E_i|$ are at most one. For a branch of cost four and zero winding each $|E_i|\le5$, so $|B_t|\le5$. Indeed for two separate leaves or a single leaf the bound two suffices. In the other case a component of cost two has one child of cost two, so (11)–(12) of DOUBLE_FOUR_BAND give $D_0<2+R\le11$ and $\max_i |E_i|<(11+1)/2=6$.

First consider a single component accounting for total winding seven or nine. Its signed winding is five. If $r=7$ the only cases with $k+2p\le21$ are $p=2,\ldots,7$. The least possible $k$ in this order is
$$
17,\ 13,\ 11,\ 9,\ 9,\ 7.
$$
For $r=9$ only $p=4,5$ are possible, with $k\ge13,11$ respectively. If all labels are small then $k\ge3R-p>21-p$ by (13), impossible. Otherwise the table leaves just $r=7$, $3\le p\le5$ and one cost-four branch besides the small ones. Its cost together with the other active branches and the starting component is at least $3R-(p-1)-5+2p+2>19+p>21$. This rules out seven and nine. From now on all currents are aligned.

## 3. Two components with positive winding

In the case $(3,2)$ the budget $6+(13-2)+(10-2)=25$ leaves no slack. A component of positive winding with no positive descendant has all active branches small. To see this, equality in the component budget requires each zero-winding component to have cost two and no active labels, and each child to be charged by a distinct active label. If $r=2$, (13) gives $k+2p\ge3R/2+p>10$. If $r=3$, it gives $k+2p\ge2R+p>13$. Both contradict equality.

In the case $(4,1)$ each positive component has $k+2p$ at most two above its entry in the table. If a winding-four component has no positive descendant then its subtree can cost at most sixteen, since a winding-one component elsewhere needs at least seven units including two potentially already charged for the winding-four subtree, and the forest needs its other roots. More explicitly, collapse the winding-four subtree to a leaf of cost two. The remaining forest needs at least $6+7-2=11$, leaving at most $25-11+2=16$ for the original subtree. All its active labels are small except possibly one of cost four. With all small, (13) gives $k+2p\ge5R/2+p>16$. With one cost-four branch it gives a subtree cost at least $5R/2-(p-1)-5+2p+2>16$ since $p\ge1$.

Thus the component of winding one lies below that of winding four. Its own subtree costs at least nine. Indeed a cost of seven would require only small active branches and $k+2p=7$, contradicting $k+2p\ge R+p$ from (13). Costs have the parity of winding. Replacing this subtree by a leaf of cost two now leaves at least $6+14-2=18$ units. Equality is necessary throughout. Hence the winding-four component is a root with $k+2p=14$, the winding-one subtree occupies one active label alone, all other $h=p-1$ active branches are small and there are two other root branches each of cost two.

Here the global identity $\sum_F Q_F=5x^{-1}$ is essential. In the residue class $i+2$ missing from the winding-four component, the total $E_{i+2}$ is either zero or $-5$. The two other roots and $h$ small branches each contribute at most one in absolute value. The winding-one subtree therefore has $E_{i+2}\ge-7-h$. By (14) its $B_t$ is at most $7+h-R<h$. Formula (13) gives $k\ge 5R/2-2h>12-2h$, contradicting $k+2p=14$.

## 4. One component of winding five

The cost of this component together with its active branches is at most twenty-one. Each active branch has even cost. The possible $p$ and the available excess above two per branch are as follows.

| $p$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| lower bound on $k$ | 19 | 13 | 9 | 9 | 7 | 7 | 5 | 5 |
| maximum excess $21-k-2p$ | 0 | 4 | 6 | 4 | 4 | 2 | 2 | 0 |

**Branches costing two and four.** All small is impossible by (13). Suppose there are $h$ small labels and $m\ge1$ of cost four, so $m\le3$. In (7) of DOUBLE_FOUR_BAND increase the $b_t$ to $1/R$ and $5/R$ respectively, adjusting $H$ as there. The integer $S(y)$ is bounded by $\lfloor 2H+10y\rfloor$. When this floor is at least $h+1$ it is bounded by $\lfloor 2H+10y-5/R\rfloor$, since either a cost-four label has entered or $S(y)\le h$. Just as for (9), this improves the cost lower bound by at least $\max(0,4-h)$: the floors differ on a set of length $5/R$ per unit interval, the variable runs over five units and at most $h+1$ units need be discarded. Therefore
$$
k\ge3R-h-5m+\max(0,4-h).
$$
Adding $2h+4m$ gives a total greater than $21+h-m+\max(0,4-h)\ge22$.

**One larger branch and $h$ small labels.** If $h=1,2$, the proof of (5) gives
$$
k\ge \frac R5\left(h(4/7)^2+\frac{(5-4h/7)^2}{2}\right).
$$
Indeed the $h$ small $X_t$ are bounded by $4/7$, and the two unrestricted entries are the other label and zero. The sum of squares is minimized by filling all small bounds and sharing the rest equally between those two entries. For $h=1,2$ the resulting bounds exceed $13,11$ respectively. A larger branch costs at least six, so this exceeds the budget.

For $h=3,4$ the table forces the larger branch to have cost six, the entire subtree cost to be twenty-one and the starting component to be a root with two other roots of cost two. These are the last possible $h$ in this case. Let $B_*$ be the value on the larger branch. Again use the global polynomial at the missing class $i+2$. Now every branch has zero winding, so (14) gives
$$
B_*+\sum_{\rm small}B_t\le 5+2=7.
$$
Hence the sum of positive parts is at most $7+h$, whether or not $B_*$ is positive. By (13), $k>14-h$, already greater than the available $15-2h$.

**Three branches of costs six, four and two.** This is the only remaining case. Here $k=9$ and the other two roots have cost two. Denote the three branch values by $B_6,B_4,B_2$. The same global identity gives
$$
B_6+B_4+B_2\le7,\qquad |B_4|\le5,\quad |B_2|\le1.
$$
If their positive parts sum to at most twelve then $k\ge3R-12>9$, impossible. All three values are integers by (14). Thus the only possibility is
$$
B_6=13,\qquad B_4=-5,\qquad B_2=-1.
$$

Return to (7) and replace the two negative $b$ values by zero with the compensating adjustment of $H$. Write $Y=2H+10y$. The integer $S(y)$ never exceeds $\lfloor Y\rfloor$. Once the cost-six label has entered it is at most $\lfloor Y-13/R\rfloor\le\lfloor Y\rfloor-1$. Before then it is a subset sum of just two fixed integers, so it can equal $\lfloor Y\rfloor$ only at four possible floor values. The range of $Y$ has length five. On a subset of that range of length at least one, $S(y)$ therefore falls short of $\lfloor Y\rfloor$ by at least one. This saves at least $1/10$ in the integral in (7), giving
$$
k\ge3R-13+R/5>9 .
$$
The last case also contradicts the available cost. $\square$
