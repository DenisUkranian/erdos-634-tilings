# Four equations per dissection scheme

Consider Erdős problem 634 with both triangles free, arbitrary real side lengths, reflected tiles and T-junctions. Fix the **number** $N$ of congruent triangles. A shape is specified up to similarity by the three labelled sides $(a,b,c)$ and has opposite angles $(\alpha,\beta,\gamma)$. Angles here are real numbers, never classes modulo $2\pi$.

**Theorem.** The set of all feasible tile shapes is a finite union of systems of the form

$$
L(a,b,c)^{\mathsf T}=0,\qquad A(\alpha,\beta,\gamma)^{\mathsf T}=0.
$$

Each matrix has at most **two rows**. Entries are integers of absolute value at most $3N+2$. At most $O(N^3)$ different systems are needed. A single map of whole sides works throughout each system. The order of individual T-junctions may change. Neither the target triangle nor alignment inequalities for T-junctions occur in the equations.

Each nonempty system gives either at most two shapes, all shapes on a straight line in normalized side or angle coordinates, or every shape. In particular there are at most $O(N^3)$ isolated shapes. The [separator construction](SEPARATOR.md) generates a list and decides existence in $2^{O(\sqrt N)}$ bit operations, with $N$ measured by value. It uses no prior classification or rationality theorem for tile shapes.

This is an algorithmic description. It does not give simple ranges of admissible scales in the known arithmetic families. The constants in the time bound are large. The arguments here are manuscript proofs, without a priority or formal verification claim.

## 1. A map of whole sides

Take an oriented sphere cellulated by $Q=N+1$ triangular faces and $s$ other faces called seams. One triangle is the exterior cap. Every edge separates a triangle from a seam. Equivalently use oriented polygon boundaries paired in reverse, with each cyclic vertex link treated as one vertex. Digons are allowed. Each ordinary triangle has its three side labels in either cyclic order.

A seam has two nonempty consecutive banks, separated by two marked ends. Its formal angles are zero at the ends and $\pi$ at all other corners. Each cap side is alone on a bank of a different seam. The three cap corners must represent distinct vertices. Require at least one ordinary triangle corner at each vertex. At a cap corner allow no flat seam corner, and elsewhere at most one. The rules below are the only numerical conditions.

* At each internal seam equate the sums of the lengths on its two banks.
* At each vertex away from the three cap corners set the sum of ordinary triangle angles and flat seam angles equal to $2\pi$.

There is no length condition at a seam containing the cap. Its other bank determines that side of the target. No angle test is imposed at a cap corner.

For a permutation description number the $3Q$ whole triangular sides. Write $F$ for successor around each triangle. For a seam record the two lists in their respective triangle traversal directions. Reverse each list and concatenate them to obtain a cycle of $S$. The cycles of $FS$ are exactly the vertices, indexed by the starts of the triangular sides. A start contributes a flat seam corner precisely when its side is not first on its bank in the original lists.

**From geometry to a map.** Along an internal straight seam cut the two partitions at every common endpoint, keeping whole sides intact. Include one exterior seam per target side against the reversed cap. Open each resulting interval into a narrow topological polygon with the two banks as boundary. At a vertex where a side passes straight through, the straight sector of that side becomes the flat polygon corner on the opposite bank. Equivalently, replace a thin strip about a seam by its two ordered boundaries, tapering it to zero at both ends. This preserves the sphere, including where other seams end on the strip. The resulting map satisfies the rules. A genuine tile touches a seam only on a single side, the banks have no repeated internal point, and each seam meets each of its vertices once. These observations ensure simplicity of the flag triangulation used later.

## 2. Why the order of cuts across banks is unnecessary

Let $V$ count the vertices of the map and $P$ its flat seam corners. Euler's formula and the total seam degree give

$$
V=2Q+2-s,\qquad P=3Q-2s.
$$

The sum of the ordinary angles at the three cap corners is therefore

$$
N\pi+P\pi-2\pi(V-3)=\pi.
$$

Each is positive, so each is strictly less than $\pi$.

Collapse a seam to the real interval of its common total length, marking the partial sums from the two banks in opposite directions. Subdivide at their union and identify equal subintervals with reversed orientation. There is no prior choice of an interleaving. To check the links, contract the zero seam sectors between successive triangle corners.

