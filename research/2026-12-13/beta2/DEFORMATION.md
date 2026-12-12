# Two identities for the actual internal seams of a beta triangle

We allow reflections and arbitrary T-junctions. Take coprime $0<e<f$, let $d=f-e$, $r=e/f$ and normalize the tile lengths to $a=r$, $b=1-r^2$, $c=1$. The target $T_M$ has legs $Mf$, base $Me(3-r^2)$ and tile count $N=M^2(3f^2-e^2)$. Write $\alpha,\beta,\gamma$ for the tile angles opposite $a,b,c$. The target has angles $\beta,\beta,3\alpha$.

**Scale-two conclusion.** For $f>2$, every tiling of $T_2$ has at least **three** imbalanced internal blocks, defined below. If $e^2(4f-e)>2f^3$, there are at least **four**. In fact the latter case requires at least two imbalanced blocks on each side of exponent zero. These bounds exclude whole classes of dissections for infinitely many parameters. Many-block tilings remain possible under these tests.

## 1. Whole words and the direction identity

Orient every face counterclockwise, with base pointing right and apex at the origin. Let $\eta=\exp(i\gamma)$. The identities
$$
\eta+\eta^{-1}=-r,\qquad
r-b\eta-\eta^3=0,\qquad
\eta^3=\exp(-i\beta)
$$
follow from the cosine rule and $3\alpha+2\beta=\pi$. Since $-r$ is rational and nonintegral, $\eta$ is not a root of unity. All edge directions have the form $\pm\eta^j$ with unique integer $j$. This propagates across the connected graph of positive-length contacts by the tile identities.

On each maximal connected internal straight segment take the two partitions into whole edges, and cut at all common endpoints of the partitions. Each resulting **block** has two whole words. Indeed, at an endpoint strictly inside an opposite edge the straight sector forces continuation on the first bank, so such a point never terminates the segment. The block definition is the same as in the [two-direction argument for F2](../../2026-11-20/semiprimes/continuation/moves/TWO_DIRECTIONS.md).

On a block of exponent $j$ take the counts $(A,B,C)$ of sides $a,b,c$ directed along $\eta^j$ minus the counts on the opposite bank. A nonzero triple makes the block **imbalanced**. On the exterior take the actual counts minus the following reference counts, measured along the counterclockwise orientation of the side.

| Side | Directed unit | Reference $(A,B,C)$ |
| --- | --- | --- |
| Base | $1$ | $(0,Me,2Me)$ |
| Legs | $-\eta^{\pm3}$ | $(0,0,Mf)$ |

The reference counts need only give the correct length. For each block and each exterior difference we have
$$
Ar+B(1-r^2)+C=0,\qquad
(A,B,C)=(fh-dk,fk,-eh-dk)
$$
for unique integers $h,k$. To see this, first reduce the integer length equation modulo $f$ to get $B=fk$. Then use $fb=d(a+c)$ and $fa=ec$.

Replace $\eta$ by a formal variable $x$ and $r$ by $s=-x-x^{-1}$. Every tile still closes since $s-(1-s^2)x-x^3=0$, and the reflected identity follows by inversion. Each difference of lengths becomes $f(s-r)(h-(1+s)k)$. The reference boundary sum becomes $-Mf(s-r)(3-s^2)$, using $x^3+x^{-3}=s(3-s^2)$. Summing the tile identities and dividing out $f(s-r)$ gives

$$
\boxed{\sum_j x^j\big(H_j-(1+s)K_j\big)
=M(3-s^2)-h_0+(1+s)k_0+
\sum_{\sigma=\pm1} x^{3\sigma}
  \big(h_\sigma-(1+s)k_\sigma\big).} \tag{1}
$$

Here $(H_j,K_j)$ sums $(h,k)$ over internal blocks at exponent $j$, and subscripts $0,+,-$ denote exterior differences for the base and the two legs. A direction is active when this aggregate pair is nonzero.

## 2. A moment identity using the actual positions

For each block let $p=\det(X,\eta^j)/(Mf\sin\beta)$ at any point $X$ of its supporting line. With the actual directions on the exterior the analogous values are one on the base and zero on the legs. Then
$$
\boxed{\sum_{\rm blocks}(h-(1+r)k)p + h_0-(1+r)k_0=3M.} \tag{2}
$$

