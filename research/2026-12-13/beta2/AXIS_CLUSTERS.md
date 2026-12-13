# Two units of area per orientation in a fixed class

Use [the refined labels](ORIENTATION.md) and [the branch boundary](BRANCH.md). Write $L=f+e$, $d=f-e$, $b=dL$. For any union of disjoint nonroot subtrees of total population $N_*$ and **any** class $i$ modulo three, the number of distinct lower exponents in that class among their tiles is at most
$$
 \boxed{\left\lfloor\frac{N_*}{2b}\right\rfloor.}
$$

## 1. A separate balance for a group of orientations

Fix a nonroot component $F$ of class $i$. On the whole progression $i+3\mathbb Z$, allow a cut between $j$ and $j+3$ whenever the open interval $(j,j+3)$ contains no lower exponent of a strict descendant. Choose any such cuts. We prove that each resulting interval $U$ of this progression containing tiles of $F$ costs at least $2b$ tiles of $F$.

Translate the full attachment label of $F$ to $(0,0)$ in $C_q\times C_b$ with $q=g_F L$ and $C_0=\mathbb Z$. Write $u=-e/f$ modulo $b$. At lower exponent $j=i+3m$ the arcs from the $b$ endpoints to the $\beta$ tips have increments
$$
 (\sigma,\sigma f u^m)\text{ in hand }A,\qquad
 (-\sigma,\sigma e u^m)\text{ in hand }B,
$$
where $\sigma$ is the common tile sign. Each is therefore a signed copy of $I=(1,f)$ or $II=(-1,e)$, interchanged with sign reversal at odd $m$. Use only tiles of $F$ of lower exponent in $U$. At each departure label $z=(t,y)$ write $X_z,Y_z$ for their signed counts of types $I,II$.

We claim
$$
 fX_z+eY_z\equiv0\pmod b\quad\text{at every full label }z. \tag{1}
