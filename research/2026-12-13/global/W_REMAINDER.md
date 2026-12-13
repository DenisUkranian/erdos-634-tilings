# The W remainder at scale three cannot be tiled in any directions

**Research manuscript · 13 December 2026**

Let $0<e<f$ be coprime with $1/2<e/f<2/3$. Put
$$
 a=ef,\quad b=f^2-e^2,\quad c=f^2,\quad L=f+e,\quad d=f-e,\quad R=L/d>3.
$$

**Theorem.** In the [oblique coordinates of the W filling criterion](W_NOTCH.md) there is no dissection of the closure of
$$
 H_{3f-e}\setminus V_{3e-f}
$$
into triangles of sides $a,b,c$. The directions are unrestricted. Reflections and T-junctions are allowed.

This is the entire remainder after the first two pieces in the W construction with $M=3,t=1$. In that construction $0<ft<3e$ forces $t=1$. Even the outlines of those two pieces, if retained with any fillings, prevent completion. Section 4 also rules out retaining the initial outlines for every other real cut parameter. We do not assume that an arbitrary tiling of the original triangle respects these outlines. This theorem alone excludes no count.

## 1. Exterior and component identities

Use $w=\exp(-i\delta)$, $2\cos\delta=e/f$, and the [six-family direction calculation](DIRECTIONS.md). The coordinate vectors can be taken as $f$ and $-fw^3$. Put $v=3f-e,\ s=3e-f$. The cyclic vertices are
$$
 B=(es,0),\quad O=(fv,0),\quad P_2=(0,ev),\quad Q=(0,fs).
$$
The four directed sides from $B$ are $b$ times $3f,\ v w^2,\ f w^3,\ -s w$ respectively. As a formal Laurent polynomial their sum in units of $b$ is
$$
 Z(x)=3f-sx+vx^2+fx^3=p(x)(3+x),\qquad p(x)=f-ex+fx^2 .
$$
The tile count by area is $v^2-s^2=8b$. The side $BO$ must have a $c$ edge. The corner angles at $B,O$ are $\alpha+\beta,\alpha$, so neither accommodates $\gamma=2\alpha+\beta$. Each $a$ or $b$ edge would have one endpoint of angle $\gamma$, and at most one such angle fits at each internal junction.

Here are the details of applying the [component tree and winding argument](DOUBLE_THREE.md) in this geometry. Use the clockwise traversal above for every tile. At lower index $j$ the two possible hands have signed edge vectors, listed without regard to order,
$$
 \sigma(cw^j,aw^{j+3},bw^{j+2}),\qquad
 \sigma(aw^j,cw^{j+3},bw^{j+1}),\quad \sigma=\pm1.
$$
The first two sides meet at the $\beta$ corner. Directions propagate across contacts, and $w$ is not a root of unity. Write $A_j,B_j$ for the sums of $\sigma$ at each hand in a component.

Cut straight seams at common breakpoints. Join all $a,c$ owners on each resulting block, and use a whole block for each exterior side with fictitious opposite bank of $b$ edges. Each component has a single class $i=j\bmod3$. Give it a separate factor $C_L\times C_b$ of a free product. For sides in direction $\sigma w^{i+3m}$ use the increments
$$
 c:\ \sigma(-1,fu^m),\qquad a:\ \sigma(1,eu^m),\qquad
 b:\ 0,\qquad u=-e/f\bmod b .
$$
Both hands close. Equality of bank lengths implies equal increments by reduction modulo $L$ and division by $f$ modulo $b$. This includes the exterior since every side length is a multiple of $b$. Thus [label integration](../beta2/ORIENTATION.md) gives a tree with component cosets joined to their member labels, rooted at the common label of the four corners. Every exterior $a,c$ owner is a root component. For each component measure labels from its attachment toward the root.

