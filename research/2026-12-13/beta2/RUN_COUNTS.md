# At most four runs of b on the first ray

Use [the first-ray theorem](FIRST_RAY.md), in its full interval $(\sqrt5-1)/2<r=e/f<1/\sqrt2$. Write
$$
 \lambda=b/c=1-r^2,\qquad D=1-2r^2,\qquad r_0=33547/50000 .
$$
In the prefix ending at the $f$-th $B_1$ write the maximal runs as
$$
 C_1^{m_1} B_1^{h_1}\cdots C_1^{m_s} B_1^{h_s},
 \qquad \sum m_i\le\lfloor b/f\rfloor,\qquad \sum h_i=f .
$$
All run lengths are positive. For each $i$ let $x_i=\sum_{j\le i}m_j$ and $y_i=\sum_{j<i}h_j$. The $i$-th $B_1$ run starts at $V_i=(x_i c+y_i b)R$.

**Theorem.** Always $s\le4$, and $s\le3$ if $r^2\le5/12$. Every run $i<s$ forces a column of $f$ steps of length $c$ from $V_i$ along $S$.

For **$r>2/3$** we have **$s\le2$**. There are just two possible word forms,
$$
 C_1^m B_1^f,\qquad
 C_1^{m_1}B_1^{h_1}C_1^{m_2}B_1^{f-h_1}.
$$
In the second case $m_1<f/60$, and more than $0.59 f$ distinct whole $a,c$ sides of exponent $-5$ must occur in the branch over the first change. Here exponents refer to $w=\exp(-i\delta)$ with $R=-w^{-1}$ and $S=w$. No sufficiency is claimed.

## 1. A column for each change back to c

