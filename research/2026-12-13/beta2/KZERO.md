# A scalar obstruction for beta triangles of every scale

Use [the block notation](DEFORMATION.md) and the [vertex figures](TREE.md). No bound on the number of T-junctions is assumed.

**Theorem.** In every tiling of $T_M$ some internal block has $k\ne0$, that is, its two words contain different numbers of $b$ edges.

**Proof.** Suppose $k=0$ on every internal block. For a side of physical direction $\epsilon\eta^j$, $\epsilon=\pm1$, prescribe a scalar increment $\epsilon(-1)^j$ times the following signed length:
$$
a\mapsto r,\qquad b\mapsto-(1+r),\qquad c\mapsto1.
$$
The increments close around every tile since $r-b'x-x^3=0$ for $x=-1$, $b'=-(1+r)$. Equivalently, the $a,c$ rays at a $\beta$ corner have exponents differing by three with the same prefactor $\epsilon$, and the opposite side supplies the sum of their lengths with the required sign. The reflected tile identity also holds since $x=x^{-1}$.

On a block with $k=0$ both banks have equal total increments, as the count difference $(fh,0,-eh)$ has signed length zero. Orient each block once and mark all subdivision points by the cumulative increments along their own banks from the common start. The two marks agree at the end. Consecutive differences of marks give scalar increments on the subdivided edges. By telescoping they give the prescribed increments on all whole sides. Every face closes, so integration on the disk gives one scalar value at every vertex.

At any true $\beta$ corner the outgoing $a,c$ increments are nonzero and opposite in sign: the two ray directions differ by $\eta^{\pm3}$. Thus that vertex is neither a maximum nor a minimum among the vertex values. Every fan of aperture $\pi$ or $2\pi$ contains a true $\beta$ corner by the vertex figures. The same is true of the two $\beta$ corners of the target, since the only representation of $\beta$ in nonnegative integer combinations of the tile angles is $\beta$ itself. Consequently the maximum and minimum of a nonconstant function on a finite vertex set would both have to occur at the single apex, a contradiction.

**Scale-two corollary.** By [single-relation rigidity](RANK.md), [the tree obstruction](TREE.md) and the theorem above, the internal block differences in every tiling of $T_2$ with $f>2$ span the full two-dimensional rational relation space. In particular two actual internal blocks have $h_1k_2-h_2k_1\ne0$.


## Directed cycles in the unrestricted case

Orient every whole $a,c$ side in direction $(-\eta)^j$, choosing the exponent of its supporting line. This is a graph on tile corners with whole sides as edges. A side passing through a T-junction is not split in this graph. Every vertex other than the apex has at least one incoming and one outgoing edge by the $\beta$ argument. If the apex has an outgoing edge, following outgoing edges gives a directed cycle. If it does not, following incoming edges from any non-apex vertex never reaches the apex and again gives a cycle. By stopping at the first repeat we can take a cycle with distinct vertices. Its drawing need not be a Jordan curve.

Multiply the scalar increments above by $f$ and work modulo
$$
D=(f+e)(2f-e).
$$
The signed difference of a block is now $-Dk$ up to orientation, since $(fh-dk)e-fk(f+e)+(-eh-dk)f=-Dk$. The scalar construction therefore works modulo $D$ for every tiling. Directed $a,c$ edges have positive increments $e,f$ modulo $D$, respectively. On any directed cycle their counts $A,C$ obey
$$
eA+fC=nD,\qquad A-C=t(f+e),\qquad n\ge1,\quad t\in\mathbb Z,
$$
using coprimality. Solving gives $A=n(2f-e)+tf$ and $C=n(2f-e)-te$. If $n=1$ then $A\ge0$ implies $t\ge-1$, so $A+C\ge3f-e$, with equality only at $(A,C)=(f-e,2f)$. If $n\ge2$ then $A+C\ge2D/f>3f-e$. Thus every tiling has a directed cycle and each such cycle uses at least $3f-e$ whole sides.
