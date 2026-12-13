# One run above two thirds, two runs above the golden-ratio cutoff

Let $0<e<f$ be coprime. Put $r=e/f$, $d=f-e$, $L=f+e$, $a=ef$, $b=Ld$, $c=f^2$. Suppose the scale-two beta triangle $T_2(e,f)$ tiles. Use the notation of [the first-ray theorem](FIRST_RAY.md) and [the run count](RUN_COUNTS.md). Reflections and T-junctions are allowed.

**Theorem.** In the interval $(\sqrt5-1)/2<r<1/\sqrt2$, the central bank of the first ray up to and including its $f$-th edge of length $b$ has at most **two** runs of that length. For $r>2/3$ there is exactly **one**. In this latter range the entire prefix is
$$
\boxed{ C_1^m B_1^f,\qquad 1\le m\le\lfloor b/f\rfloor .}
$$
This removes the second form left in the previous result. The theorem gives a necessary condition on a tiling, not a construction.

## 1. Cost and phases

Use the [refined component tree](ORIENTATION.md). Each nonroot component $G$ has cost $k=|G|/b$, an integer at least two by [the area and cut laws](AXIS_CLUSTERS.md). A subtree costs the sum over its components. Keep all full labels for tree incidences, but count arcs by the phase $t$ of the first coordinate reduced modulo $L$, with attachment at zero. This projection is valid even for an infinite first factor. All exterior vertices that are tile corners on the exterior have root labels, so project to zero in any nonroot factor.

