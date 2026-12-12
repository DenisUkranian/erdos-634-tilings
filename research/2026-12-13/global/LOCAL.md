# A local arithmetic test with a subexponential bound

Let $R,T$ be nondegenerate integer-sided triangles with $[T]=N[R]$, $N$ a positive integer. Brackets denote area. Let $B$ be the input bit length. Reflections and T-junctions are allowed.

**Theorem.** Two local joins on integer strings decide this instance in $2^{O(\sqrt N\log(N+1))}\operatorname{poly}(B)$ bit operations. This also bounds the decision time for the original question at $N$, using the [arithmetic reduction](../../uniform-reduction/PROOF.md) and its classification inputs. The bound is subexponential in the *value* of $N$, and far too large to recommend unrestricted search at 3431.

The earlier [seam theorem](../../../docs/exact-seam-certificates.md) and [disk development](../../../docs/audits/disk-realization-2026-10-06.md) already give decidability. Here we eliminate global incidence tests from the acceptance rule and bound the size of intermediate descriptions even though the map is unknown. A [polynomial formula](POLYNOMIAL.md) expresses the criterion without a geometric predicate. The simpler classification by parameters remains open.

## 1. An exterior face removes the topology tests

Use $N$ faces of type $R$ and one distinguished triangle of type $T$, called the cap. Choose either cyclic order on each triangle and cut its sides into positive integral lengths. An oriented piece of a side is a **dart**. At its start write the corresponding corner label or a flat mark of angle $\pi$. The cap has its own four labels.

Let $F$ be successor around a face. Pair the darts by a fixed-point-free involution $J$ matching equal lengths, identifying endpoints in reverse order. Test **every cycle of $FJ$**, reading the starts of its darts.

* With no cap mark the angles must sum to $2\pi$.
* With exactly one cap mark the ordinary angles must sum to that mark's angle.
* Two or more cap marks fail, even if some are flat.

Use at most $D=4N+2$ darts including the cap. No coordinates, connectivity, planarity, face simplicity or Euler characteristic are tested.

**Necessity.** Mark every genuine vertex on each side through it. On a maximal internal line segment covered by tile edges the banks are two partitions into whole sides with a common initial endpoint. Each cut is at a prefix length. Each atom is a positive difference of prefix lengths. Exterior edges are whole tile sides. This is the integer-atom argument in the seam theorem. If $I$ counts interior vertices without a straight-through tile, $J_0$ the T-junctions and $b$ the boundary vertices, the corner sum gives $N=2I+J_0+b-2$. There are $3N+J_0+b=4N+2-2I$ darts. Reverse the exterior boundary to make the cap. The local rule follows. We may restrict atom lengths to positive elements of

$$
\mathcal L=\{i r_1+j r_2+k r_3:\ |i|,|j|,|k|\le3N,\ i,j,k\in\mathbb Z\},
$$

where $r_1,r_2,r_3$ are the sides of $R$. This follows from the same prefix argument.

**Sufficiency.** Glue the abstract polygons as prescribed. The result is a union of closed orientable surfaces, even if some edges of one face are identified. Each edge has two half-neighborhoods and the small corner intervals at a vertex form a single circle, precisely its $FJ$ cycle. Each cycle is a distinct vertex. The cap boundary is simple since no two of its marks belong to one vertex. In particular no two of its sides can be paired. Its closure is an embedded disk.

On the cap component all angular defects vanish except at the three genuine cap corners. Their sum is $\sum(2\pi-2\theta_i)=4\pi$. The total defect is $2\pi\chi$ by adding polygon angle sums and counting each edge twice. Hence the cap component is a sphere. Removing the open cap gives a flat disk with straight boundary runs and the three prescribed angles.

Develop the disk into the plane. A face placement continues across each interior edge on the opposite side. Around each interior vertex the total angle is exactly $2\pi$. The Euclidean charts on the simply connected interior therefore have trivial holonomy. The finite boundary fans extend the map continuously to the closed disk. Its boundary turns by the three exterior angles and has the prescribed lengths, so it traverses a congruent copy of $T$ once.

Off the developed edges the boundary winding number equals the sum of face indicators. Interior directed edges cancel and every ordinary face has positive orientation. Consequently the interiors are disjoint, no face goes outside $T$, and closedness gives coverage everywhere. This component alone uses $[T]/[R]=N$ ordinary faces. There is no room for an additional closed component.

## 2. Exact angle arithmetic

Put $H=16[R]^2$, the integer Heron product. For a tile angle opposite $a$ with adjacent sides $b,c$ use $(b^2+c^2-a^2,1)$ representing $b^2+c^2-a^2+i\sqrt H$. For a cap corner use the analogous real part and second entry $N$, since $16[T]^2=N^2H$. A flat mark is $(-1,0)$. These vectors have the required arguments. Multiply by