We do not assume a simultaneous deformation of the tiling. Vary $s$ near $r$, replacing $\eta$ by $x=\exp(i\arccos(-s/2))$. Each individual tile deforms as a closed triangle, retaining its signed choices of directions. For any such triangle the derivative of its area is the sum of $\det(\text{edge midpoint},\text{edge vector derivative})$. This follows by differentiating the polygon area formula and canceling terms at each vertex.

The derivative due to rotating the direction of an edge is the original length times a vector depending only on its signed direction. Its contributions cancel on every internal block by equality of the length-weighted sums of the midpoints on opposite banks, including partitions with different breakpoints. The derivative due to changing length uses just the constant determinant of position with the unit tangent. The same subtraction works against the deforming target perimeter, using its actual geometric side lengths $Mf$, $Mfs(3-s^2)$.

Let $A(s)=s\sin\beta(s)/2$ be the area of one tile. The sum of the tile area derivatives minus the target area derivative at $s=r$ is $2M^2f^2rA(r)$ by differentiating the area ratio $M^2f^2(3-s^2)$. Dividing by $Mf^2\sin\beta$ gives $Mr^2$. The block and exterior differences give the left side of (2), with the additional base term $-M(3-r^2)$ from the reference length minus the true length. This proves (2).

## 3. A singular deformation

**Lemma.** Some internal block has $h+k\ne0$. In particular the absence of imbalanced internal blocks is impossible.

Suppose otherwise. In the formal edge identities of Section 1 take $x=\exp(it)$ and $s=-2\cos t$ near $t=0$. Work to first order, discarding $O(t^2)$. Every internal length difference vanishes to this order since $h-(1+s)k=h+k+O(t^2)$. Consequently the subdivided disk has closed edge vectors to first order, as follows.

On each block orient the two banks in the same direction and assign every cut the cumulative deformed length in its own whole word, starting at the shared origin of the block. Both total lengths agree to first order. Each consecutive difference gives one common vector on the subdivided edge, by multiplying by the deformed direction. These vectors need not be positive along the line. The assigned vectors sum to the correct deformed vector on every whole edge by telescoping. Every face therefore closes. On a disk the sum around every closed walk is zero, by cancellation around faces. So integrating the vectors assigns compatible positions to all vertices to first order. Signed polygon areas add, independently of any overlaps or reversals in this formal picture. Subdivision leaves each signed area unchanged since all subdivision points are collinear to first order.

The area of each counterclockwise tile deforms to
$$
\tfrac12 s(1-s^2)\sin t=3t+O(t^2).
$$
This holds also for reflected tiles, since their boundary order is reversed together with the reflection. The outer perimeter has directed legs $-L_+ x^3$ and $-L_- x^{-3}$ with $L_\pm$ the deformed whole words. The base is real. Taking the imaginary part of closure to first order gives $L_+(0)=L_-(0)=L$. Its signed area from those two consecutive legs is
$$
-\tfrac12 L_+L_-\sin(6t)=-3L^2t+O(t^2).
$$
This contradicts $N>0$ and proves the lemma.

## 4. At least three blocks at scale two

