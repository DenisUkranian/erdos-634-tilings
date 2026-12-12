# Components carried by the a and c sides

Use the integer normalization and signs of [the row argument](ROW_CUT.md):
$$
a=ef,\qquad b=f^2-e^2,\qquad c=f^2,\qquad
w=-\exp(i\gamma),\qquad w+w^{-1}=e/f.
$$
Orient all tiles counterclockwise. Their cyclic edge lists, with a common sign $\sigma=\pm1$, are
$$
A:\ \sigma(bw^u,cw^{u-2},aw^{u+1}),\qquad
B:\ \sigma(bw^u,aw^{u-1},cw^{u+2}).
$$
Write $j$ for the lower of the two exponents of the $a,c$ sides. These exponents are $j,j+3$, and the $b$ exponent is $j+2$ for hand $A$ and $j+1$ for hand $B$. The class of the tile is $j\bmod3$.

On a maximal internal straight segment cut the two whole-edge partitions at all their common endpoints, as in [the block argument](DEFORMATION.md). Measure the signed counts of the two banks of a block of exponent $v$ using **$w^v$** as positive and the counterclockwise tile orientations. Thus an odd exponent reverses the count convention using $\exp(iv\gamma)$. Write
$$
(A_{\rm blk},B_{\rm blk},C_{\rm blk})
=(fh-(f-e)k,\ fk,\ -eh-(f-e)k).
$$
In particular $C_{\rm blk}-A_{\rm blk}=-(f+e)h$.

## 1. Components and area

On each internal block join all tiles having an $a$ or $c$ side on that block, including tiles on the same bank. Also join together all tiles with an exterior $a$ or $c$ side. Take connected components under these joins. The component of the exterior owners is the root. It exists since the target $\beta$ corners are tile $\beta$ corners. All tiles of a component have one class, and the root has class zero. Each block with an $a,c$ owner belongs to its owners' component. An ownerless block has only $b$ sides and $h=k=0$.

**Area law.** For every nonroot component $F$,
$$
b\mid |F|.
$$

Indeed sum the oriented tile boundaries in $F$. On each block belonging to $F$ replace the sum of its oriented $a,c$ edges by the negative sum of **all** oriented $b$ edges on that block. The replacement is valid after subdivision, since the two whole banks traverse the same interval in opposite directions. It preserves both the endpoint measure and the integral of signed area. There are no exterior $a,c$ sides in $F$. Together with the original $b$ edges of $F$ this leaves a closed integral chain of whole $b$ edges. Reverse negative terms and decompose into closed walks by matching arrivals and departures.

Take coordinates in the basis $(1,w)$. The powers $w^v$ have coordinates in $\mathbb Z[1/f]$ by the recurrence for $w+w^{-1}$. Translate each closed walk to start at zero. Its vertices then have both coordinates in $b\mathbb Z[1/f]$, so its signed double area is in $b^2\mathbb Z[1/f]$ by the determinant formula. A tile has double area of absolute value $ab$ in these coordinates by either cyclic list, with the same sign for all tiles. Consequently $ab|F|\in b^2\mathbb Z[1/f]$. Since $b$ is coprime to both $a$ and $f$, this proves the area law.

## 2. A separate factor for each component

For each component $F$ let $g_F$ be the nonnegative gcd of all $h$ on its internal blocks, taking zero for an empty list or a list of zeros. Give $F$ its own cyclic factor with generator $z_F$ of order
$$
q_F=(f+e)g_F,
$$
where order zero means infinite cyclic. Take the free product of these factors. For a whole directed edge with direction $\sigma w^v$ prescribe the following increments by right multiplication:
$$
a\mapsto z_F^{-\sigma},\qquad c\mapsto z_F^{\sigma},\qquad b\mapsto1.
$$
Here $F$ is the component of the tile. The three increments around a tile multiply to one. The two banks of a block, oriented from the same start, give the same total increment: all nontrivial factors are those of a single component and their exponent difference is $-(f+e)h$, zero in that factor.

Mark each breakpoint by the cumulative product along the bank where it is a whole-edge endpoint, measured from a common block start. Both marks agree at a common endpoint. Use successive quotients as increments of the subdivided edges. These telescope on every whole edge, so every face closes. Since the disk is simply connected, integration gives consistent labels at all vertices. Give one boundary vertex the identity label.

A tile's three labels lie in one left coset of its factor. All tiles of a component belong to the same coset: the labels along each joining block lie in one coset, and the entire exterior lies in the root factor. Call the resulting cosets occupied.

