# A switch at a beta corner forces a full rectangular strip

Consider $T_2(e,f)$ with coprime $1\le e<f$, $f/3<e$. Write $a=ef$, $b=f^2-e^2$, $c=f^2$, $P=3f^2-e^2$. The tile has angles $\alpha,\beta,\gamma$ opposite $a,b,c$, respectively, with $3\alpha+2\beta=\pi$, $\gamma=2\alpha+\beta$ and $\alpha/\pi$ irrational. The target has legs $2fc$ and base $2eP$. T-junctions and reflections are allowed throughout. On a side read away from a beta corner, $c^j$ means $j$ consecutive edges of length $c$ with angles $\beta,\alpha$ in this order. Similarly $a^k$ means $\beta,\gamma$.

**Corner theorem.** At each beta corner the two initial edges have lengths $a,c$. On the $c$ side either the prefix extends to $c^{e+1}$, or the first change is from $c^j$ to an $a$ starting with $\beta$, with $1\le j\le e$. On the $a$ side either the prefix reaches $a^f$, or the first change is from $a^k$ to a $c$ starting with $\beta$, with $1\le k<f$.

* For a change after $j<e$ the entire parallelogram with incident lengths $jc,fa$ is an actual $j$ by $f$ grid. In particular the other side starts with $a^f$.
* For a change after $k<f$ the corresponding $k$ by $e$ grid with incident lengths $ka,ec$ is actual. In particular the other side starts with $c^e$.

Thus at least one of the two sides starts with a homogeneous run of physical length $\ge ec=fa$. These conclusions are about the actual tiles of the given tiling.

**Turn bound.** Suppose one side beginning with $c$ has no $a$ edge and its initial run has length $j<f$ with $j\le 2e$. If the other side has at most $f$ edges of length $a$ in total, then its initial $a$ run has length $\ell$ satisfying
$$
1\le\ell\le j-e.
$$
In particular, if this other side starts with exactly $f$ such edges and contains no more of them, then no initial run $j< f$ with $j\le 2e$ can occur.

This proof adapts the diagonal induction in Bonfioli's [rule M](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/LaczFormalMJMain.lean) and the [earlier column arguments](https://github.com/DenisUkranian/erdos-634-tilings/blob/076265c0c5ebb9fe22c5b394302caff976bc372b/docs/prime-case-candidate.md). In particular, forcing the next beta after a short $c$ prefix is the local part of Bonfioli's result. The two strip implications and the turn bound use the matching height $fa=ec$.

## 1. Local geometry

Use oblique coordinates at a beta corner with unit steps of physical lengths $p$ horizontally and $q$ vertically, where $(p,q)=(a,c)$ or $(c,a)$. Both axes follow the actual sides of the target. In lattice coordinates the up cell has vertices $(i,r),(i+1,r),(i,r+1)$ and the down cell has vertices $(i+1,r),(i,r+1),(i+1,r+1)$. Their common diagonal has length $b$. The union is a parallelogram. An up cell has angle $\beta$ at its left base point. In the order $(a,c)$ the other angles are $\gamma,\alpha$. In the order $(c,a)$ they are $\alpha,\gamma$.

Both target sides have length, in either choice of units, greater than $\max(f+e,2f-e)$. For the base, divide by $fc$ and put $r_0=e/f$. Then $6r_0-2r_0^3>\max(1+r_0,2-r_0)$ for $1/3<r_0<1$ by concavity and the endpoint values. Thus all points with nonnegative coordinate sum at most this bound lie strictly short of the third side.

We use three standard length facts. An integral chain of length $nb$ with $n<f$ consists only of $b$ edges, and one of length $na$ with $n<f$ consists only of $a$ edges. A chain of length $nc$ with $n<f$ contains no $b$ and has $hf$ edges of length $a$ and $n-he$ edges of length $c$ for some integer $h\ge0$. In particular it is pure for $n<e$. For the first reduce modulo $f$. For either of the latter two write the $b$ count as $lf$. In the $nc$ case the counts of $a,c$ are then $hf-l(f-e)$ and $n-he-l(f-e)$. If $l>0$, nonnegativity requires $h\ge1$ and $n\ge f$. In the $na$ case with counts $A,C$ of $a,c$ the equation is $(n-A+l e)e=f(l f+C)$. If $l f+C>0$ then $l f+C=t e$ with $t>l$, giving $n=A+tf-le\ge f$.