For each $j$ draw an arc from the label of the $b$ edge along the lower side to the $\beta$ tip. Its first-coordinate step is $\sigma$ in hand A and $-\sigma$ in hand B. The lower arc is opposite to the clockwise traversal of the lower edge, so its second step is $-\sigma f u^m$ or $-\sigma e u^m$, respectively. Along the boundary the upper edge gives the same label step as the arc, and the lower edge gives its negative. The lower arcs have zero endpoint measure separately at each $j$, since telescoping on whole banks equates their endpoint measures at $j$ and $j-3$, and support is finite. For their counts $P_{j,t},Q_{j,t}$ of positive and negative departures from phase $t\bmod L$, this gives
$$
 P_{j,t}-Q_{j,t+1}=J_j,\qquad A_j-B_j=LJ_j,\qquad
 \delta_{j,t}=P_{j,t}-Q_{j,t}.
$$
The first moment of the second coordinate gives $fA_j+eB_j\equiv0\bmod b$. Set $s_j=(fA_j+eB_j)/b$. Thus $A_j=ds_j+eJ_j,\ B_j=ds_j-fJ_j$.

Replace each component's $a,c$ edges on their blocks by the negatives of the oriented $b$ edges there, including fictitious exterior edges. The resulting closed chains of whole $b$ edges have signed direction polynomial
$$
 Z_F=\sum_jx^j(fs_j+B_jx+A_jx^2+f(s_j-J_j)x^3)
 =p(x)\sum_j x^j(s_j+(s_j-J_j)x)=p(x)D_F(x).
$$
Indeed the replacements have the same total directed length at each index. Therefore $\sum_F D_F=3+x$, and at $x=-1$ this forces $\sum_{F,j}(-1)^jJ_j=2$.