$$
(x,y)(z,w)=(xz-Hyw,xw+yz).
$$

Starting at $(1,0)$ each added angle lies in $(0,\pi]$. Count completed turns by each transition from the half-open lower half-plane (including the negative real axis) into the upper half-plane (including the positive real axis). Compare the turn counter and final ray. Positive ray equality uses zero determinant and positive scalar product. The products have $O(N(B+1))$ bits. A vertex summary needs only eight nonnegative counts bounded by $D$.

## 3. Two joins

Each dart is a node with three ports. Ports $I,O$ are the incoming and outgoing face ports. Port $J$ is the pairing port. Store face type and cyclic order, starting offset on that perimeter and length. A dart stops at or before the next genuine corner. The offset from the first corner determines the start label.

* An $O$–$I$ join continues around the same face type and order. Offsets advance by the dart length modulo the perimeter.
* A $J$–$J$ join matches equal lengths. Both directions of passage are available at this join.

There are two independent systems of directed paths inside the nodes.

| System | Passage at one dart | Value added |
| --- | --- | --- |
| Face | $I\to O$ | Length of this dart |
| Vertex | $I\to J$ | Start label |
| Vertex | $J\to O$ | Zero |

An $O$–$I$ join continues both systems in parallel. A $J$–$J$ join continues just the vertex system in the two opposite directions. Closing a face requires total length exactly one perimeter, preventing extra laps. Closing a vertex applies Section 1. Starting at the incoming port of dart $d$, the next incoming port on the vertex path is precisely that of $F(J(d))$.

## 4. Arithmetic recurrence

Make a table indexed by the number of nodes $1\le m\le D$. Store only

1. exposed ports with local data needed for joining,
2. directed endpoint bijections of the two path systems on these ports, with lengths or eight counts on the paths,
3. the numbers of closed tile and cap faces, bounded by $N$ and 1.

Start with every single node with its three free ports. For $m=i+j$, combine any two records of sizes $i,j$. Choose any partial matching **between** the two port lists using allowed joins, including the empty choice. Concatenate paths and add summaries. Reject each failed closure and forget successful closed paths, updating face counts. Keep records up to renumbering of exposed ports, or simply keep all numberings. Discard records with more than

$$
w=\min(3D,47\lceil\sqrt D\rceil)
$$

exposed ports. Accept a record of any size at most $D$ with no exposed ports and exactly $N$ tile faces and one cap.

By induction every record represents a partial wiring. Subsequent joins use only the stored information. Self-pairings of one dart never arise. Face cycles have at least three darts. Section 1 proves soundness without testing embeddability.

**Completeness of the cutoff.** A genuine tiling with cap gives a planar graph on the darts. Draw each face cycle just inside its face and connect paired darts across the shared atom. The maximum degree is three, including multiplicity. Apply the [Lipton–Tarjan separator theorem](https://www.cs.princeton.edu/courses/archive/fall06/cos528/handouts/sepplanar.pdf) to the simple underlying graph of each induced piece of size $m$. Obtain parts $A,B,Z$ with no edges from $A$ to $B$, $|A|,|B|\le2m/3$ and $|Z|\le\sqrt{8m}$. Recurse on $A,B$, join their results, then add the vertices of $Z$ singly. Omit empty subtrees. At every merge join all actual edges between the children.

Every exposed edge goes to an ancestor separator or touches the separator currently being added. This covers a singleton leaf by taking it as its own separator. The number of exposed ports is at most

$$
3\sum_{j\ge0}\sqrt{8D(2/3)^j}<47\sqrt D .
$$

The decomposition proves that the table contains a witness. Finding a separator of an unknown graph is never a step of the algorithm.

**Cost.** Use $\mathcal L$ for atoms. Offsets and face-path lengths are sums of at most $D$ atoms, so their three coefficients are bounded by $3ND$. Enumerate these lists and filter by comparison with perimeters and corners. All lengths therefore have polynomially many choices in $N$, even for very large input sides. Path labels, counts and types also have polynomially many choices. A port list, its bijections and summaries use $O(w\log(N+1))$ bits as indices into these lists. Trying all pairs of records, cross-matchings and numberings costs $2^{O(w\log(N+1))}$ times a polynomial in $B,N$. One predecessor per record suffices to recover a gluing.

For the all-integer reduction the classical checks and [candidate generator](../../uniform-reduction/candidates.py) require polynomial time in the numerical $N$. Generated sides have polynomial size in $N$. The exponent is unchanged.

[The reference program](cycles.py) checks the local rule, including vertex cycles and angle windings. It runs a small exhaustive expansion and a 322-tile test with partial contacts. It does not implement the optimized separator table. The complexity bound is a mathematical argument. The [previous obstruction](../../../docs/audits/seam-automata-global-width-2026-10-07.md) rules out constant width for all fixed-shape dilations. Here the width grows with $N$.