On an internal segment formed by whole tile edges, the opposite bank covers the segment by collinear edges. At an endpoint cut by the interior of such an opposite edge we say that edge straddles it. If neither endpoint is straddled the opposite bank is a whole chain. This follows by considering straight sectors on the two banks, including all T-junctions. A crossing of two nonparallel straddling edges at the same point is impossible by disjoint interiors.

## 2. The local down-cell rule

At level $r$ take $w$ consecutive up cells in positions $0,\ldots,w-1$, from the vertical boundary. Assume $r+w$ is strictly below the side bound of Section 1. Up to the right endpoint $J=(w,r)$ the lower bank is filled by tiles or is outside the target. At $J$ assume either

* the horizontal segment continues to the right as an edge with the lower half-plane filled or exterior, or
* a vertical edge straddles $J$ on the right and the lower left sector is filled by the preceding row.

In particular no edge on the far bank of the diagonal from $J$ towards $(w-1,r+1)$ passes through $J$. The first option also covers the original horizontal side. In the sequel a filled bank means the local neighborhood on that side is occupied by the specified cells. Assume $w<f$ for $p=a$, or $w\le e$ for $p=c$.

**Rule.** The down cell above every one of the $w$ up cells is forced, including the last one. At a position with horizontal continuation, the next upper edge must therefore begin with $\beta$. The sum consumed by the last two tiles is $\alpha+\gamma$, and $\beta$ has no other expression as a sum of tile angles by irrationality.

**Proof by induction on $w$.** For positions before the last one use the rule on the shorter prefixes. Let $D_s=(w-s,r+s)$ for $0\le s\le w$. The last diagonal begins with $D_0D_1$. Until its far bank is identified, the triangular patch has just its first row of $w$ up cells and the $w-1$ intervening down cells.

If the far edge straddles $D_1$, it cannot straddle it horizontally as well. The horizontal wall from the vertical boundary to $D_1$ has a whole upper chain of length $(w-1)p$. This is pure by the length facts. Its first tile has angle $\beta$ at the vertical boundary, since that wedge is between the horizontal wall and the boundary. Thus it is the first up cell of the next row. Every later one is forced by the rule on smaller widths, providing all the intervening down cells. The shorter row is now standard, so the diagonal continues to $D_2$.

The same reasoning repeats. If $D_s$ is straddled along the diagonal and $s<w$, the upper cover of the horizontal wall ending there is pure, which gives the next shorter standard row and hence the diagonal to $D_{s+1}$. The far bank must straddle $D_{s+1}$ as well. Otherwise the full length $(s+1)b$ starting at $J$ would force a pure $b$ chain aligned at every vertex including $D_s$. This is impossible at $D_w$, on the vertical boundary. For $w=1$ the first straddling is already impossible. Thus the far side of $D_0D_1$ is one whole $b$ edge. The reasoning excluding diagonal straddling works at every later stage once the corresponding shorter rows have been obtained.

If $p=a$, the up cell already has $\gamma$ at $J$ so the opposite tile cannot have $\gamma$ there. In the second endpoint option the available wedge is even smaller than a half-plane. Thus the opposite tile has $\alpha$ at $J$, giving the standard down cell.

If $p=c$, suppose instead that the opposite tile has $\alpha$ at $J$, hence $\gamma$ at $D_1$. This is the reflected choice. At $D_s$ reached by a reflected tile two angles $\gamma$ meet, one from each bank, and this is already impossible on the vertical boundary. Otherwise there is no straight angle there since $2\gamma>\pi$. As before the horizontal wall has a pure upper cover and supplies the next shorter standard row. At $D_s$ the two near rows now contribute $\gamma,\beta,\alpha$, with total $\pi$. The reflected tile adds $\gamma$, leaving exactly $\alpha+\beta$. The next far tile lies on a whole $b$ edge by the preceding straddling argument and purity of the full chain from $J$. It cannot have $\gamma$ at $D_s$, so it too is reflected. This would reach the vertical boundary, a contradiction. This completes the induction.