$$
The lower arcs have zero endpoint measure separately at each lower exponent in every nonroot component by [the telescoping argument](FIBERS.md#4-currents-of-the-lower-sides). In particular the first moment in the second coordinate gives $fA_h+eB_h\equiv0\pmod b$ for the total signed hand counts $A_h,B_h$ at any lower exponent $h$ of any such component. We also have $eA_h+fB_h\equiv0$ by multiplication by $e/f$.

For a label $z\ne(0,0)$ take the union of all branches beyond $F$ at $z$. Let $Z_v$ be its total signed physical length at exponent $v$ in units of $b$. These numbers are integers. Indeed, a group of lower exponent $h$ with signed hand sums $A_h,B_h$ contributes at $h,h+1,h+2,h+3$ respectively
$$
 D_h=\frac{f(fA_h+eB_h)}{b},\qquad B_h,\qquad A_h,\qquad
 E_h=\frac{f(eA_h+fB_h)}{b}.
$$
Alternatively, by the branch boundary argument applied to the full label, at $v\not\equiv i\pmod3$ the number $Z_v$ is the negative of the signed $b$ count of $F$ at $z$ and exponent $v$. Block replacements preserve each signed physical length. Thus the negative of $fX_z+eY_z$ is
$$
 \sum_{j=i+3m\in U}u^m(f Z_{j+2}+e Z_{j+1})\pmod b. \tag{2}
$$

Each descendant group contributes zero separately. In fact $D_h-(e/f)E_h=A_h$ exactly. For $h=j$ in the progression the only possible term in (2) uses $fA_h+eB_h$, already zero modulo $b$. If $h=j+1$ or $j+2$, the two indices $j,j+3$ lie in the same part by the cut condition. If they lie in $U$, the respective contributions after removal of $u^m$ are
$$
 f B_h +e(D_h+u E_h),\qquad
 f(D_h+u E_h)+ e u A_h .
$$
The first is congruent to $fB_h+eA_h$, the second to $(f+eu)A_h$, both zero. This proves (1) away from the attachment. Summing over $z$ gives zero by the first moment for $F$ itself, so (1) holds also at the attachment.

## 2. The cost of a nonempty part

Let $n$ count the tiles in this part. Testing endpoint measure against $y^2$ modulo $b$ and using (1) gives
$$
 0=2\sum_z y(fX_z+eY_z)+f^2 n\pmod b.
$$
Thus $b\mid n$. Suppose $n=b$.

Modulo $L$, equation (1) gives $X_z-Y_z\equiv0$ by coprimality. In the first coordinate let $P_t,Q_t$ count all positive and negative arcs of the part leaving $t$. Then $P_t-Q_t\equiv0\pmod L$ and $P_t-Q_{t+1}=J$ is constant by the endpoint measure. On an infinite factor $J=0$. On a finite one the cyclic estimate of [BRANCH, Section 2](BRANCH.md#2-reduction-and-cyclic-cost) gives $n\ge qL\ge L^2>b$ if $J\ne0$. Hence $J=0$ and $X=\sum X_z=\sum Y_z=Y$ over the integers. Summing (1) shows $d\mid Y$.

There are equally many positive and negative first-coordinate steps, so $n=b$ must be even. Thus $f,e$ are both odd and $d$ is even. The unsigned number $n_{II}$ of type II steps is even because it is congruent to $Y$ modulo two. Now $y^2$ is well defined modulo $2b$ on $C_b$, since $b$ is even. Testing again gives
$$
 0\equiv 2\sum_z y(fX_z+eY_z)+ f^2 n-b n_{II}\equiv f^2 b\pmod{2b},
$$
impossible since $f$ is odd. This proves the cost $n\ge2b$.

## 3. Interval induction

For a closed interval $I$ with integer endpoints let
$$
 \nu(I)=\max_{i=0,1,2}
  \#\{j\equiv i\pmod3:(j,j+3)\cap I\ne\varnothing\}
  =\left\lceil\frac{\operatorname{length}(I)+2}{3}\right\rceil.
$$
Indeed the possible integers $j$ run from $\min I-2$ through $\max I-1$. In particular a singleton has weight one. The number of integers inside $I$ in any one class is at most $\nu(I)$.

Induct up the tree. We construct a cover of all occupied lower exponents in a nonroot subtree by intervals of total weight at most its tile count divided by $2b$. Start with the interval collections supplied by the child subtrees of $F$. Cut the progression of $F$ at every open gap $(j,j+3)$ not meeting any child interval. These cuts are allowed by Section 1. The occupied exponents of $F$ form a progression without omissions because each join along an $a,c$ block changes the lower exponent by zero or three. Thus in a nonempty part its $s$ occupied exponents are consecutive.

Within each such part, select one child interval meeting each of the $s-1$ open gaps between the occupied exponents. No selected interval can occur in two parts, since it would cross the separating gap. Replace the selected intervals for this part by the hull $I$ of those intervals and the $s$ occupied exponents. Keep all unselected intervals. For $s=1$ this just adds a singleton.

To check the cost let $l,r$ be the distances by which the hull extends past the leftmost and rightmost occupied exponents of this part. Then
$$
 \nu(I)=s+\left\lfloor\frac{l+r+1}3\right\rfloor.
$$
In addition to the $s-1$ internal gaps, the selected intervals meet at least $\lceil l/3\rceil$ gaps of this same class on the left and $\lceil r/3\rceil$ on the right. For example, the interval reaching the left extreme also meets an internal open gap, so it crosses every open gap between that extreme and the first occupied exponent. These three sets of gaps are disjoint. Their counts give
$$
 \nu(I)\le1+\sum_{I'\ \mathrm{selected\ for\ this\ part}}\nu(I').
$$
Section 2 pays the extra unit for each nonempty part, completing the induction. Taking the union of the covers for disjoint subtrees proves the stated bound.

## 4. Application at scale two

By [SHIFT_ALL](SHIFT_ALL.md) and [APEX](APEX.md), for $2e>f$ the $f^2$-tile triangular grid along the leg adjacent to the middle $cR$ is in the root. The up cells on that leg own exterior $c$ sides. Each down cell joins the preceding up cell across its $a$ side and the next one across its $c$ side, carrying membership through every strip. For $2e>f$ and $2e^2<f^2$ the total number of lower exponents in each class among all nonroot components is therefore at most
$$
 \left\lfloor\frac{4(3f^2-e^2)-f^2}{2b}\right\rfloor
 =\left\lfloor 2+\frac{7}{2(1-(e/f)^2)}\right\rfloor\le8.
$$
When the [axis theorem](AXIS.md) applies, take the prefix components on the axis reaching $f$ and use the reflection convention of [AXIS_COMPONENTS](AXIS_COMPONENTS.md). Reflecting a pair sends its lower exponent $j$ to $-j-3$. Their progressions contain $-1$ and belong to one class, so their union is a progression of at most eight terms. All their $a,c$ exponents are therefore $-1+3h$ with $-7\le h\le8$.