Take $i<s$, let $V=V_i$ and $h=h_i<f$. Work with cells at $V+j bR+t cS$. The bottom row consists of $h$ up cells with horizontal step $bR$, vertical step $cS$ and angles $\alpha,\gamma,\beta$. On its right the next $C_1$ has transverse $bS$. The initial column along the left has the support of [FIRST_RAY, Section 4](FIRST_RAY.md#4-reaching-the-f-th-b-edge) through every supplied index less than $f$. For the first run this is the second-run argument. On later runs the preceding down cell puts $bS$ across the initial $cS$.

Suppose the left column of up cells never reaches depth $f$. Then it provides a continuing wall at every positive supplied endpoint, since a proposed extension to depth $f$ is itself contradictory. Apply the [small rectangle argument](RECTANGLE.md#1-the-small-rectangle). Here is why it uses no stronger height assumption in this situation.

At level $t$, a supplied full row already has a left edge reaching depth $t+1$, so $t+1<f$. Each of its internal down cells is forced by the transposed rule, with the same left support, even if an attempted shortening would first supply depth $f$. The final cell also has its standard down cell. At level zero the next letter continues the horizontal line, blocking a slant overrun. At positive levels the right point has a vertical straddle since the right bank started with $bS$, and the previous row and that straddle fill the other horizontal half-plane. In either case a reflected match would put two $\gamma$ angles in one half-plane. The upper horizontal wall has width $hb$, clamped by the left support and the right vertical straddle at depth $t+1<f$. Its cover is pure $b$, starts with $\alpha$ and consists of $h$ further up cells. Induction forces depth $f$, a contradiction. This proves the column assertion.

## 2. Distinct branches

Use the [refined component tree](ORIENTATION.md). Every $cR$ of the prefix belongs to the same nonroot component $F$ as the apex middle tile, since there is no common breakpoint inside the prefix. The attachment of $F$ is at the apex label. Each $cR$ gives the same unit step in its first coordinate, and $bR$ gives zero. The labels at the $V_i$ are all distinct and different from the attachment, since
$$
 1\le x_1<\cdots<x_s<f+e
$$
and the first coordinate has order a multiple of $f+e$ or is infinite. At each such label the initial $B_1$ tile has $cS$ and lower exponent $-2$, using $R=-w^{-1}, S=w$. Its component has a different class from $F$, hence starts a descendant branch. The branches at the distinct labels are disjoint.

For $i<s$ the branch costs at least $4b$ tiles. Indeed the column of Section 1 remains inside this branch. Each new component on the column lies farther down the tree, since a nonempty succession of at most $f$ steps in the same factor cannot return to its starting label. If there are two components we are done by [the cost per component](AXIS_CLUSTERS.md#2-the-cost-of-a-nonempty-part). Otherwise, if the one component were terminal, the final $\beta$ tip of the column would have nonattachment label. Apply [the paired descent](AXIS_COMPONENTS.md#2-each-prefix-component) using this component alone. At every new tip it gives a descending step at the same lower exponent until the attachment is reached. The available height is at most $f(f^2-2e^2)$, since the column used $f$ steps and its start is below the apex. As in that proof the continuation would cost at least $efd$ for $n\le0$ or $2eb-e^2f$ for $n\ge1$. Both exceed the budget for $r>(\sqrt5-1)/2$. Thus even a single column component has a descendant and again the branch costs at least $4b$.

The last branch costs at least $2b$. If $r>2/3$ it costs at least $4b$, since [the terminal height bound](HEIGHT.md#4-an-excluded-angular-interval) precludes lower exponent $-2$ in a terminal component.

The root contains the $f^2$-tile apex grid. Add $2b$ tiles for $F$ itself and the above amounts for the branches. This gives
$$
 4s+2\mathbf1_{\{r>2/3\}}\le\frac{N-f^2}{b}
 =4+\frac7{1-r^2}<17,
$$
using [the signed bound](DESCENT.md). Thus $s\le4$, and $s=4$ requires $r\le2/3$ and $r^2\ge5/12$. Equality at $2/3$ fails the border bound, and $5/12$ is not a rational square.

## 3. Both signs are necessary above two thirds

Assume $r>2/3$ and take the endpoint of the $i$-th column with $i<s$. Project to the factors used on that column and also to $F$. The earlier steps on $R$ give $x_i$ positive increments of type I in $F$ and none in the other factors. The column gives $f$ positive increments of type I in its factors in the reflected convention. Use the simultaneous [descent to zero](AXIS_COMPONENTS.md#1-labels-and-descent). Every actual step spends height in just one component. Whole sides used during this descent are distinct by strict height decrease.

For both groups the fifteen-direction list of [MARGIN, Section 1](MARGIN.md#1-what-the-endpoint-costs) applies. In each group the progression of every selected component contains lower exponent $-1$ in its convention, and the proof excluding $h=8$ uses only this condition and the grid. In the column group the union of these progressions contains at most **five** terms. In fact its subtree has fewer than $17b-2b-4b=11b$ tiles, subtracting $F$ and the last branch. Thus the [one-class bound](AXIS_CLUSTERS.md) applies to that subtree. Write $h$ for the index of physical exponent $3h-1$ after reflection. The progression of lower indices contains zero. An available edge index is either a lower index or one greater.

Here and below prices are in units of $c$. The [rational checker](descent_check.py) uses a single interval $[2/3,r_0]$ for the following lower bounds. The signs refer to **types** as in [DESCENT](DESCENT.md), so positive II decreases the first coordinate.

| Indices allowed | Positive I | Positive II | Negative I | Negative II |
|---|---:|---:|---:|---:|
| $-7,\ldots,7$ | 0.1358 | 0.09 | 0.278 | 0.185 |
| Same, omitting 2 | 0.1795 | 0.269 | 0.278 | 0.185 |
| $-2,\ldots,5$, omitting 2 | 0.444 | 0.511 | 0.278 | 0.418 |

Every index from $-3$ through $2$ gives positive types only. The column must use index $2$ in the continuation. Indeed its first coordinate needs at least $e$ unit steps in cyclic distance. Without index $2$ the cost would exceed $0.1795 e>f/9$, more than the available $fD-x_i-\lambda y_i$.

The signed totals of column corrections divided by $f$ have the form
$$
 X=n-1+(1-r)m,\qquad Y=-rn+(1-r)m
$$
by the two coordinates in DESCENT. They cannot both be nonnegative. For $n\notin\{0,1\}$, $|X-Y|>2$ alone costs more than $1/9$ after dividing prices by $f$ as well. For $n=0$, nonnegativity requires $m\ge4$, so $0.09Y\ge0.36(1-r_0)>1/9$. For $n=1$ it requires $m\ge3$, so $0.1358X\ge 3(0.1358)(1-r_0)>1/9$.

Thus some negative step is necessary, requiring $h\ge3$ or $h\le-4$. The latter option together with $h=2$ would require at least six lower indices. The former requires at least three because the progression passes through zero. Consequently **each nonfinal branch costs at least $6b$** and its edge indices are confined to $[-2,5]$. With $F$ and the last branch we get $6(s-1)+2+4<17$, proving $s\le2$.

## 4. Location and the forced direction

Now $s=2$ if there is a nonfinal run at all. Put $z=m_1/f$, so $0<z\le D<1/9$. For $F$ the same two coordinate identities give
$$
 X'=n'-z+(1-r)m',\qquad Y'=-rn'+(1-r)m'.
$$
These corrections cost at least $0.26z$ after division by $f$. If $n'\ne0$, the absolute difference is at least $1+r-z$, so even the price $0.09$ suffices. If $n'=0,m'\le0$ use the negative I price. If $n'=0,m'\ge1$, use $0.09Y'\ge0.09(1-r_0)>0.26/9$. The column correction still costs at least $C_*$ in [MARGIN](MARGIN.md). Since $y_1=0$, the [uniform estimate](MARGIN.md#3-uniform-rational-estimate) gives
$$
 1.26 z\le D-C_*<\frac{122}{25}(r_0-r)<\frac{1.26}{60}.
$$

Finally let $W$ count column correction steps at index $2$. If $n\ge1$, the first coordinate correction is at least $e$ before normalization. Steps increasing it are positive I or negative II. Their price is at least $0.418$ off index $2$ and $0.1358$ at index $2$. If $n\le0$, the opposite correction is at least $f$. Steps decreasing the first coordinate have price at least $0.278$ off index $2$ and $0.09$ there. If $W\le0.59 f$, the two respective lower bounds on cost divided by $f$ would be
$$
 0.418(2/3)-(0.418-0.1358)0.59>1/9,\qquad
 0.278-(0.278-0.09)0.59>1/9 .
$$
This proves the assertion since reflected index $2$ is exponent $-5$ in the original convention. $\square$