* At an end this joins the two adjacent corners directly. A vertex with no flat corner keeps its link, with the cap sector omitted if the vertex is on the boundary.
* Removing one flat sector leaves a chain of ordinary angles of sum $\pi$. For a single cut the straight side opposite it supplies the other half of its link. If this side is on the cap the chain is a boundary fan.
* Coincident cuts from opposite banks join two such chains to make one circle of angle $2\pi$. They are distinct chains since each old vertex has at most one flat corner. Each chain participates exactly once.

These operations account for all links. Replacing the seam polygons by intervals preserves connectivity. After removal of the cap there is one simple boundary with three distinguished corners. Its additional vertices are distinct chains, each attached to just one interior point of a cap side. All interior angles sum to $2\pi$ at each interior vertex. Boundary angles are $\pi$ except at the three corners whose sum is $\pi$. Thus the total boundary turn is $2\pi$. The angle sum formula for a triangulated surface gives Euler characteristic one, hence the connected orientable surface is a disk.

Develop the flat disk by continuation from an ordinary triangle. Interior links have trivial holonomy and the interior is simply connected. The boundary consists of three straight runs, with positive lengths and turns strictly between zero and $\pi$. It traces a nondegenerate triangle once. Off the developed edges, the winding number of the boundary is the sum of the indicators of the oriented ordinary triangle interiors, since interior edge contributions cancel. Therefore there are no overlapping interiors and no triangles outside the target. Closedness gives coverage. This also explains why imposing the target area separately is unnecessary.

## 3. Compression and the number of systems

Each seam equation has the difference of two side histograms as its row. For a vertex with $p,q,r$ ordinary corners of the three types and $h$ flat sectors, use $\pi=\alpha+\beta+\gamma$ to get the homogeneous row

$$
(p+h-2,\ q+h-2,\ r+h-2).
$$

Keep independent original rows over $\mathbb Q$ in each matrix. Rank three in either matrix is impossible for a positive solution. Hence at most two rows of each kind suffice. The entire construction, including the sphere map, is unchanged when the shape varies in a retained system. New coincidences of cuts are covered by Section 2.

## 4. How many systems are needed?

The [angle balance and sine argument](INFINITE.md) uses only Sections 1–3 above. It shows that each map permits at most two isolated shapes or a whole line of shapes or every shape. In the nonsquare case all isolated candidates lie in a common set of size $O(N^3)$, and only a full right-triangle interval can occur as a continuous family. Retain one feasible map per point and one for that interval if present. At a square the ordinary grid suffices. This proves the stated bound for the union.

One need not compare algebraic coordinates of isolated points to make this reduction. For angular rank two group by the fixed angular ray and keep any feasible map. At angular rank one group by the angular line and the first side equation that does not hold identically on it. Keep one feasible witness per nonempty subset of its at most two intersection points. Equality of the subsets can be tested in fixed dimension by the polynomial sign formulas in [Section 5 of the separator proof](SEPARATOR.md), testing for a point in the symmetric difference. A full interval needs no such side equation. Angular rank zero is impossible at nonsquare counts.

## 5. Exact controls

[The whole-side checker](banks.py) reads pairs of bank lists, computes vertex cycles and checks exact angles for a prescribed integer triangle and cap. It also overlays accepted banks and checks the resulting darts by [the earlier independent criterion](LOCAL.md). On the [322-tile certificate](../../disk-certificates/disk-322.json) there are 453 seams and 969 whole sides. Reconstruction gives 1,032 darts. All 343 transpositions within individual banks preserve their lengths but fail the angle test.

[The symbolic extractor](forms.py) discards the target measurements and returns bases for a completed map. For that same example it obtains

$$
6a-5b=0,\qquad 3b-2c=0,\qquad \alpha+2\beta-\gamma=0.
$$

Thus this map is rigid up to similarity, with primitive sides $(5,6,9)$. Its three exterior rows give $(9c,14c,14a+5c)$. The program also tests grids with free shape, including merged seams whose two banks have coincident cuts. These programs check particular certificates and small enumerations. They do not implement the full separator search.
