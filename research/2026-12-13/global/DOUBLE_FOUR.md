# A stronger bound at double-angle scale four

Use [the scale-three proof](DOUBLE_THREE.md) and put $R=L/d=L^2/b$.

**Theorem.** A tiling of $\Omega_4$ requires $R\le4$, equivalently $3v\ge5u$.

In particular the candidate $\Omega_4$ at $(u,v)=(3,4)$ is impossible. For the same parameters $u<v<2u$, the theta row at scale four already fails its necessary condition $4u\ge v\lceil v/d\rceil$. Another pair or another family can still realize the count.

Assume $R>4$. Write $r=W_F=\sum_j|J_{F,j}|$, $p=p_F$ and $k=|F|/b$ for a component. A subtree's winding is the sum of the $r$ in it, and its cost is the sum of the $k$.

## 1. Possible branches

By (2) and (3) of the scale-three proof,
$$
k\ge Rr/(p+1),\qquad k\equiv r\pmod 2.
$$
Every subtree costs at least two by the same leaf argument. The overall cost is sixteen and there are at least three root branches. Thus each subtree costs at most twelve and $p\le5$. The table gives the smallest positive integer of the required parity strictly above $4r/(p+1)$, with the last column including a minimum cost of two per active label.

| $r$ | $p=0$ | $1$ | $2$ | $3$ | $4$ | $5$ | minimum of $k+2p$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| 1 | 5 | 3 | 3 | 3 | 1 | 1 | 5 |
| 2 | 10 | 6 | 4 | 4 | 2 | 2 | 8 |
| 3 | 13 | 7 | 5 | 5 | 3 | 3 | 9 |
| 4 | 18 | 10 | 6 | 6 | 4 | 4 | 10 |
| 5 | 21 | 11 | 7 | 7 | 5 | 5 | 11 |

For $r\ge6$ the condition $k>24/(p+1)$ rules out cost at most twelve after adding $2p$.

These bounds apply also to **total subtree cost in terms of total subtree winding**. Write the last column as $B(0),\ldots,B(5)$ with $B(s)=13$ for $s\ge6$. A zero-winding component costs at least two in addition to its children. At positive $r$, charge $B(r)$ and add at least $B(s)-2$ per child subtree of positive winding $s$, since we may already have counted two units from it. This proves the bound inductively by $B(r)+B(s)-2\ge B(r+s)$ for positive $r,s$, directly from the entries.

The target forces even total winding at least four. Six or more is impossible by these bounds: with a largest branch of winding five one needs at least $11+5+2$ units, with winding four at least $10+8+2$, and with smaller winding even two threes cost eighteen. Thus the total is four and all currents are **aligned**, meaning $(-1)^jJ_{F,j}\ge0$ by the target identity. The only possible windings of the positive root branches are either a single four, costing at most twelve, or three and one costing exactly nine and five. Indeed $8+8+2$ and $8+5+5$ both exceed sixteen.

## 2. Two bounds on the effect of descendants

Write $\delta_{j,t}=P_t-Q_t$ for $F$ at exponent $j$ in the original indexing. For a nonzero label $t$ put
$$
a_t=\frac1L\sum_j\delta_{j,t},\qquad
b_t=\frac1L\sum_j(-1)^j\delta_{j,t}.
$$
These vanish at inactive labels. The number $a_t$ is integral. Indeed write $Q_D=\sum_h q_h x^h$ for the sum of the descendant quotients on this branch and $i$ for the class of $F$. By (1),
$$
\delta_{j,t}=[x^{j+1}]Z_D-[x^{j+2}]Z_D,\qquad Z_D=-(ux^2-vx+u)Q_D .
$$
Summing the differences at $j\equiv i\bmod 3$ gives $a_t=\sum_{j\equiv i}(q_j-q_{j+1})$.

### A bound by reflection

For $r>0$ we claim
$$
\boxed{k\ge R\left(\frac{r+1}{2}-\sum_{t\ne0}\max(0,b_t)\right).} \tag{4}
$$

