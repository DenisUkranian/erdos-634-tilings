# A square-root exponent for the unknown-map problem

**Theorem.** Given the value $N\ge1$, one can generate the [shape systems](SHAPES.md) for all dissections into $N$ congruent triangles, and decide whether any exist, in $2^{O(\sqrt N)}$ bit operations. For a prescribed pair of integer-sided triangles of input bit length $B$ the bound is $2^{O(\sqrt N)}\operatorname{poly}(B)$. All directions, reflections and arbitrary T-junctions are included. There is no input embedding, direction bound, classification of the shapes or oracle for tiling.

The [earlier bound](LOCAL.md) had an extra $\log(N+1)$ in the exponent. Two costs have to be controlled simultaneously. We store partial counts at a vertex of degree $d$ in $O(\log(d+1))$ bits and pay for them when a cycle first cuts the vertex. We also keep the cyclic order of an embedded interface to avoid paying for arbitrary permutations.

## 1. Local data on a triangulated sphere

Subdivide the map in [the whole-side construction](SHAPES.md) into flags. Place one center in each triangle and seam face and a midpoint on each side, and draw the barycentric triangles. Now remove the midpoint of each whole side, replacing its four triangles by two triangles joined on the diagonal from the triangle center to the seam center. The result has $m_0=6(N+1)$ triangular flags. They have one vertex of each kind, a triangle center $T$, seam center $S$ and old vertex $V$. For genuine tilings this is a **simple** triangulation. A triangle has three distinct vertices and three distinct seams, and a seam boundary visits each vertex once by the common-endpoint split.

Conversely we allow oriented sphere triangulations with parallel edges in the search. The $T,S,V$ colors make each flag nondegenerate. Erasing the subdivisions to recover the polygons gives one whole side for each $TS$ edge, running between the opposite vertices of its two flags. The following finite labels and additive counters suffice.

* At $T$ require degree six and one fixed face type, either an ordinary triangle in one of the two orders or the cap. Put the side number on each $TS$ edge and the corner number on each $TV$ edge. Each flag checks incidence with the correct start or end, determined by its orientation. This forces the cyclic order and each side exactly once. Count the two face types globally as centers close, requiring $N$ and one.
* At $S$ put a bank bit on each incident $TS$ edge. On $SV$ compare the two adjacent bits. A change means an end and equality means a flat corner. Require exactly two changes. Count side labels separately in the two banks. Either there is no cap and one emits the internal length row, or there is exactly one cap side, alone on its bank. In the latter case save the opposite histogram if the target is wanted. Two changes ensure nonempty consecutive banks.
* At $V$ count ordinary corners by type, cap corners and flat seams. Enforce the corner and flat restrictions in Section 1 of the shape theorem. Emit the angle row unless a cap corner occurs.

One can count an edge just once at each endpoint by using only its incident flag with positive cyclic color order $T,S,V$. The two flags at each edge have opposite orders. Put the two expected bank bits in order on the $SV$ edge. Thus all nonadditive comparisons concern a single flag or opposite flags at an edge. The remainder uses a fixed number of counters per vertex. Combine finalized rows into two rational row spaces of dimension at most two, discarding rank three. Bases can be selected from original rows. The global data have $O(\log(N+1))$ bits, including three optional exterior histograms.

## 2. A simple cycle with degree costs