Write $P_t,Q_t$ for the number of lower arcs going forward and backward from phase $t$, and $J=P_t-Q_{t+1}$ for the total current. By [the branch congruence](BRANCH.md) we have $P_t-Q_t\equiv0\bmod L$. Thus $J\ne0$ requires at least $L^2$ tiles by the cyclic estimate there at length $L$. For $J=0$ the cost is even. In fact the two signed totals $X,Y$ in the [two-coordinate proof](AXIS_CLUSTERS.md#2-the-cost-of-a-nonempty-part) satisfy $X=Y$ and $d\mid Y$. There are equally many steps of both first-coordinate signs, which proves even cost when $b$ is odd. When $b$ is even the second moment modulo $2b$ in the same proof gives $2b\mid f^2|G|-b\,\#II$, and $\#II\equiv Y\equiv0\bmod2$. This reasoning also applies to each separate part allowed by the cut law. In our interval $L/d>4$, and for $r>2/3$ it exceeds five. Thus individual costs below these ratios must be even.

At cost two, $P_t=Q_{t+1}$ and every $P_t$ is congruent to every other modulo $L$. Their mean is $d$. If they are nonconstant and $h=\min P_t$, then $h<d$. At each end of a maximal consecutive stretch of values greater than $h$, a jump occurs with one of $P_t,Q_t$ equal to $h$. Since the stretch has two distinct ends, at least one of these jumps occurs at a phase other than zero.

For a full nonattachment label $z$ of $G$, let $Z_z(x)$ encode the signed displacement of all descendants at $z$ in units of $b$, as in [the branch argument](BRANCH.md#1-the-whole-edge-boundary-at-a-label). For any lower index $j$ of the class of $G$ the signed hand counts of $G$ at $z$ are
$$
 A_{j,z}=-[x^{j+2}]Z_z,\qquad B_{j,z}=-[x^{j+1}]Z_z .
$$
The phase jump $P_t-Q_t$ at $t\ne0$ sums $A_{j,z}-B_{j,z}$ over all $j,z$ there.

## 2. A two-unit part facing one two-unit leaf

A terminal nonroot component of cost two has one lower index $h$, by the cut law. Its current vanishes. Its two signed hand counts are equal and divisible by $d$ by the first moment. They have absolute value at most $d$ because the only unpaired counts are at the attachment and $P_t=Q_t=d$ by the preceding recurrence. By the displacement formula in AXIS_CLUSTERS its polynomial is zero or
$$
 \pm x^h(f+dx+dx^2+fx^3). \tag{5}
$$

Suppose a part of $G$ allowed by the cut law costs two and the only descendant is such a leaf. The argument works also for the whole of $G$ at cost two. We claim the part has only one index and uniform $P_t=Q_t=d$ within the part.

If (5) is nonzero and $h$ is outside the class of $G$, take $j<h<j+3$ in the class of $G$. The cut rule keeps $j,j+3$ together. If the part includes them, the two signed pairs at the child label, up to a common sign, are
$$
\begin{array}{c|cc}
 &j&j+3\\\hline
h=j+1&(-d,-f)&(0,-f)\\
h=j+2&(-f,0)&(-f,-d).
\end{array}
$$
In either row there are at least $d$ arcs of **each** direction at that label, because $A$ contributes its sign and $B$ the opposite sign. No jump from the minimum $h_{\min}<d$ or back to it is possible away from zero, by Section 1. The phase counts are therefore uniform. But one hand at the label has absolute count $f>d$, which is impossible. Outside such a pair the leaf gives no contribution in this case.

For a zero polynomial the per-index moment from AXIS_CLUSTERS holds separately at every label, even if a cut was initially disallowed. Indeed both signed hands vanish off the attachment, and the first moment supplies the congruence at the attachment. For $h$ in the class of $G$ no cut is blocked and the two hand contributions at the child label are equal. In these cases each occupied index costs at least two by the same moment and parity proof, and the projected jumps off zero vanish. This proves the claim. In particular a subtree of cost at most five in the golden-ratio interval either has terminal start or consists of a two-unit start of a single index with a two-unit leaf.

## 3. A height test without terminality

Suppose $r>2/3$ and a nonroot component has a single lower index $-1$ or $-2$ and uniform positive phase counts. Choose a whole-edge endpoint with projected phase $\lfloor L/2\rfloor$. Project the full group to the pair $C_L\times C_b$ for just this component. From the chosen point perform [the extremal-vertex descent](AXIS_COMPONENTS.md#1-labels-and-descent) until the projected pair is zero, and independently its upward version until zero. At a nonzero pair the extremal vertex is interior. A whole side moving farther in the chosen direction must change the projected pair and hence belong to this component. A tie can be broken horizontally, and no changing edge is horizontal. Moving to an extremal vertex of the same pair has zero effect on increments and can only reduce the remaining height budget.

Reverse the descending steps and concatenate their increments with those of the ascending steps. Thus the walk in the projected group goes from zero through a phase at distance $\lfloor L/2\rfloor$ and back to zero. All its actual upward steps are at the two side exponents of the one index. Their combined height is at most $2fb$. By [the height calculation](HEIGHT.md#3-the-integer-height-cost) with $g=1$, $U=1$, $V=r$, it is at least
$$
 eb\lceil e/d\rceil\ge3eb>2fb .
$$
The contradiction uses no terminality. In particular **any subtree starting with a component containing a central index costs at least six** in this range. A terminal start is excluded by HEIGHT, and Section 2 excludes a nonterminal start below six.

## 4. The nonfinal columns

Write the prefix as $C_1^{m_1}B_1^{h_1}\cdots C_1^{m_s}B_1^{h_s}$ as in RUN_COUNTS. Each nonfinal run of $b$ supplies a column of $f$ up cells with $c$ steps in the $S$ direction. These columns are in disjoint branches descending from the component $F$ of the original $cR$ steps. At the start of each run, including the last, a child component has lower index $-2$. The cost of $F$ is at least two.

Each component used on a nonfinal column must be nonterminal and must have more than one lower index. Here are details for this application of [the prefix argument](AXIS_COMPONENTS.md#2-each-prefix-component). The column enters successive factors without backtracking because at most $f<L$ equal steps in a single factor cannot return to the initial label. At its endpoint the remaining height is at most $f(f^2-2e^2)$. Select any one component which supplied $k$ of these steps, $1\le k\le f$. Its initial column steps are positive type I after reflection. If it has only the central index, extremal descent in that factor takes only positive types, of costs at least $e^2,ef$ respectively. For a terminal component, necessarily the last on the column, use the local paired descent from the final $\beta$ tip at this central index, with the same costs. If $A,B$ count the two types including the $k$ selected steps, then
$$
A-B=nL,\qquad A-fn=B+en=dq .
$$
The remaining cost is at least $ebq-e^2 k$. For $n\le0$ we have $dq\ge k$, so the cost is at least $efd$. For $n\ge1$ we have $dq\ge e>d$ and the cost is at least $2eb-e^2 f$. Both exceed the remaining height by $r^2+r>1$ and $2r>1$, respectively.

In particular each nonfinal branch costs at least six by Section 2. For $r\le2/3$ the [root estimate](ROOT_CURRENT.md) gives at most thirteen units off the root. Since $F$ and the final branch cost at least two each, $6(s-1)+4\le13$, hence $s\le2$.

## 5. Why six units do not suffice above two thirds

Assume $r>2/3$. A nonfinal column subtree of cost below eight must cost six. Indeed a component of odd cost costs at least seven by Section 1, and the starting component has a child. No two successive components can be used on this column, since the later one would already require six units by Section 4. Thus the $f$ column steps all belong to the same starting component $G$.

We need at least three lower indices in $G$. Otherwise its side exponents after reflection have the form $3h-1$ for $h$ among $-1,0,1,2$, since the lower progression contains $-1$. In [the descent notation](DESCENT.md) their signed coefficients in this order are
$$
2r-r^3,\quad 1,\quad r,\quad H=3r^2-r^4-1.
$$
They are positive. Both types cost at least $H,rH$ respectively in units of $c$, since $r^2-H=(1-r^2)^2$ and $2r-r^3\ge r$. Use Section 4 with $k=f$ and descend in this one component. With $A\ge f,B\ge0$, we have
$$
d(q+n)=A-en=B+fn\ge f ,
$$
using the first expression for $n\le0$ and the second for $n\ge1$. Thus $q+n\ge4$ since $f>3d$. From $cA+aB=fb(q+n)$ the additional descent must cost at least
$$
H(c(A-f)+aB)\ge Hf(4b-c)>f(f^2-2e^2).
$$
Indeed $H\ge11/81>1/9$ by monotonicity, $4b-c>c$ and $1-2r^2<1/9$. This is impossible.

If $G$ costs four, its only child costs two. A single descendant index can block just one cut between consecutive indices of $G$. Thus at least two parts are required, each of cost two. By Section 2 each has just one index, impossible.

Suppose $G$ costs two. Both gaps between its three lower indices must be met by lower indices of descendants, since otherwise there would be two parts. There are at most two distinct descendant indices. Indeed there is either a single cost-four leaf, two cost-two leaves, or a cost-two component with a cost-two leaf, and we can use the cut law and Section 2. Consequently both descendant indices are outside the class of $G$, one in each gap.

If its phase counts are uniform, all descendant polynomials at nonattachment labels must vanish. Otherwise the first nonzero term of such a polynomial is at a descendant lower index and has coefficient of absolute value at least $f$. To see this, each descendant index has zero current because each leaf index is a separate part costing less than $L^2/b$, and each two-unit component in the chain has a single index. Each contribution is therefore an integral multiple of (5). Group equal indices first. The first surviving coefficient would require at least $f$ arcs of one direction in $G$ at one phase, impossible. With all polynomials zero each index of $G$ costs at least two by the separate moment argument, again impossible.

In the nonconstant case there can be only **one** child label. Indeed with two different full labels, each has just one two-unit leaf. A nonzero jump at a nonzero phase would have both counts at least $d$ there by the table in Section 2, even if the two labels project to the same phase. This contradicts the minimum argument. With one child label the only possible phase jumps are at the attachment and that label. Thus the larger plateau of $P_t$ has length at most $d$, because its value is at least $L$ and $\sum P_t=Ld$. The child phase is at cyclic distance at most $d$ from zero.

Now start at the last $\beta$ tip of the column, of phase at cyclic distance $e$ from zero. Until a vertex of attachment or child phase is reached, every true corner at the vertex belongs to $G$, and every incident $b$ side there has its opposite partner of the same hand in $G$. Thus the [local paired descent](HEIGHT.md#1-a-local-balance-at-each-physical-point) continues at the **same central index**. It must reach one of those phases by finiteness and strict height decrease. It needs at least $e-d$ steps each costing at least $e^2$, impossible since
$$
 (e-d)e^2> f(f^2-2e^2).
$$
Indeed $2r^3+r^2>1$ already at $r=2/3$ and the left side increases. This proves the lower bound of eight.

The [root estimate](ROOT_CURRENT.md) allows at most fifteen units off the root. Two runs would need at least two for $F$, eight for the first column and six for the last branch by Section 3. Hence $s=1$. $\square$