Consider the incidence graph whose vertices are group elements and left cosets of the cyclic factors, with membership edges. It is a tree by the free product normal form: a simple loop would give a nonempty reduced word representing the identity. The occupied cosets and the labels of true tile vertices, with their incidences, form a connected subtree. Indeed the endpoints of each whole edge are connected through its tile coset. Along either bank of any block the whole edges link every breakpoint of that bank to a common endpoint. Thus even across T-junctions the whole-edge graph is connected. In particular each nonroot occupied coset has one attachment label toward the root.

There is at least one nonroot component. At the apex the three $\alpha$ corners include a middle tile whose $c$ edge is on an inner ray of exponent $\pm1$, by the [apex angle calculation](TREE.md). Choose a terminal nonroot component $F$, meaning that its coset has no occupied descendants. Put $g=g_F$, $q=q_F$. Index its labels by $t$ via the attachment label times $z_F^t$, so $t=0$ is the attachment. Use $t\in\mathbb Z/q\mathbb Z$ or $t\in\mathbb Z$ in the infinite case.

## 3. Terminal pairing

Every true corner at a label $t\ne0$ of this coset belongs to $F$, since any other component incident there would be an occupied descendant. Such a vertex is interior. If a tile of $F$ has its $b$ endpoints labelled $t\ne0$, its $b$ side is shared whole with a tile of $F$ of the same hand and opposite sign.

To prove this, take the block containing the side. If the block had an $a,c$ owner, its component would differ from $F$ because the $b$ line has a different class. The owner's coset would contain $t$, impossible. Hence both banks consist entirely of $b$ edges, and their equal lengths align them one for one. The opposite tile is in $F$ by its endpoint label. At a fixed $b$ exponent $u$ the two hands have different classes $u-2,u-1$ modulo three. The opposite tile must therefore have the same hand, and its counterclockwise $b$ edge has the opposite sign.


## 4. Currents of the lower sides

For fixed lower exponent $j$ draw one directed arc per tile of $F$ with that lower exponent. Follow its lower side in the counterclockwise list, from the label $t$ of its $b$ endpoints to the label of its $\beta$ corner. This is an arc $t\to t+1$ or $t\to t-1$. Write $P_t,Q_t$ for these two counts starting at $t$, suppressing $j$. By terminal pairing,
$$
P_t=Q_t\qquad(t\ne0).
$$

Let $D_j$ be the endpoint measure of all these arcs, taking arrivals minus departures. At physical exponent $j$ the oriented $a,c$ edges of $F$ have zero total endpoint measure on labels. Indeed the whole banks cancel at their common endpoints and telescope at intermediate vertices, and every $b$ edge gives zero measure since its endpoint labels agree. There are no exterior $a,c$ edges of $F$. The lower sides contribute $D_j$ and the upper sides contribute $-D_{j-3}$ because they return from the $\beta$ label to the $b$ label. Thus $D_j=D_{j-3}$, and finite support in $j$ gives $D_j=0$ for each $j$ separately.

Equivalently the current
$$
P_t-Q_{t+1}=J_j
$$
is constant in $t$. On an infinite factor finite support makes $J_j=0$. Then $Q_t=Q_{t+1}$ away from $t=0$, and finite support on both tails forces all $Q_t$ and $P_t$ to vanish. This contradicts the existence of a tile in $F$. Therefore **every terminal nonroot component has $g>0$** and contains an actual internal block with $h\ne0$.

For a finite factor, write $n_j(F)$ for the number of tiles of lower exponent $j$ in $F$. Then
$$
\boxed{n_j(F)=q^2|J_j|+2q\,m_j,\qquad
m_j=\min_t\min(P_t,Q_t).}
$$
Indeed $Q_1,Q_2,\ldots,Q_{q-1},Q_0$ are an arithmetic progression with common difference $-J_j$ by the two equations above. For $J_j\ge0$, $\min Q_t=m_j$ and
$$
\sum_t(P_t+Q_t)=qJ_j+2\sum_t Q_t
=q^2J_j+2q m_j.
$$
For negative current reverse the labels and interchange $P,Q$.

Finally let $H_j(F)$ sum the signed $h$ over internal blocks belonging to $F$ of exponent $j$. Summing the $c$ count minus the $a$ count in that direction gives
$$
-(f+e)H_j(F)=qJ_j-qJ_{j-3}.
$$
Here the first term counts the signed increments of lower sides and the second accounts for oppositely directed upper increments, using integer steps before reduction modulo $q$. Hence
$$
\boxed{H_j(F)=g(J_{j-3}-J_j).}
$$

The area law and the current formula apply together. In particular $|F|$ is divisible by both $b$ and $q$, and each nonzero current at a distinct lower exponent costs at least $q^2$ tiles of this one component. A component with all currents zero still requires a nonzero individual $h$, with cancellations in each direction.
