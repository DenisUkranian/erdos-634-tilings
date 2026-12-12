# A tree obstruction for beta triangles of every scale

Use the notation of [the seam identities](DEFORMATION.md). In particular a block is the part of an internal straight seam between consecutive common endpoints of its two whole-edge partitions, and the difference of the two count vectors is
$$
(A,B,C)=(fh-dk,fk,-eh-dk).
$$

**Theorem.** Every tiling of $T_M$ has an internal block with $h\ne0$. In particular no tiling can use only the exchange $fb=d(a+c)$, even in the presence of arbitrary permutations, common letters, reflections and T-junctions.

## 1. Vertex figures

Write $t=\gamma$, so $\alpha=2t-\pi$ and $\beta=2\pi-3t$. The number $t/\pi$ is irrational since $\eta+\eta^{-1}=-e/f$ is rational and nonintegral. A fan of $p$ copies of $\alpha$, $q$ of $\beta$ and $w$ of $\gamma$ covering $m\pi$ therefore satisfies
$$
-p+2q=m,\qquad 2p-3q+w=0.
$$
Thus the possible triples are

| Aperture | Triples $(p,q,w)$ |
| --- | --- |
| $\pi$ | $(1,1,1),(3,2,0)$ |
| $2\pi$ | $(0,1,3),(2,2,2),(4,3,1),(6,4,0)$ |

At an interior vertex take only true tile corners. A tile passing straight through occupies one half-plane, so the remaining fan has aperture $\pi$ in that case and $2\pi$ otherwise. Every displayed fan contains a corner of type $\alpha$ or $\gamma$. At the target apex the equations with aperture $3\alpha$ instead force $(3,0,0)$.

## 2. Collapse and lift

Suppose $h=0$ on every internal block. Set $\zeta=\exp(i\pi/3)$ and replace each directed edge with physical direction $\epsilon\eta^j$ by the following vector, with $\epsilon=\pm1$:
$$
a\mapsto-\epsilon\zeta^j,\qquad
b\mapsto0,\qquad
c\mapsto\epsilon\zeta^j.
$$
Each tile closes by the specialization $s=-1$, $x=\zeta$ of the formal tile identity. Both words on each block give the same total vector, since $C-A=-(f+e)h=0$.

To include all T-junctions orient each block once, and mark each breakpoint by its cumulative vector along the bank where it is a whole-edge endpoint. At common endpoints both values agree. Use differences of these marks for the subdivided edges. Every original whole edge gets its prescribed total by telescoping. Faces close and the disk is simply connected, so integration gives consistent vertex positions in $\mathbb Z[\zeta]$. On each subdivided edge interpolate by the straight lattice path, possibly empty. A whole side may now **backtrack**, even a $b$ side. Its entire path still lies in one straight lattice line, because every subdivision mark is on that line.

Let $G$ be the graph of this triangular lattice, with its unit edges and no filled triangles. Each tile boundary maps to at most two intersecting lattice lines. Indeed the $a,c$ lines coincide by the collapse of the $b$ endpoints, and the $b$ line is transverse. This union is a tree, so the boundary map extends over the tile into $G$. These extensions agree on common boundaries. Lift the resulting map of the disk to the universal covering tree of $G$.

A whole $b$ side has the same lift at both endpoints since its path lies on a single line and returns to its start. A whole $a$ or $c$ side has adjacent endpoints in the tree, since the path along its line reduces to one unit edge. These statements concern **whole sides**, independently of backtracking.

All exterior paths lie on one horizontal line of $G$ since the exponents are $0,3,-3$. Thus the lifted boundary lies on one lift $L$ of this line. At the apex the middle $\alpha$ corner has one $c$ side on an inner ray of exponent $1$ or $-1$. Its unit step is transverse to $L$. The maximum distance $D$ from $L$ among the finitely many lifted true tile corners is therefore positive.

## 3. The maximum cannot occur

Take a vertex $V$ attaining $D$. It is interior. Every whole $a$ or $c$ side starting at $V$ has to go to the **same** neighbor of its lift, the unique one closer to $L$. In particular all their outgoing unit vectors in $G$ coincide.

At each true corner the projected turn between the two physical rays, before the extra minus sign for $a$, is the specialization of its angle at $t=\pi/3$. In counterclockwise order these turns are $-\pi/3,\pi,\pi/3$ for $\alpha,\beta,\gamma$, respectively. The line of any incident $b$ ray is transverse to the common outgoing direction, by considering the other side at its corner. Consequently a $b$ ray cannot be shared with a whole $a$ or $c$ side starting at $V$, even if the two physical lengths differ.

Nor can two adjacent true corners share a $b$ ray. For $\alpha,\alpha$ their two other rays both carry $c$ and make projected turn $-2\pi/3$. For $\gamma,\gamma$ they both carry $a$ and make projected turn $2\pi/3$. For a mixed pair the projected turn is zero, but one other ray carries $a$ and the other carries $c$, so their outgoing unit vectors are opposite. All cases contradict the common neighbor property.

Every fan in Section 1 has a $b$ incidence. Thus $V$ must have a through tile, with all $b$ incidences on the two extreme rays of the remaining half-plane. The fan $(3,2,0)$ has three such incidences and is impossible. In the fan $(1,1,1)$ the two incidences must occupy both extreme rays. Hence two opposite whole $b$ sides start at $V$. Both far endpoints have the same lift as $V$, so are again interior maxima.

Following one of these $b$ sides and repeating in the same physical direction gives arbitrarily many consecutive steps of fixed positive length $b$ on one straight line inside a bounded triangle. This is impossible, proving the theorem.
