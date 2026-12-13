# Which counts admit infinitely many tile shapes?

Fix $N$ and let the outer triangle vary. Count inner triangles up to similarity, including reflected similarity. Let $\mathcal S_N$ be the resulting set of tile shapes. All sides may be real. T-junctions are allowed.

**Theorem.**

* If $N=k^2$, every shape occurs.
* If $N=2k^2$, every right triangle occurs and there are at most $O(N^3)$ additional shapes.
* For all other $N$, there are at most $O(N^3)$ shapes in total.

Thus **infinitely many shapes occur exactly for squares and twice squares**. This answers a variation of [Erdős 634](https://www.erdosproblems.com/634). The original question asks when even one shape occurs. The finite sets above can be empty. We give a direct proof independent of prior classifications of rationality or angular types. We make no priority claim. The [finite arithmetic check](angle_catalog.py) reproduces the small tables.

## 1. A balanced list of angle equations

Use the [whole-side map](SHAPES.md). For each vertex off the three exterior corners take its ordinary angle multiplicities minus $(2-h)(1,1,1)$, where $h$ is the flat mark count. Let $C$ be the sum of the three exterior corner multiplicity vectors. Append $C-(1,1,1)$. By the Euler count in Section 2 of the map proof these rows **sum to zero as vectors**. Each entry is at least $-2$. They all annihilate $(\alpha,\beta,\gamma)$. The appended row changes no rank. Denote the rank by $r$.

If $r=1$, write a primitive generator $p$. Both positive and negative integer multiples occur. Hence every entry of $p$ lies between $-2$ and $2$. Since the angles are positive, the row has both signs. Up to permutations and overall sign precisely the following seven possibilities remain.

| Primitive row | Relation |
|---|---|
| $(-2,-2,1)$ | $\gamma=2\pi/3$ |
| $(-2,-1,1)$ | $3\alpha+2\beta=\pi$ |
| $(-2,-1,2)$ | $2\gamma=2\alpha+\beta$ |
| $(-2,0,1)$ | $\gamma=2\alpha$ |
| $(-1,-1,1)$ | $\gamma=\pi/2$ |
| $(-1,0,1)$ | $\gamma=\alpha$ |
| $(-1,-1,2)$ | $\gamma=\pi/3$ |

**Rank two also gives a bounded list independent of $N$.** For any positive test vector $w$ not proportional to the angles, some row $q$ has $q\cdot w<0$, by balance and rank. In particular $(q_i+2)w_i<2\sum_j w_j$ for every $i$. Start with $w=(1,1,1)$. Unless the angles are equal, a negative row exists with entries from $-2$ to $3$. Sort it and call it $p$. For each possible $p$ take the following second positive test vector orthogonal to $p$.

| $p$ | $w$ |
|---|---|
| $(-2,-2,1)$ | $(1,1,4)$ |
| $(-2,-2,2)$ | $(1,1,2)$ |
| $(-2,-2,3)$ | $(1,2,2)$ |
| $(-2,-1,1)$ | $(1,1,3)$ |
| $(-2,-1,2)$ | $(1,2,2)$ |
| $(-2,0,1)$ | $(1,1,2)$ |
| $(-1,-1,1)$ | $(1,1,2)$ |

Either the angles are proportional to $w$ or a row negative at $w$ gives their ray by $p\times q$. This gives 61 primitive positive triples up to order including both kinds of test vectors. A further necessary test leaves 48. For candidate $x$ form all nonzero integer rows $q_i\ge-2$ with $q\cdot x=0$. Their cone must be the plane $x^\perp$ since a spanning sublist sums to zero. Test that for each such row there are others on both strict sides in that plane. Projection to the first two coordinates is injective there. The largest surviving sum of primitive coordinates is 33, and the smallest possible angle on that list is $\pi/21$. These are upper lists, with no claim that every entry is realized.

## 2. Similar targets and moving shapes

For a fixed map write $s=(a,b,c)^{\mathsf T}$ and let the integer matrix $D$ count the side labels on each exterior bank. Whenever the target is similar with a fixed correspondence of sides, reorder the rows to get $Ds=\sqrt N\,s$. For nonsquare $N$ this eigenspace has dimension at most one. Indeed the irreducible factor $X^2-N$ cannot occur twice in a cubic. This applies at rank zero where $C=(1,1,1)$ forces one distinct angle per corner. In that case the length equations alone force a single shape when $N$ is nonsquare, since strict triangle inequalities give an open set within their kernel. A one-dimensional rational kernel gives rational side ratios, incompatible with the irrational eigenvalue. Thus rank zero is impossible at nonsquare $N$.

For rank one the angle equation describes an open interval of shapes. If every internal side equation holds identically along it, the map works on the entire interval. We determine when this can happen for nonsquare $N$.

Since $C=(1,1,1)+mp$ for an integer $m$, nonnegativity and the requirement of three nonempty corners give few possibilities. If $C$ has total three and is different from $(0,0,3)$ in this table, the corners are single angles with the same multiset as the tile, allowing exchange of two equal angles. In particular the equilateral target with three copies of the $60^\circ$ angle must be treated separately. In the other cases the exhaustive list, in the angle order of the first table, is

$$
(3,3,0),\quad (3,2,0),\quad (3,1,0),\quad
(2,2,0),\quad(0,0,3).
$$

They correspond respectively to $120^\circ$, $3\alpha+2\beta=\pi$, double angle, right angle and $60^\circ$. Each corner is a nonempty subsum of this multiset.

## 3. A parity test for sine zeros

Normalize the tile sides to the sines of its angles. For target angles $U,V,W$ the target sides are a common factor $\lambda$ times their sines. By the area formula

$$
N\sin\alpha\sin\beta\sin\gamma
=\lambda^2\sin U\sin V\sin W.
$$

All six angles are affine in the interval parameter. The factor $\lambda$ is a quotient of a row of $Ds$ by the corresponding target sine. After clearing its denominator the identity holds on the whole real line by analyticity. Thus the two products of three sines have identical zero sets there. Indeed any zero has odd multiplicity, since two simultaneous vanishing sines force the third and all vanishing factors have simple zeros. Squares contribute only even orders. No factor is identically zero.

* For $C=(3,2,0)$ use $\alpha=\pi-2t,\ \beta=3t-\pi$. In units of $\pi$ modulo one the tile zero set is $\{0,1/2,1/3,2/3\}$. Partitioning the three copies of $\alpha$ and two copies of $\beta$ into three nonempty corners gives absolute target slopes $(3,3,6),(3,2,1),(3,1,4),(6,2,4),(2,2,4),(2,1,1)$ up to order. A 4 or 6 introduces a new zero, and the last triple misses $1/3$. The surviving triple is the similar target.
* For $C=(3,1,0)$ take $\alpha=t,\ \beta=\pi-3t$. The only alternative to similarity is $(\alpha,\alpha,\alpha+\beta)$ which misses the tile zero at $t=\pi/3$.
* For $C=(3,3,0)$ put $\alpha=t,\ \beta=\pi/3-t$. The tile zeros modulo $\pi$ are $0,\pi/3$. A corner $p'\alpha+q'\beta$ with $|p'-q'|\ge2$ would have at least two equally spaced zeros around that period, impossible. Hence the three slopes must be $1,-1,0$, since a constant target misses both zeros. With $0\le p',q'\le3$ the positive slope corner can only be $\alpha$ or $\pi-\beta$, and the negative slope corner $\beta$ or $\pi-\alpha$. The sums rule out both supplementary choices. Again the target is similar.
* For $C=(0,0,3)$ the target is equilateral and has no zeros.
* For $C=(2,2,0)$ the only nonsimilar option up to exchange is $(\alpha,\alpha,2\beta)$. Let the common leg have length $M$. The area equation $N\sin\alpha\sin\beta=M^2\sin(2\beta)$ gives $N=2M^2$. As $\beta$ tends to zero the normalized tile sides tend to $(1,0,1)$. Since $M$ is a row of $Ds$, the constant $M$ is a positive integer.

Conversely the triangular grid realizes every shape at a square. Reflect a right triangle across a leg to make an isosceles triangle and subdivide both halves by the grid to realize every right shape at twice a square.

## 4. A nonidentity side equation gives at most two shapes

On each of the seven angular intervals, a homogeneous side equation either holds identically or cuts the interval at most twice.

* At fixed $\gamma\in\{\pi/3,\pi/2,2\pi/3\}$ use $x=a/b$ and $c/b=\sqrt{x^2+1-2x\cos\gamma}$. This graph is strictly convex.
* At $3\alpha+2\beta=\pi$, put $x=a/c$. The sine rule gives $b/c=1-x^2$.
* At $\gamma=2\alpha$, put $x=c/a=2\cos\alpha$. Then $b/a=x^2-1$.
* At $\alpha=\gamma$ the ratios lie on a straight line.
* At $2\gamma=2\alpha+\beta$ write $\alpha=3\gamma-\pi$, $\beta=2\pi-4\gamma$, $x=4\cos^2\gamma\in(0,1)$. Then $a/c=1-x$ and $b/c=2\sqrt x-x^{3/2}$. The last function is strictly concave.

In each chart the ratios determine the shape. An additional independent side equation cannot restore a removed point. This also gives the sharper bound of two isolated shapes per map, including square counts.

For nonsquare $N$, rank two contributes a bounded number of shapes. At rank one, outside the right interval just identified, every shape must occur among the intersections with **one** nonidentity side row. There are seven angular lines up to order, at most $(6N+1)^3$ side rows and at most two points per intersection. The union bound gives $O(N^3)$ even if the number of maps is enormous. This proves the theorem.

## 5. Further arithmetic consequences

For nonsquare counts the case $2\gamma=2\alpha+\beta$ has $C=(1,1,1)$ and hence similar target. Its side ratios lie in $\mathbb Q(\sqrt N)$ by the simple eigenvalue argument. All the remaining nonconstant charts in Section 4 use at most quadratic equations over $\mathbb Q$. Thus for nonsquare $N$, outside the right interval and the bounded rank-two list, the three sides of each shape lie up to scaling in a common field of degree at most two. The bounded list uses sines of rational multiples of $\pi$ with denominators at most 33.

This is a candidate restriction. In particular, satisfying a row equation does not itself produce the required sphere map. The [separator proof](SEPARATOR.md) gives a theoretical uniform search over those maps.
