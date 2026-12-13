# A theta exterior leaf needs at least three units

Let $0<e<f$ be coprime, $a=ef$, $b=f^2-e^2$, $c=f^2$, $L=f+e$, $d=f-e$. Write $w=\exp(-i\delta)$, $2\cos\delta=e/f$, with $\delta=\alpha+\beta$. The target $\Theta_t$ has legs $tfb$, base $teb$, base angles $\delta$ and apex angle $\alpha$. The tile angles opposite $a,b,c$ are $\alpha,\beta,\gamma$.

Use the component tree with separate factors for each exterior owner. Use the tile signs and lower exponents in [FIBERS](../beta2/FIBERS.md), the full labels of [ORIENTATION](../beta2/ORIENTATION.md) and the exterior convention in [DOUBLE_THREE](DOUBLE_THREE.md). In detail the counterclockwise edge lists have the forms
$$
 A:\ \sigma(cw^j,aw^{j+3},bw^{j+2}),\qquad
 B:\ \sigma(aw^j,cw^{j+3},bw^{j+1}).
$$
All the $a,c$ owners of each whole exterior side are joined. The sides have different classes modulo three. Each has an owner, since a word on $a,b$ alone would have one $\gamma$ corner per edge and too few junctions. Indeed each target corner excludes $\gamma$, and no two fit into a straight angle. Assign to each component a cyclic factor of order $b$. At exponent $i+3m$ in class $i$ the increments for $c,a$ directed along $\sigma w^{i+3m}$ are $\sigma f\mu^m,\sigma e\mu^m$, for $\mu=-e/f\bmod b$. The $b$ edges have increment zero. They close around a tile since $\mu^2=1$. Both banks give the same increment on a whole block by reduction of lengths modulo $b$ and division by $f$. Each exterior side has increment zero, hence all three corners have label $1$ in the free product. Root at that label. Write $0$ for it in any exterior owner's local additive coordinate.

**Theorem.** Let $F$ be the owner of a side of length at most $bc$ and suppose its coset is terminal. If $F$ has only one lower exponent and zero current, then
$$
 |F|/b\ \ge\ 2\left\lceil\frac f d\right\rceil .
$$
No terminal exterior owner satisfying the length bound, irrespective of its exponent support or its currents, can have cost $|F|/b=2$. The side-length condition holds on the base for $te\le f^2$ and on both legs for $t\le f$.

## 1. Why a two-unit leaf has just one lower exponent

For completeness use the local coordinate modulo $b$ divided by $f$ and reduced modulo $L$. The lower sides at any exponent $j$ give $P_s,Q_s$ arrows out of phase $s$ with increments $+1,-1$. As in DOUBLE_THREE their endpoint measure vanishes separately at $j$, since the measures of lower sides at $j$ and $j-3$ agree by telescoping and only finitely many exponents occur. Thus $P_s-Q_{s+1}=J_j$ is constant. At any full label other than zero all true tile corners are in $F$. A $b$ edge of $F$ at such a label cannot be on the exterior, since the owner of that side has a different class and would share the label. On an internal block it cannot have an $a,c$ owner either. It is paired with an exact $b$ edge of the same hand and opposite sign. Hence $P_s=Q_s$ at every phase $s\ne0$.

If $J_j\ne0$, recurrence gives $n_j\ge L^2|J_j|$, where $n_j$ counts the tiles at $j$. For example if $J_j>0$, $Q_s=Q_0+(L-s)J_j$ for $1\le s<L$. If $J_j=0$, then $P_s=Q_s$ are all a common constant $D_j$ and $n_j=2LD_j$.

In the zero-current case $2b\mid n_j$. To see this, test the endpoint measure in the full coordinate against the square modulo $b$. At every nonzero full label the mixed terms cancel in opposite pairs, and the squared step equals $f^2\bmod b$. Thus $b\mid n_j$. This suffices for odd $b$. If $b$ is even, $e,f$ are odd and $d$ is even. Write $A,B$ for the signed hand counts at $j$. We have $A=B$ by zero current and $fA+eB=0\bmod b$ by the first moment, whence $d\mid B$. The number of steps of the second hand is even. Normalize this exponent by multiplying full coordinates by $\mu^{-m}$ so the step magnitudes are $f,e$. The square of a residue is well defined modulo $2b$. Since $e^2=f^2-b$, the second moment tested modulo $2b$ now gives $2b\mid n_j$.

If $|F|=2b$, a nonzero current would take more than $b$ tiles, so there could be only one such index and no other occupied index. Its current must have magnitude one since $L^2>b$. But at that index $n_j=L^2|J_j|+2L D$ for an integer $D\ge0$ by the recurrence. When $L$ is odd this contradicts $n_j=2b$. For even $L$, use component parity as follows. Sum the boundaries of tiles of $F$, replacing the $a,c$ edges on each owned block by negatives of all $b$ edges, including the fictitious opposite exterior bank. This gives closed walks of whole $b$ edges preserving signed area. Divide by $b$ and use coordinates in $(1,w)$. The absolute double area total is $a|F|/b$, since the tile double area in this basis is $ab$. If $L$ is even, $f$ and $a$ are odd, and the coordinates of steps $w^h$ lie in $\mathbb Z[1/f]$ and are nonzero modulo two. The identity
$$
 q(P+S)-q(P)-q(S)=\det(P,S)\pmod2,\qquad q(x,y)=x^2+xy+y^2