The construction adapts the circle-packing and centerpoint method of [Spielman and Teng, *Disk Packings and Planar Separators*](https://www.cs.yale.edu/homes/spielman/PAPERS/planarSep.pdf). An unweighted bound on the number of separator vertices alone would not suffice.

In a simple sphere triangulation of $m$ faces, put $w_v=\lceil\log_2(1+\deg v)\rceil$. Then $w_v^2\le4\deg v$, so $\sum w_v^2\le12m$. For $m\ge16384$ there is a simple cycle of cost at most $7\sqrt m$ whose two sides each have at most $3m/4+7\sqrt m$ faces.

Use the circle packing theorem on the sphere, with one disk per vertex. The gaps are triangular by maximal planarity and uniqueness of the sphere embedding. Mark one point in each open gap. By the centerpoint theorem in dimension three a point of the unit ball has at most $3m/4$ marks in either open half-space of every plane through it. It is interior since a tangent plane at a boundary point would leave at least $m-1$ marks on one side. Rotate this point to $(a,0,0)$ and use the ball automorphism

$$
(x,y,z)\longmapsto\frac{(x-a,\sqrt{1-a^2}\,y,\sqrt{1-a^2}\,z)}{1-ax}.
$$

It maps planar sections to planar sections and spherical disks to spherical disks, and centers the marks as required.

For a random great circle the probability of meeting a disk of angular radius $r\le\pi/2$ is $\sin r$. For a larger disk it is one. In both cases the square of the probability is at most four times the disk's fraction of the sphere area. Cauchy–Schwarz gives expected cost at most $2\sqrt{12m}<7\sqrt m$. Choose a circle below the stated bound avoiding tangencies, contact points and marks.

Each disk met contributes one connected circular arc unless the whole circle is inside it, which balance excludes. Between successive disks the circle travels in a gap, so the disks are neighbors. There must be at least three disks. Otherwise deleting at most two vertices leaves the other vertices connected, all uncut disks on one side, and all uncut gaps there as well. Each triangular gap touches at least one uncut disk, and at most two gaps could be cut. This contradicts balance for large $m$.

The cyclic list of $k$ distinct disks gives a simple cycle. Draw the packed graph by spokes from a point inside each disk to its tangencies. In each traversed gap deform the arc to the tangency of the two disks in that gap, sliding its endpoints on the boundary. In each disk replace the connecting arc by the corresponding two spokes. The deformation avoids all marks of untraversed gaps. Hence those marks keep their sides, up to global choice of orientation. This follows by taking winding numbers in a chart with one untraversed mark at infinity. At most $k$ gaps were traversed. This proves the cycle assertion.

## 3. Recursion with old artificial faces kept

Cut a genuine witness on that cycle. Close each disk by a fan of $k$ new **artificial** triangular faces from a fresh center to the boundary. The new triangulations are still simple. Each has at most

$$
3m/4+2k\le 7m/8
$$

faces. Repeat on **all** faces of each sphere, including the artificial ones, until fewer than 16384 remain. A later cut is allowed to cross earlier fans. Only existence of this decomposition matters. No numerical circle packing is computed.

Along a branch of the recursion the sum of cycle costs is bounded by

$$
C\sqrt{m_0},\qquad C=\frac{7}{1-\sqrt{7/8}}.
$$

The number of surviving artificial faces is at most this quantity. A vertex incident to an artificial face is exposed. For an original vertex charge its counters at the **first** cut on that branch that contains it. Until then its star is untouched. After a cut, each copy is incident to an artificial face. This remains true at every later cut retaining the vertex, since a fresh fan is added whenever the cut goes through it. Its partial real counters never exceed the original degree. New fan centers have no original incidences. Thus the sum of the bit costs of all exposed counter vectors is $O(\sqrt{m_0})$, even for highly unequal degrees.

## 4. Records and joins without named ports

A record represents at least one oriented triangulated sphere with some artificial faces.

1. Store the embedded graph of all artificial faces, with their sides, marked triangular sectors, cyclic orders at vertices and finite real flag labels along its real boundary. At a vertex keep the gaps occupied by real sectors. Components may be stored separately.
2. Store the partial real counters and vertex types at exposed vertices. Store total size, finalized triangle counts and accumulated row spaces. Check each complete vertex once, when its last artificial incidence disappears. Real edges are checked as soon as their two flags are present.
3. Require a size bound of $m_0$ faces and the two interface bounds of Section 3. For the counter bound one may use a sum, over exposed vertices with real incidences, of $\lceil\log_2(1+d_{\rm real})\rceil$ at most $\lceil C\sqrt{m_0}\rceil$, where $d_{\rm real}$ counts real flags there. Use self-delimiting binary for the fixed collection of counters.

The embedded graph takes linear bits in its number of edges. For each connected component choose a rooted spanning tree, encode its contour by parentheses and insert the remaining half-edges in contour order. Their pairing is noncrossing in the complementary disk, so another parenthesis string suffices. The marks and labels cost constant bits per incidence. Delimit and sort the component strings. One may minimize over roots and trees in exponential time in the interface size. No nesting information about separate components is needed. The record already has a sphere witness, and the operation below depends only on exposed incidences. In particular no test asks whether two hidden chords of a new sphere have the same endpoints.

Initialize with all spheres below the fixed cutoff with all possible real and artificial flags satisfying the completed checks. In each of two records choose a center whose entire star is an artificial fan with a simple cyclic boundary of the same length $k\ge3$ on both sides. Remove the two fan interiors and zip the boundary cycles in opposite orders, trying each cyclic shift. This glues disks to a sphere. Preserve every other artificial face. Update real edge checks, merge exposed vertex summaries, finalize the newly closed vertices, and recompute the exposed graph from its surviving sectors. The disks have disjoint interiors before the join. Only vertices and edges of the selected boundary cycles are identified. Consequently the stored data suffice, also when an old artificial component is split or joined. Parallel edges are harmless. No permutation of arbitrary vertex names is tried.

Discard records over the bounds. Process to closure, retaining one predecessor per distinct record. There are at most $2^{O(\sqrt{m_0})}$ records, including polynomial choices of global data. Repeatedly scanning all pairs, fan choices and cyclic shifts still has that bound, even if one new record is found per scan. Every derived record has a sphere witness by construction. Conversely the decomposition of a genuine tiling gives all required records by induction, since zipping its latest two fans is among the allowed operations. Equality of records suffices to substitute a different witness at a join. A record with no artificial incidence and the required face counts gives a complete map. Keep its row spaces subject to the last feasibility test.

## 5. No shape classification in the last test

For a specified integer pair check the exterior histograms in the chosen order and the completed equations directly. The [integer argument test](LOCAL.md#2-exact-angle-arithmetic) handles angle sums in polynomial bit time. For the free problem use four real variables for $a,b,c$ and the positive square root of the Heron product. Normalize $a+b+c=1$ and impose strict triangle inequalities. A vertex row asserts that a nonnegative sum of at most $3N$ angles is exactly $\pi$ or $2\pi$. Retain a basis of original rows with their apertures during the joins.

The complex number $b^2+c^2-a^2+i\sqrt{16[R]^2}$ has argument $\alpha$, where $[R]$ is tile area. Form the product for every prefix of the angle list, starting at one. A full turn occurs on passing from the lower half-plane, including the negative real ray, to the upper half-plane, including the positive real ray. All increments are strictly between zero and $\pi$. Test final ray and turn count. At most one completed turn is allowed, so one may specify no transition, or disjoin over the index of the unique transition. Products expanded in the four variables have degree $O(N)$ and coefficient bit lengths polynomial in $N$. The resulting sign formula has polynomial length.

The fixed-variable real decision theorem of [Renegar, 1992](https://doi.org/10.1016/S0747-7171(10)80003-3) gives polynomial bit complexity for this last step. Thus the separation bound includes the free choice of the two triangles. This is a worst-case bound in the numerical count. The large theoretical cutoff and state bound do not give practical running times for the open examples.
