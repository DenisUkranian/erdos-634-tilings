# Extending the scale-five exclusion

**Theorem.** A tiling of $\Omega_5$ requires $R\le6$, equivalently $5v\ge7u$.

By [the scale-five proof](DOUBLE_FIVE.md) we may assume $6<R\le7$. Use its notation and the original cyclic labels of order $L$. In particular $I$ is the signed winding of a component, $B_t=R b_t$ its branch values, $p$ its number of active labels and $k$ its own cost. Each small label has $|B_t|\le1$, $|a_t|\le1$ and, with alignment, $c_t\le v/L<7/12$. For an aligned branch of cost four and zero winding, $|B_t|\le4$ since the argument in Section 2 there now gives $D_0<2+R\le9$ and $\max |E_i|<5$.

## 1. Budget and integral

The component budget from Section 1 there uses the following table, again minimizing $k+2p$ over $0\le p\le10$ with the prescribed parity and $k>6r/(p+1)$.

| $r$ | $p=0$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | $B(r)$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7 | 5 | 3 | 3 | 3 | 3 | 1 | 1 | 1 | 1 | 1 | 7 |
| 2 | 14 | 8 | 6 | 4 | 4 | 4 | 2 | 2 | 2 | 2 | 2 | 10 |
| 3 | 19 | 11 | 7 | 5 | 5 | 5 | 3 | 3 | 3 | 3 | 3 | 11 |
| 4 | 26 | 14 | 10 | 8 | 6 | 6 | 4 | 4 | 4 | 4 | 4 | 14 |
| 5 | 31 | 17 | 11 | 9 | 7 | 7 | 5 | 5 | 5 | 5 | 3 | 15 |
| 6 | 38 | 20 | 14 | 10 | 8 | 8 | 6 | 6 | 6 | 4 | 4 | 16 |
| 7 | 43 | 23 | 15 | 11 | 9 | 9 | 7 | 7 | 5 | 5 | 5 | 17 |
| 8 | 50 | 26 | 18 | 14 | 10 | 10 | 8 | 8 | 6 | 6 | 6 | 18 |
| 9 | 55 | 29 | 19 | 15 | 11 | 11 | 9 | 7 | 7 | 7 | 5 | 19 |

For $r=10$ the minimum is twenty-two. For $r\ge11$, $6r/(p+1)+2p\ge21$. Using $\sum_{r_F>0}(B(r_F)-2)\le19$ and odd total winding at least five leaves exactly
$$
(5),\ (7),\ (9),\ (6,1),\ (4,1),\ (3,2),\ (3,1,1).
$$

We use the integral (7) from [DOUBLE_FOUR_BAND](DOUBLE_FOUR_BAND.md) as extended to signed $I>0$ in Section 2 of DOUBLE_FIVE. With $Y=2H+2Iy$ write $S$ as a function of $Y$ on $[2H,2H+I]$. It starts at zero up to any initial jumps, and as labels enter in order of their distances $\zeta_t$, it adds the corresponding integers $m_t$. Thus it takes at most $p+1$ values away from endpoints. With any allowed upper replacements of the $B_t$ and the corresponding increase of $H$,
$$
S(Y)\le\left\lfloor Y-\frac1R\sum_{\rm entered} B_t\right\rfloor,\qquad
k=\frac{I+1}{2}R-\sum_t B_t+
  \frac R I\int_{2H}^{2H+I}(\lfloor Y\rfloor-S(Y))\,dY. \tag{23}
$$
This is just (7) using the integral of the floor over an interval of integer length.

If $h$ labels are small and $m\ge1$ labels cost four, all of zero winding, with no other active labels, replace their branch values by one and four respectively. At integer parts at least $h+1$ the floor bound improves to $\lfloor Y-4/R\rfloor$, since either a larger label has entered or $S\le h$. As in (9) this gives
$$
k\ge\frac{I+1}{2}R-h-4m+(I-h-1)_+\frac4I. \tag{24}
$$

## 2. Several positive components

A winding-one subtree costs at least seven. At cost seven it must be a leaf: the other possibilities have $k=5,p=1$ or $k=3,p=2$, with all branches small. Reverse all signs if needed to get $I=1$, and (13) gives $k\ge R-p>6-p$. For the leaf its three $|E_i|$ are at most four by the leaf argument: its current index occupies at least $L^2>6b$ tiles, all other indices have $s_j=0$, and $|2s_j+J_{F,j}|\le7$ at the current index.