In this argument a new horizontal wall always consists of the top edges of the intervening down cells of the preceding row. At its internal junctions the lower bank has a straight filled sector. Thus the smaller-prefix uses of the rule have the required horizontal continuation, even though the last position of a newly formed row is not yet known to have it.

## 3. Strip proof

The two possible initial edges at the corner are forced by the single $\beta$ sector. Apply the local rule on the target side. This proves both first-change assertions.

Suppose a homogeneous run of $w$ changes to the other edge at a beta start, with $w<e$ for $p=c$ or $w<f$ for $p=a$. Put $n_0=f$ in the first case and $n_0=e$ in the second. The first row of $w$ parallelograms is forced. The vertical wall at $x=w$ starts with an edge of length $p$ on the right, from the switched tile, and length $q$ on the left. At every height $nq$ for $1\le n<n_0$ reached by the left bank there must be a straddling edge on the right. Otherwise $nq$ would have a whole decomposition containing $p$, impossible by Section 1. Thus the next horizontal wall, of length $wp$, ends without horizontal straddling, and its upper bank is pure. Beginning at the vertical boundary its up cells are forced successively by the local rule on shorter prefixes. The last down cell is forced by the second endpoint option. This continues through the full height $n_0 q=ec$. The same reasoning works from any positive level with a filled lower bank, provided the total coordinate bound in Section 1 is respected.

## 4. A bound at the first turn

Take $p=c$. Let the assumed initial run have length $j<f$ with $j\le2e$. The next edge has no $a$ by hypothesis and does not start with $\beta$ by maximality. Therefore the last down cell is absent. Repeat the proof in Section 2, first within its original bounds and then on larger widths up to $j$. The only possible failure is a nonpure horizontal upper cover of length $kc$, $e\le k<f$. More precisely, if that failure occurs at positive height $t$ in units of $a$, then $t+k\le j$. To see this, recursively pass to a strictly smaller prefix whenever invoking the down-cell rule there. Such a passage never increases the sum of level and width. Forming a shorter row on the diagonal also preserves that sum. All other steps use diagonal purity only up to $j<f$. The original row really is given, so the first failed cover is at positive height.

Use the first $a$ edge of that cover, after $z$ edges of length $c$. As $k<2e$, there are exactly $f$ edges of length $a$, so $z\le k-e<e$. We now distinguish two possibilities.

* For $z=0$, the upper tile starts with $\beta$ at the vertical boundary. The vertical boundary therefore takes a $c$ edge at height $ta$. The earlier rows in the recursive argument begin with $a$ edges on the vertical boundary, giving $\ell=t\le j-e$.
* For $0<z<e$, the ordinary local rule forces the initial $z$ upper tiles to be standard, and the first $a$ edge to start with $\beta$. Section 3 then forces $f$ more $a$ edges along the vertical boundary from height $ta$. This contradicts the total bound $f$ since $t>0$. The side bound holds because $t+z+f\le j-e+f<2f-e$.

**Consequence in the thin range.** Suppose $f/3<e<f/2$ and the base has no $a$ edge. Its $c$ count is exactly $4e$ and its $b$ count $2e$. Indeed $Bb+Cc=2eP$ gives $B\equiv2e\pmod{f^2}$ by coprimality. Increasing $B$ by $f^2$ would leave $C=4e-b<0$ since $b>3e^2>4e$.