Reverse the cyclic indices and swap $P,Q$ for each odd exponent $j$, including odd exponents of zero current. All resulting currents are nonnegative. For the rest of this paragraph only, use tildes for the reindexed quantities. The recurrence gives
$$
\widetilde Q_s=\widetilde Q_0+(L-s)|J_{F,j}|-\sum_{i=s}^{L-1}\widetilde\delta_{j,i},\qquad
n_j=L^2|J_{F,j}|+2L\widetilde Q_0-2\sum_{i=1}^{L-1}i\,\widetilde\delta_{j,i},
$$
where $1\le s<L$ and $n_j$ is the number of tiles at $j$. Indeed iterate $\widetilde Q_{i+1}=\widetilde Q_i+\widetilde\delta_{j,i}-|J_{F,j}|$ backwards from index $L$, then sum $n_j=L|J_{F,j}|+2\sum_i\widetilde Q_i$.

Put $H=\sum_j\widetilde Q_0/L$ and $A(y)=L^{-1}\sum_{j,i:\,1\le i<L,\,1-i/L\le y}\widetilde\delta_{j,i}$. By the preceding identities,
$$
A(y)\le H+ry,\qquad k/R=r+2H-2\int_0^1 A(y)\,dy .
$$
For each original label $t\ne0$ the contribution to $A$ is a jump $(b_t+a_t)/2$ at $1-t/L$ and a jump $(b_t-a_t)/2$ at $t/L$. For $0<y<1/2$ away from these finitely many points, we therefore have
$$
A(y)+A(1-y)=\sum_t b_t+S(y),\qquad
2A(y)=\sum_{\min(t/L,1-t/L)\le y} b_t+S(y)
$$
with $S(y)$ integral: it sums $a_t$ or $-a_t$ for each pair whose first jump has occurred, according to which jump came first. All sums here are over nonzero labels. Consequently
$$
S(y)\le\left\lfloor 2H+2ry+\sum_t\max(0,-b_t)\right\rfloor .
$$
The integral of $\lfloor C+2ry\rfloor$ from $0$ to $1/2$ equals $C/2+(r-1)/4$ because $r$ is a positive integer. Substitution gives (4).

### A bound at a single label

Suppose $t$ is one of $p\ge1$ active labels, and let
$$
c_t=\frac1L\sum_j\max(0,(-1)^j\delta_{j,t}).
$$
We have, whenever $c_t\le r/(p+1)$,
$$
k\ge \frac Rr\left(c_t^2+\frac{(r-c_t)^2}{p}\right). \tag{5}
$$

Fix $j$ of nonzero current and work in the reversed indexing when $j$ is odd, omitting tildes. Let $J=|J_{F,j}|$, $d_i=\max(0,P_i-Q_i)$. Set
$$
H_i=\max_{h\ge0}\left(hJ-\sum_{\ell=1}^h d_{i+\ell}\right).
$$
Full periods can be dropped since $\sum_i d_i\ge LJ$. Iterating the recurrence gives $H_i\le Q_{i+1}$ and $H_{i-1}=\max(0,H_i+J-d_i)$. Put $P'_i=H_i+J$, $Q'_i=H_{i-1}$. These are at most $P_i,Q_i$ respectively and $0\le z_i=P'_i-Q'_i\le d_i$, with $\sum_i z_i=LJ$. Thus
$$
n_j\ge\sum_i(P'_i+Q'_i)
 = \frac1J\sum_i((P'_i)^2-(Q'_i)^2)
 \ge \frac1J\sum_i z_i^2.
$$
The equality follows by shifting $Q'_i$ to $Q'_{i+1}$ in both sums. Return the $z$ indices to their original labels and sum $z_i/L$ over nonzero currents to define $X_i$. Then $\sum_i X_i=r$, $X_t\le c_t$, and $X_i=0$ off zero and the active labels. Cauchy–Schwarz with weights $J$ gives $k\ge (R/r)\sum_i X_i^2$. For a fixed $X_t$ the remaining $p$ terms have sum of squares at least $(r-X_t)^2/p$. Minimizing on $0\le X_t\le c_t$ proves (5).