$$
gives the double area modulo two as the number of steps. With the single lower exponent $j$, the four coefficients of the walk are
$$
 D_0=f(fA+eB)/b,\quad B,\quad A,\quad D_1=f(eA+fB)/b .
$$
These count signed steps by the block replacements. Their sum is odd since $A-B=\pm L$ and $D_0-D_1=\pm f$, contradicting the even area. This proves the assertion.

## 2. A row that can move its start

Now assume the single lower exponent with zero current. Using a reflection if necessary read the side left to right with interior above and with the common $c$ direction on this line having angle pair $\alpha,\beta$. Then the only possible $a,c$ letters on this side or on any parallel upper bank owned by $F$ are $C_1,A_2$, with angle pairs $(\alpha,\beta),(\gamma,\beta)$. This follows directly from the two hands. A $b$ edge on such a bank can only occur at full label zero because its tile has a different class. Every point of the bank that is a true edge endpoint has label in the owner's coset by whole-block integration, also at T-junctions.

The first non-$b$ on the side must be $C_1$. In fact an initial string of $b$ edges must all be $B_1$ with angle pair $(\alpha,\gamma)$, since no $\gamma$ fits at the corner and successive $\gamma$ angles cannot meet in one half-plane. At the first $C_1$ the transverse $b$ either lies on an exterior wall at an $\alpha$ corner or is opposed by a non-$b$ beginning with $\beta$, from the $\alpha+\beta$ corner or the $\gamma,\alpha$ junction. Thus it starts at label zero, and every supplied initial chain of fewer than $f$ transverse $b$ steps from that point has a wall or a straddle at its far end by purity of short $b$ words. The initial point of the entire bank is a true endpoint on both sides of that transverse ray when it is internal.

Write $p$ for the horizontal step of length $c$, and $q$ for the transverse step of length $b$ making angle $\alpha$ above it. A run of width $K$ at $P$ consists of the cells with vertices
$$
 P+ip,\quad P+(i+1)p,\quad P+ip+q,\qquad 0\le i<K .
$$
Start with the first maximal run, so $K\le b$. Each internal junction has nonzero full label since its increment from $P$ is $if$ up to a common unit, $0<i<b$. Thus every true corner there is in $F$. The $\beta,\alpha$ pair leaves $\gamma$, whose $a$ and $b$ directions are forced by the single exponent. It is the standard down cell completing the corresponding parallelogram.

At the right endpoint either the next letter is $A_2$ (no $b$ can occur at nonzero full label), or the endpoint is the right corner. In the former case $\beta,\gamma$ leave $\alpha$. In the latter $\beta$ can fit only at an $\alpha+\beta$ corner and again leaves $\alpha$. Thus the last slant $q-p$, of length $a$, is opposed by a non-$a$ from that endpoint. Every supplied sequence of fewer than $f$ consecutive such slants has a straddle on that line at its last endpoint by short-$a$ purity.

Proceed upward. At the beginning of row number $r$, starting the count at zero, the first $C_1$ starts at full label zero. The left transverse chain since its last fresh start has taken at most $r$ steps. Its endpoints have the wall or straddle protection just described. The right slant since its last fresh obstruction has also taken at most $r$ steps. So for $r<f-1$ both protections apply after one further step supplied by the current row. In particular $K=1$ is impossible, as the two protections would meet at the same point on distinct lines. For $K\ge2$, the tops of the standard down cells give a horizontal wall of length $wc$, $w=K-1$, clamped at both ends by those protections. The upper cover is a whole bank. Its initial angle is $\alpha$ since the preceding $\gamma,\beta$ and the left protection leave that angle.

This upper cover is not all $b$ since $0<w<b$ and $\gcd(b,c)=1$. Any initial $b$ letters must again be $B_1$ throughout. The first non-$b$ must be $C_1$. It starts at label zero, inherited along $q$ and any initial $b$ letters. If the initial $b$ string was empty the left protection continues. If it was nonempty, the $\gamma,\alpha$ junction gives a fresh $\beta$ neighbor across the transverse $b$, restarting protection there. The first maximal run has width at most $w<b$. Its internal down cells are forced as before. If the run ends before the end of the wall it must be followed by $A_2$ since its final label is nonzero, giving a fresh slant obstruction. Otherwise its last slant continues the previous slant, retaining the right protection. This proves the induction without assuming that every upper cover uses the same inventory or starts over the previous one.

Every one of the first $f$ rows therefore contributes a distinct first $C_1$ leaving full label zero. All these arcs of the common exponent have the same sign. Thus $D_j\ge f$. Since $n_j=2LD_j$ is divisible by $2b$ this proves the bound. In particular $D_j=d$ for a two-unit leaf is impossible. $\square$

**Budget consequence.** The [closed-walk area argument](DOUBLE_THREE.md#1-directions-and-components) works here with denominators in $\mathbb Z[1/f]$, giving $b\mid |G|$ for every component $G$. Every terminal component costs at least two, by the per-index argument in Section 1 since $L^2>b$. The same argument works off the exterior, as there is no exterior term there. Thus every nonempty subtree costs at least two. For zero currents, the parity argument of Section 1 applies to the whole component using the four coefficients summed over all its indices. Their differences $D_0-D_1$ and $A-B$ vanish index by index. For odd $b$ zero current gives even cost directly. Every exterior owner starts a branch costing at least three units under the side-length condition. A zero-current branch without positive winding costs at least four, including any children. These are component restrictions, and alone do not raise the unrestricted threshold of the theta triangle.