[Bonfioli, Theorem 1.8](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/README.md#L142-L147) requires a run of $f$ identical oriented $c$ tiles along the base. The initial runs at the two ends are oppositely oriented. Each is at least $e+1$ long by the corner theorem. Since $4e<f+2(e+1)$, the long run belongs to one of these initial runs. At the opposite end we have
$$
e+1\le j\le4e-f<2e<f.
$$
Hence on the attached leg either there are more than $f$ edges of length $a$, or its initial $a$ run has length at most $3e-f$, followed by a $c$ edge. In the latter case a whole rectangular strip of size $e$ by $\ell$ is forced and the turned horizontal row in Section 4 starts at its top. This is a structural restriction. It does not prove nonexistence.

## 5. Repeated switches and an inequality for the entire base

Let $A,B,C$ denote the total numbers of $a,b,c$ on the base. Then
$$
\boxed{\quad C\ge f+e\qquad\text{or}\qquad fA+e(C-f)\ge ef+e.\quad} \tag{1}
$$
Also, $A=0$ forces $B=2e,\ C=4e$, even in the thick range. Indeed the congruence from Section 4 gives $B=2e+h f^2$ with $h\ge0$ and $C=4e-hb$. Since $b\ge 2e+1$, a positive $h$ would contradict the two oppositely oriented terminal $c$ runs of at least $e+1$ each.

**Proof of (1).** Read away from a base corner. Stop just before the first edge whose starting angle differs from $\beta$. Partition the prefix into homogeneous runs, alternating between $a$ and $c$. Write $A',C'$ for the numbers of these edges in the prefix. We claim that
$$
C'<e\quad\Longrightarrow\quad f A'+e C'\ge ef+e. \tag{2}
$$

The case $A'\ge f$ follows from $f^2\ge ef+e$. Suppose $A'<f$ and $C'<e$. On any run with horizontal length $wp$, put $q$ equal to the other of $a,c$. Thus $w<f$ if $p=a$ and $w<e$ if $p=c$. The first run must switch by the corner theorem. Its rectangular strip supplies a full wall of physical height $H=ec$ at the switch, parallel to the original leg. The next tile starts with angle $\beta$ there. Work to the right of this wall, using it as the vertical boundary for the next run.

The initial run and each later run cost $wq$ in a height calculation. Suppose for contradiction that $A'c+C'a<ec+a$. The total cost of all runs *after the first* is strictly less than $ec$, since the first costs at least $a$. At each successive run we have a supplied vertical wall of height $H\le ec$, with $H$ strictly greater than the cost of this and all remaining runs.

The local rule applies whenever its diagonal reaches the supplied wall strictly below its top. The wall consists of actual tile edges with the left bank filled by the preceding strip. It blocks transverse straddling just as an exterior side does, and cuts out exactly the beta wedge at the start of each new upper row. In particular, $wq<H$ forces the last down cell and hence another beta start. If the run switches, its strip can be continued for
$$
n=\left\lceil\frac{H-wq}{q}\right\rceil
$$
rows. Indeed $nq\le ec$, and the highest diagonal endpoint needed in the construction has height $(n-1+w)q<H$. Every intermediate vertical height $iq$ with $1\le i<n$ is below $ec$, so the straddling argument of Section 3 still applies. This supplies the next wall with height $nq\ge H-wq$, which maintains the strict bound on the remaining cost. The last run would force another beta start, a contradiction. Dividing $A'c+C'a\ge ec+a$ by $f$ gives (2).

For the shifted applications the opposite target side causes no truncation. The total horizontal displacement in the prefix is $A'a+C'c<2ec$, and all shifted heights are at most $ec$. To check actual containment use the oblique triangular inequality
$$
\frac{2ec}{2eP}+\frac{ec}{2fc}
=\frac{1}{3-(e/f)^2}+\frac{e}{2f}<1.
$$
All diagonal arguments stay within the corresponding rectangles. The first strip is already handled by Section 3.

Finally choose a homogeneous $c$ run of length $f$ on the base by Bonfioli's Theorem 1.8. Read from the end where this chosen run is oriented $\alpha$ to $\beta$. A first non-beta start must occur by that run, so $C'\le C-f$ and $A'\le A$. Formula (2) proves (1).

**Example of uniform exclusions.** For every $f=e+1$ with $e\ge2$, the base length equation and the condition $C\ge f$ alone admit
$$
(A,B,C)=(0,2e+f^2,2e-1),\qquad (1,2e+ef,2e).
$$
Both are impossible by (1). In the latter case $C=f+e-1$ and $fA+e(C-f)=e^2+1<ef+e$. Other inventories remain possible.