In $(6,1)$ the budget is tight. If the six has no positive descendant, all its active labels are small with $p=3,4$ and $k=16-2p$. Use the bound $k\ge(R/6)((6-p)^2+p)$ from the proof of (5), with absolute-jump capacities one even before alignment. This exceeds $16-2p$ in both cases. Otherwise the six is a root with a single cost-seven winding-one child at one active label and $h=p-1$ small labels, where $p=3,4$. If the child's signed winding is $+1$, its $B_t<0$ by (14) and the parent has $I=4$. Thus $k\ge5R/2-h>16-2p$. If the child's signed winding is $-1$, the parent has $I=6$ and is aligned. At each small label its capacity is then below $7/12$. Even bounding these by $2/3$, the two unrestricted entries in the proof of (5) give
$$
k\ge (R/6)\left(h(2/3)^2+(6-2h/3)^2/2\right)>16-2p.
$$
Here and below the unrestricted entries are assigned equal amounts after filling the stated small bounds, which minimizes the sum of squares.

For the other multiple-component lists, total winding is five and all currents are aligned.

* In $(3,1,1)$ the budget is tight, so each child is the sole component starting an active branch and all zero-winding components are leaves of cost two. The three must have $p=2,3$ and $k=11-2p$. Each positive component below it is a cost-seven leaf: a chain of two ones would have a cost-seven leaf at the bottom, and its parent, with $k=5,p=1$ or $k=3,p=2$, contradicts (13) since the leaf has $B_t<0$ and any other active label is small. Thus every active branch of the three is small or a winding-one leaf with negative $B_t$. Formula (13) gives $k\ge2R-p>11-2p$.
* In $(3,2)$ a deepest winding-two subtree costs at least twelve. At cost ten all active labels are small with $p=1,2,3$ and $k=10-2p$. Use (8) for $p=1$ to get $k\ge(3R-1)/2>8$, and (13) for $p=2,3$ to get $k\ge3R/2-p>10-2p$. Likewise a deepest winding-three subtree costs at least thirteen by $k\ge2R-p$ at the putative cost eleven. Thus the only way to fit is as two nested positive components, with the lower subtree costing its new minimum and the upper satisfying $k+2p=B(r)$. The latter is a root, with two other root branches of cost two. One of its active labels carries the positive subtree and the other $h=p-1$ are small. The global identity $\sum Q_F=5x^{-1}$ bounds the $E_{i+2}$ of the positive branch below by $-7-h$ at the missing class of the root. By (14) its $B_t\le7+h-2R<0$, since $h\le2$. Thus $k\ge(r+1)R/2-h$ exceeds $B(r)-2p$ for $r=2,3$.
* In $(4,1)$ a winding-four component without a positive descendant starts a subtree of cost at most sixteen, by the collapsing argument of DOUBLE_FIVE. It has either all small labels, when $k+2p\ge5R/2+p>16$ for $p\ge1$, or one cost-four label and $h$ small labels, when (24) gives total cost greater than $15+h+(3-h)_+\ge18$. The case $p=0$ already has $k>24$. Thus the four has the one below it. The branch containing the one has cost seven or nine. At cost nine all remaining active labels are small, the four is a root with two other roots of cost two and $k+2p=14$. As in Section 3 of DOUBLE_FIVE the positive branch then has $B_t\le7+h-R<1+h$ for $h=p-1$, giving $k>14-2h>14-2p$. At cost seven the positive branch has $B_t<0$. With all $h=p-1$ remaining labels small, $k\ge5R/2-h>14-2h$, exceeding the available cost. If one remaining branch costs four and $h=p-2$ are small, then $k\ge5R/2-4-h>11-h$, again exceeding the available $10-2h$.

## 3. A single positive component

Let $F$ be this component. It has $I=5$ even when $r>5$. All active branches have even cost. For each possible $p$ the table below gives the available excess above two per active branch, namely $21-k_{\min}-2p$. A dash indicates impossibility.

| $r$ | $p=1$ | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 2 | 6 | 6 | 6 | 4 | 4 | 2 | 0 |
| 7 | — | 2 | 4 | 4 | 2 | 2 | 0 | 0 |
| 9 | — | — | 0 | 2 | 0 | 0 | 0 | — |