Write $r=\sum_j|J_j|$ and $k=|F|/b$ for winding and cost of a component. Then $k$ is integral and $k\equiv r\bmod2$. The [area and parity proof](DOUBLE_THREE.md#5-parity-of-every-component) works here because each tile has absolute double area $ab$ in the basis $(1,w)$, and the replacement preserves the area integral. Dividing the walks by $b$ gives double area up to sign $a|F|/b$ in $\mathbb Z[1/f]$, so $b\mid |F|$. For odd $b$ reduce $|F|$ modulo two using $A_j-B_j=LJ_j$. For even $b$, $e,f$ are odd. In the reduced coordinates each step of the divided walks has quadratic form $X^2+XY+Y^2$ equal to one by the recurrence for $w$. Its polarization is the determinant. Thus the double area modulo two equals the number of steps modulo two, giving $k\equiv Z_F(1)\equiv D_F(1)\equiv r$.

## 2. Jumps and costs

For each phase $t\ne0$ sum the polynomials of all descendant branches at full labels over $t$ to obtain $Z_t=p D_t$. The [branch identity](../beta2/BRANCH.md) reads
$$
 \delta_{j,t}=[x^{j+1}]Z_t-[x^{j+2}]Z_t\qquad(j\equiv i\bmod3). \tag{1}
$$
Indeed outside the attachment, internal edges cancel in the branch. In the two other classes the only uncancelled contributions oppose the signed $b$ edges of $F$ there. Exterior $b$ edges at these labels can only be in class $i$, since any exterior block visiting the label has its owner in $F$. Summing (1) over $j$ gives a multiple of $L$ by the coefficients of $p$ (the three possible differences are $0,\pm L$). This also holds at zero by the total current identity.

Write $m$ for the number of nonzero phases having some nonzero $\delta_{j,t}$. Each requires a separate descendant branch. We use two bounds.
$$
 k\ge Rr/(m+1),\qquad k\ge R\ \text{ if }\ J=\sum_jJ_j\ne0. \tag{2}
$$
Between zero and the marked phases, an interval of $\ell$ steps costs at least $\ell^2|J_j|$ arcs at each index. In fact for positive current, counting backwards, the forward and reverse edge counts are at least $hJ_j,(h-1)J_j$ for $1\le h\le\ell$. Reverse for negative current. Sum the squares of the interval lengths. For the second bound put $Q_t=\sum_jQ_{j,t}$. Then $Q_{t+1}\equiv Q_t-J\bmod L$. After reversing if necessary take $J>0$. The least residues have sum at least $L(L-\gcd(J,L))/2$, hence $2\sum_t Q_t+LJ\ge L^2$.

Every component therefore costs at least two, and odd winding costs at least five. A terminal component of cost two has just one lower index $h$, with $D_F$ zero or $\pm x^h(1+x)$. To see this, at a terminal component the signed hands at each index vanish off the attachment by the full-label version of (1) for individual coefficients. At any index with zero current the signed totals are equal and divisible by $d$. The [second moment](../beta2/ORIENTATION.md#the-second-moment-modulo-b) at that index forces at least $2b$ tiles if occupied. Indeed testing the endpoint measure on the square of the second coordinate kills the linear term and gives $f^2 n_j=0\bmod b$ for the population $n_j$. For odd $b$ use evenness of $n_j$. For even $b$ work modulo $2b$. The linear term still vanishes, the two squared magnitudes differ by $b$ up to the common unit square, and the second hand occurs an even number of times since $d$ is even. This gives $2b\mid n_j$ in either case. At cost two (2) rules out current and the sole index has constant counts $P=Q=d$, so the signed totals have absolute value at most $d$.

A phase supplied only by one cost-two component therefore has jump vector zero or a pair of same-sign jumps at adjacent indices $j,j+3$ with magnitudes $e,f$ in some order. Indeed a monomial pair at $h\equiv i$ gives zero in (1). For $h=j+1,j+2$, the positive choice gives $(e,f)$ and $(-f,-e)$ respectively, from the four coefficients $(f,d,d,f)$.

## 3. The eight units

There is just one component with nonzero winding, and it has $r=2$. Indeed odd windings would come in pairs, too costly by (2). For $r\ge4$, $k+2m>12/(m+1)+2m\ge8$ for integral $m\ge0$. For $r=2$, the same argument with 6 in place of 12 and parity gives subtree cost at least six. Two such components cannot be disjoint. If nested, the upper one could cost at most two with at most one active phase, contradicting (2). The identity at $-1$ now forces alignment $(-1)^jJ_j\ge0$ in the unique component $F$ of winding two.

We record a cost estimate for $F$. Suppose its only nonzero jumps away from zero consist of one pair of the kind above, or, when all the winding is at a single index, two opposite pairs on the same indices. Then $k>4$.

* If two indices carry unit currents, at least one costs $L^2$ in the single-pair case. Indeed at most one can have a jump in the direction of its current by alignment. The other costs at least $L^2/2$.
* Suppose a single index carries current two in absolute value. Reverse phases and steps if necessary so it is positive. If unaffected it costs at least $2L^2$. Otherwise let $x$ be the jump magnitude there, $y=L-x$ at its neighbor. Reverse both indices together. The current-two index has population
$$
 n=2L^2+2LQ_0-2\sum_{t=1}^{L-1}t\delta_t,\qquad
 Q_i=Q_0+2(L-i)-\sum_{t=i}^{L-1}\delta_t \quad(1\le i<L)
$$
by the recurrence. A lone negative jump, or a negative jump later than the positive one, already gives $n\ge2L^2$. Otherwise let the positive jump occur at $s$ and the negative at $t<s$, taking $t=0$ for a single pair. Write $z=s-t$. Then $Q_0\ge[x-2(L-z)]_+$ by the equation at $s$. At the neighboring zero-current index the same jumps with magnitude $y$ require at least $2y(L-z)$ tiles, since $Q$ increases by $y$ at $s$ and drops at $t$. Their combined cost in tiles is at least
$$
 2L^2-2xz+2L[x-2(L-z)]_++2y(L-z)\ \ge\ L(2L-x)>4b .
$$
The minimum occurs at $z=L-x/2$, and $2L-x\ge f+2e>4d$.

Thus $F$ cannot have subtree cost at most six. That would require $m=1,k=4$ with a single cost-two child, by (2), and the single-pair estimate contradicts it. All costs are even, so this subtree is the entire tiling. In particular $F$ owns the side $BO$ and is of class zero. The identity (1) can now also be summed over **all** nonattachment full labels, including those projecting to phase zero. The result at index $j$ is
$$
 [x^{j+1}](Z-Z_F)-[x^{j+2}](Z-Z_F)
 =L(J_j-2\mathbf1_{j=0}). \tag{3}
$$

We must take some care with active full labels projecting to the same phase. Let $p_*$ be the number of full labels other than the attachment with a nonzero jump vector before projection. Then $p_*\ge m$ and $k+2p_*\le8$.

* If $p_*=3$, then $k=2$ and each active label is supplied by one cost-two leaf. Each contributes exactly one coefficient $\pm1$ in the missing class $2\bmod3$ of the quotient $D$. Three such contributions cannot cancel, contradicting $\sum D_F=3+x$.
* If $p_*=2$, then $k=4$ since $k>6/3$. Both labels have a single cost-two leaf. Cancellation in the missing class requires opposite signs and either identical shifts $h$ or the shifts $j+1,j+2$ for some $j\equiv0\bmod3$. Identical shifts leave $D_F=3+x$ and current two at zero. The opposite-pair estimate applies, with a single pair or no jumps if projections collapse. For adjacent shifts their sum is $\epsilon(x^{j+1}-x^{j+3})$ with $\epsilon=\pm1$. Subtracting it from $3+x$ changes both currents at $j,j+3$ by $\epsilon$. Alignment and total winding two force one index to be zero and $\epsilon=-1$. The current at zero is one and both jumps there are negative, so that index costs at least $L^2$ by the recurrence with current one. The other costs at least $L^2/3$. Together this exceeds $4b$.
* If $p_*=1$, all contributions in (3) occur at one full label. If its phase is zero, $F$ alone costs at least $2R>6$. Otherwise each index $j\ne0$ has all its net jump $LJ_j$ at this one phase, so costs at least $L^2|J_j|$ by starting the interval there. At zero the current is nonnegative and the nonattachment jump is nonpositive by (3), giving the same bound there by the recurrence. Again $k>6$ leaves no room for the active branch.
* If $p_*=0$, (2) gives $k>6$, hence $k=8$. Only $F$ exists. Its quotient forces current two at zero and zero elsewhere, and index zero alone costs at least $2L^2>6b$. Any other occupied index would cost at least $2b$ by the terminal second moment. Thus every tile uses lower index zero.

All possibilities except the last are excluded. In the last case all $a,c$ sides use the two specified axes. But [the exact criterion](W_NOTCH.md) at $t=1$ would require $f-e\ge e$, contrary to $2e>f$. This completes the proof. $\square$

## 4. The coincident endpoints and arbitrary cut parameters

For $t=0$ in [the first cut](W_NOTCH.md#2-applying-the-criterion-to-w-at-every-scale) the remainder is $H_{3f}$ with $V_{3e}$ removed. It is a triangle since $P_2=Q$. Its three sides have lengths $3fb,3fb,3eb$, the first two equal, and its angles are $\alpha,\alpha+\beta,\alpha+\beta$. None can contain $\gamma$. The argument for $BO$ forces a $c$ edge on **each** side. The three exterior exponents $0,1,2$ therefore force at least three distinct root components. The same calculation gives $Z=3p$ and cost nine, so the alternating current sum is three. An odd winding component costs at least five by (2). Since all components cost at least two there must be exactly three components, with costs $5,2,2$, all roots. With no descendants (2) gives zero winding on both small ones and at most one on the larger, impossible.

Finally allow a **real** parameter $0\le ft\le3e$ and require just that the initial regions $OAP$ minus $PP_2P_3$, and $P_3P_2Q$, be unions of tiles. Omit empty pieces. Their areas in tiles are $9f^2-e^2t^2$ and $f^2t^2$. Also $ft$ is rational for $t>0$ since $P_3P_2Q$ has scale $ft$ and an entire side is a sum of integral tile lengths. Both $et$ and $ft$ are therefore rational numbers with integral squares. They are integers and coprimality gives $t\in\mathbb Z$. The only possibilities are zero and one, both excluded above.

**Conclusion.** Every possible $W_3$ tiling in the indicated range must break at least one of these initial outlines, for every choice of the cut parameter. No directional assumption is needed on any piece.

The [arithmetic check](w_notch_check.py) enumerates the winding and cost options and verifies 28,312 small cyclic phase comparisons directly from the recurrence. The geometric argument and the universal bounds are manuscript proofs.