## 3. Small branches

A cost-two subtree is a single leaf of zero winding. For a leaf, (1) of the scale-three proof gives $P_i=Q_i$ and $A_{j,i}=B_{j,i}=0$ for $i\ne0$. At each $j$ with $J_{F,j}=0$, all $P_i,Q_i$ are then constant in $i$ and $A_j=B_j=d s_j$. The count at that exponent is at least $2b|s_j|$, by counting $|A_j|+|B_j|$ at zero and multiplying by $L$. Hence a cost-two subtree has $Q_F=0$ or $Q_F=\pm x^h(1+x)$. In the latter case $Z_F=\pm x^h(-u+d x+d x^2-u x^3)$. The jumps induced at the parent label are either zero everywhere, or two of the same sign with magnitudes $u,v$ at indices differing by three. This follows immediately by taking consecutive differences. Thus for an active branch of cost two,
$$
|b_t|\le1/R,\qquad c_t\le v/L<5/8. \tag{6}
$$

A winding-one subtree at cost five must have $r=1$ at its starting component. It is either a leaf, or a component of cost three with a single active branch of cost two. The latter contradicts (4) and (6), since $k\ge R-1>3$. For the leaf its sole nonzero current, say at $h$, uses at least $L^2$ tiles. All other indices have $s_j=0$, since a nonzero one costs at least $2b$. Write $J=(-1)^h$ and $s_h=Js$. Then
$$
Q_D=Jx^h(s+(s+1)x),\qquad -3\le s\le2 .
$$
In fact at $h$ the leaf count is $L(P_0+Q_0)$ by the recurrence and the absence of active labels. It is at least $L|A_h+B_h|=b|2s+1|$.

When this leaf occurs as a single active branch of a parent of class $i$, the four coefficients of $Z_D$ from exponent $h$ are
$$
J(-us,\ ds-u,\ ds+v,\ -u(s+1)).
$$
Taking consecutive differences and inserting the alternating signs gives $L b_t=-L,\, ds-2u,\, -ds-L$ for $h-i$ congruent to $0,1,2$ modulo three, respectively. In all cases $b_t\le0$ since $R>4$.

Next a winding-three subtree of cost nine must have $r=3$ at its start, since other positive splits cost at least $5+8-2=11$. By the table it has $p=1$ or $2$, all active branches cost two, and $k=9-2p$. But (4) and (6) give $k\ge2R-p>8-p\ge9-2p$. This rules out the root configuration containing a three and a one.

## 4. The last twelve units

Choose a smallest winding-four subtree of cost at most twelve. Its start has positive winding since a zero start would have a smaller such subtree or require at least $8+8$ or $5+9$ units in the children. The following cases exhaust the table.

* If $r=1$, one child must have winding three at cost nine, already excluded. Two positive children would cost too much by the bounds of Section 1.
* If $r=2$, the total cost is at least $8+8-2=14$.
* If $r=3$, one child of winding one costs five and every other active branch costs two. The winding-one child must be on an active label alone, since $9+5-2=12$ accounts for the entire cost. Thus $p=1$ or $2$ and $k=9-2p$. But (4) gives $k\ge2R-(p-1)>9-p$.
* If $r=4$, we have $1\le p\le4$. For $p=1$ the table forces $k=10$ with a cost-two active branch. By (5) and (6), $k>(5/8)^2+(4-5/8)^2>10$. For $p=2$, $k=6$ or $8$. In the first case at least one active branch costs two, since all descendants together cost at most six, each active branch has zero winding and hence even cost, and there are two such branches. Then (5) gives $k>(5/8)^2+(4-5/8)^2/2>6$. In the second case both active branches cost two. For $p=3,4$ all active branches likewise cost two. In all remaining cases (4) gives $k\ge(5/2)R-p>10-p\ge12-2p$, which exceeds the budget.

This contradiction proves the theorem. $\square$