**Only small labels.** By (13), $k+2p\ge3R+p>21$ for $p\ge3$. At $r=5$, $p=1,2$, (8) gives $k\ge5R-p-(R/5)\sum_{n=1}^p(5-n(1+1/R))$, exceeding $21-2p$. At $r=7$, $p=2$ the absolute-jump capacity bound gives $k\ge(R/7)(5^2+2)>17$.

**Labels costing two or four.** With $h$ small labels and $m\ge1$ labels of cost four, the cost including the active branches is at least
$$
3R+h+(4-h)_+\frac45>21
$$
by (24), since $h+(4-h)_+4/5\ge16/5$.

**Larger branches when $r=7,9$.** Only $r=7$, $p=3,4$ with one branch costing six and $h=p-1$ small labels remains. Allow capacity one for each small label before alignment. Minimizing over the two remaining entries as in (5) gives
$$
k\ge (R/7)\big(h+(7-h)^2/2\big),
$$
strictly greater than $11,9$ for $h=2,3$, respectively. These are the available costs.

Thus $r=5$ and $F$ is aligned. The excess table leaves two patterns with a branch of cost at least six.

### A single larger branch, all others small

Here $1\le h=p-1\le5$. Use capacity $7/12$ at each small label. This gives
$$
k\ge(R/5)\left(h(7/12)^2+(5-7h/12)^2/2\right)>13-2h .
$$
For verification the values of the middle expression at $R=6$ are as follows.

| $h$ | 1 | 2 | 3 | 4 | 5 |
|---:|---:|---:|---:|---:|---:|
| lower value | $969/80$ | $289/30$ | $121/16$ | $59/10$ | $223/48$ |
| $13-2h$ | 11 | 9 | 7 | 5 | 3 |

The cost $k$ is odd, so $k\ge15-2h$. Thus the larger branch costs exactly six, $k=15-2h$ and the full subtree costs twenty-one. Therefore $F$ is a root with two other roots of cost two. At the missing class $i+2$ the global quotient $5x^{-1}$ and (14) give
$$
\sum_t B_t\le7.
$$
Let $P$ be the sum of positive parts of these $B_t$. Then $P\le7+h$, because the small terms have magnitude at most one. Replace negative values by zero in (23). The cost-six label now has value at least $(P-h)_+$. When $\lfloor Y\rfloor\ge h+1$, $S$ is either at most $h$ or the cost-six label has entered. The floor therefore loses at least one on an initial length $\min(1,(P-h)_+/R)$ in each such unit interval. This gives
$$
k\ge 3R-P+\frac{(4-h)_+}{5}\min(R,(P-h)_+).
$$
The expression is decreasing in $P$. Using $P\le7+h$ and $R>6$, we get
$$
k>11-h+\frac65(4-h)_+\ge15-2h,
$$
a contradiction.

### A branch costing six and another costing four

Here there are $h=0,1,2$ small labels as well. The table forces $k=11-2h$ and total subtree cost twenty-one, so again $\sum_t B_t\le7$. If their positive parts sum to at most $7+2h$ then (13) gives $k>11-2h$. Otherwise the cost-six value must exceed $7+h$: indeed if the cost-four value were nonnegative, the sum of positive parts would be at most $7+h$ (or at most $4+h$ if the cost-six value were negative). Thus after the cost-six label enters, the sum of the entered $B_t$ is positive since the other terms together are at least $-4-h$.

This time use the actual signed values in (23). Before the cost-six label enters, $S(Y)$ has at most $h+1$ possible values other than the empty sum, since the entered labels form successive prefixes in a fixed order. For a given such value $s$, an excess $s>\lfloor Y\rfloor$ is possible only on
$$
s-(4+h)/R\le Y<s .
$$
It is then at most one because $4+h\le6<R$. The empty sum cannot give an excess, and after the cost-six label enters there is none. Thus the integral in (23) is at least $-(h+1)(4+h)/R$. For $h=1,2$ this gives
$$
k\ge3R-7-\frac{(h+1)(4+h)}5>11-2h .
$$
For $h=0$, $S$ takes at most three values on the entire interval of length five. Equality with $\lfloor Y\rfloor$ therefore occupies length at most three. The possible excess has length at most $4/R$. Consequently the integral is at least $2-8/R>0$, giving $k\ge3R-7>11$. All cases have been excluded. $\square$