Set $M=2$ and $f>2$. We use the [corner-run theorem of Bonfioli](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/SideRunGCornerMainB.lean#L211-L245) only in the following form. Each apex leg has at least $e+1$ edges of length $c$, since the alternatives give at least $f$ or at least $e+1$. Thus $k_\sigma=0$ or $1$. Indeed $k_\sigma\ge0$ and if $k_\sigma\ge2$, then $fh_\sigma-dk_\sigma\ge0$ forces $h_\sigma\ge1$ and the $c$ count $2f-eh_\sigma-dk_\sigma$ is at most $e$. On the base $2e+fk_0\ge0$ implies $k_0\ge-1$.

On the right of (1) the coefficients of $x^{2\sigma},x^{4\sigma}$ are $-2+k_\sigma$ and $k_\sigma$. In particular, for each sign $\sigma$ there is an active direction at $\sigma j$ with $1\le j\le3$. If there is only one active direction of that sign, then $k_\sigma=0$. Otherwise reaching both exponents 2 and 4 in absolute value requires $j=3$, but its two outer coefficients on the left are equal.

When $k_\sigma=0$, only $j=1,2$ are possible for a single active direction of that sign. Indeed $j=3$ would need $K_{3\sigma}=0$ from exponent $4\sigma$, contradicting the coefficient at $2\sigma$. Matching exponents $\sigma,2\sigma,3\sigma$ gives

| $j$ | $H_{\sigma j}$ | $K_{\sigma j}$ | Other restriction |
| --- | --- | --- | --- |
| $1$ | $-2-k_0$ | $-2$ | $h_\sigma=0$ |
| $2$ | $h_\sigma-2$ | $h_\sigma$ | $k_0=-h_\sigma$ |

This table applies when the two nonzero aggregate directions of the whole tiling are one of each sign and there is no aggregate at exponent zero. More generally, in the single-sign calculation replace $k_0$ in the table by $k_0+K_0$.

A single imbalanced block in direction $j=\pm1$ with $|k|=2$ is impossible. Its length is at least $2fb$ by $|B|=2f$ and at most $2fb$ by the target height $2f\sin\beta=2fb\sin\gamma$. Equality requires a segment from the apex to the base. The two such directions are precisely the two internal rays dividing the apex into three angles $\alpha$, since $\gamma=2\alpha+\beta$ and $\pi-\gamma=\alpha+\beta$. A whole seam there would detach the angle-$\alpha$ corner triangle with legs $2f$ and $2fb$, leaving $W_2$ tiled. The [scale-two W classification](../../2026-11-19/continuation/RESULTS.md) excludes this whenever $f>2$.

Assume now that there are exactly two imbalanced blocks. The table applies without the $K_0$ correction. Thus both imbalanced blocks are at $j=\pm2$. Since $h_\sigma\ge0$ and $k_0\ge-1$, the two leg values $h_\sigma=-k_0$ are both zero or both one. If both are one, the two internal blocks have $(h,k)=(-1,1)$, impossible by Section 3. If both are zero, the blocks each have $(h,k)=(-2,0)$, so $h_0=2$ by the constant coefficient in (1). Equation (2) now requires $p_++p_-=-2$ for their two positions.

But for either of these directions $p>-1$. To see this, a block has length at least $2fr$ by $|A|=2f$ and vertical component at least $2fr\sin\alpha$. As a fraction of the altitude this component is at least $r^2/b$, using $\sin\alpha=r\sin\gamma$. Thus the endpoint nearer the apex is at depth fraction $u\le1-r^2/b$ below it. At depth fraction $u$ the least possible determinant ratio $p$ in either direction is $-u/b$. Indeed at the two base vertices the smaller value is $-\sin(\alpha+\beta)/\sin\beta=-1/b$, and at the apex it is zero. Hence
$$
p\ge-\frac{1-r^2/b}{b}=-1+\frac{r^4}{b^2}>-1.
$$
This contradiction proves the three-block bound for $f>2$.


## 5. Four blocks in the range $r^2(4-r)>2$

In this range $r>2/3$, so $h_\sigma\le1$ by the leg $c$ count $2f-eh_\sigma-dk_\sigma\ge e+1$. Suppose one sign has just one imbalanced block. The single-sign table in Section 4 applies, including the $K_0$ correction if needed. The case $j=1$ is impossible by the same W argument. For $j=2$, the block has either $(h,k)=(-2,0)$ or $(-1,1)$. In the first case its length is at least $2fr$, in the second it is at least $f(2-r)r$, by $|A|$. Either length exceeds $2fb/r$ because $r^2(4-r)>2$. The vertical component would exceed the target altitude. This proves the assertion for each sign separately.

Finally each imbalanced block contains at least $f+\min(e,2d)-2$ interior T-junctions. The number of interior breakpoints is the sum of both word lengths in letters minus two, since there are no common interior breakpoints. If $h\ne0$, then $|A-C|=|h|(f+e)$. If $h=0$, then $|A|+|B|+|C|=|k|(f+2d)$. Breakpoints of different blocks are distinct, since only one line can continue through a T-junction. The block bounds therefore also impose a global lower bound on the number of T-junctions.
