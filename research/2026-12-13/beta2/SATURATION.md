# Equality in the interval bound

Use the [full labels](ORIENTATION.md) and the [cut test](TWO_THIRDS.md#2-accounting-for-a-cut). Assume $f/2<e<f$, so $L=f+e>3d$ with $d=f-e$ and $b=Ld$.

**Lemma.** Let a unit be $2b$ tiles. For a forest of disjoint nonroot subtrees with cost $C$, suppose every interval cover of its lower indices has weight at least $\lfloor C\rfloor$ in the sense of [the interval bound](AXIS_CLUSTERS.md#3-interval-induction). Then every index occurrence within a component costs exactly one and has projected counts $P_t=Q_t=d$ at every phase. These occurrences, even across components, are distinct and separated by at least two.

## 1. A cover with no room to spare

Make all valid cuts. At a valid cut the component congruence holds on the half-progression at every full label. Subtraction gives that congruence on each part. An uncut gap has at least two violating labels because the separate first moment at every lower index is zero. Hence at least one violation occurs away from the attachment, requiring a descendant index in that gap. Each part costs one or at least two by the parity lemma of [ONE_RUN §1](ONE_RUN.md#1-cost-and-phases) and $L^2>3b$. The interval induction of AXIS_CLUSTERS §3 works with these actual cuts, as every uncut gap needs a descendant lower index in the gap. Thus the cover costs at most the number of parts. If a selected child interval serves gaps in several parts, merge the intervening parts first, as the same interval meets each separating gap. This proves the bound with arbitrary input covers. All parts must therefore cost one. A saving of one anywhere would propagate to the full cover and violate the hypothesis.

## 2. The local table

Induct from the leaves up. Assume all strict descendants already have one index per part, with uniform counts and signed polynomial per index
$$
 0\quad\text{or}\quad\pm x^h(f+dx+dx^2+fx^3). \tag{1}
$$
Use singleton covers there. For a part with $k$ indices $j,j+3,\ldots,v=j+3(k-1)$ each internal gap needs a descendant singleton, so at least $k-1$ singleton occurrences are needed. Exactly those $k-1$ descendant occurrences are in $[j,v]$, as an extra one could be absorbed in the hull of weight $k$, saving one. Extending this hull by one does not change its weight, excluding occurrences at $j-1,v+1$. These absorbed singletons cannot be needed for internal gaps of other parts. No descendant singletons are equal or adjacent by the same saving.

For any gap $(i,i+3)$ the signed pairs at its relevant child label contributed by a positive shift of (1) are, by [ONE_RUN §2](ONE_RUN.md#2-a-two-unit-part-facing-one-two-unit-leaf),
$$
\begin{array}{c|cc}
&i&i+3\\\hline
i+1&(-d,-f)&(0,-f)\\
i+2&(-f,0)&(-f,-d).
\end{array} \tag{2}
$$
Each row contributes $-f^2$ to $fA_i+eB_i$ on the lower side of a cut, before the unit multiplier. Contributions not straddling the gap give zero in the cut test. Thus in either adjacent outer gap the sole possible singleton $j-2$ or $v+2$ has zero polynomial, as those cuts are valid (at an end use the full congruence). Every internal gap shift is nonzero. Formula (2) with signs therefore describes all nonattachment signed counts for this part.

Each individual current vanishes. The aggregate current of this part vanishes since a nonzero current would cost at least $L^2>2b$ by [the cyclic estimate](BRANCH.md#2-reduction-and-cyclic-cost). At each index there are at most three exceptional phases, namely zero and the phases of the two adjacent gap shifts. On an interval of $\ell$ consecutive phase edges with no interior jump, a nonzero current costs at least $\ell^2$ arcs. For positive current the departures read backwards are at least $1,\ldots,\ell$ and the returns at least $0,\ldots,\ell-1$. Reverse for negative current. The sum of the squares of the interval lengths is at least $L^2/3$. Two nonzero individual currents would exceed $2b$, while just one is impossible by the aggregate balance.

## 3. A drop to the minimum

Suppose $k\ge2$. For aggregate counts of the part $P_t=Q_{t+1}$ and all $P_t$ are congruent modulo $L$, with mean $d$. They cannot be uniform, since the first shift in (2) gives a coefficient of magnitude $f$ at the first index. A stretch above the minimum has distinct endpoints, so one transition touching the minimum is at a nonzero phase. Negate both label coordinates and the step signs if needed so this is a drop to the minimum at $s\ne0$. Thus $P_s<d$.

At every full label over $s$ the signed hand counts at each index satisfy $A\le0,B\ge0$. Indeed positive $A$ or negative $B$ would consume at least $d$ forward arcs. At most two gap rows meet an index, so a nonzero entry has magnitude at least $\min(d,f-d)=d$.

Choose an active label over $s$ and its first contributing gap, starting at $i$. Its shift must be the positive second row of (2). At the next index $(-f,-d)$ requires a negative first row in the next gap to make $B\ge0$. Thus at $i,i+3$ the signed pairs are $(-f,0),(-e,e)$. All contributions to $P_s-Q_s$ are nonpositive, so the drop is at least $f+2e>L$ and hence at least $2L$.

At the middle index $i+3$ the only signed counts away from the attachment are $(-e,e)$ there, since both adjacent gap slots have been used. Write $q_*=Q_{i+3,0}$. Zero individual current gives positive counts $q_*+2e$ on $[0,s)$ and $q_*$ elsewhere, with population $n=2Lq_*+4es$. Thus $P_t>P_s$ on $[0,s)$ since $2e>d$. Each of those phases exceeds the minimum by at least $L$, with excess at least $2L$ immediately before $s$. Taking the mean gives
$$
0<s\le q_*+s\le P_s+s<d.
$$

## 4. The second moment

Normalize the second coordinate so the multiplier at $i$ is one. At the active label its value $y$ satisfies $y\equiv fs\pmod L$. The sum of second increments at $i+3$ there is $(-e/f)(-fe+e^2)\equiv fd\pmod b$. Testing the separate endpoint measure on its square gives
$$
 0\equiv f^2 n+2yfd\equiv f^2(n+2ds).
$$
Use modulus $b$ if odd and $2b$ if even. In the latter case the index has equal total signed hands by zero current, each divisible by the even number $d$ by the first moment. The number of increments of the second magnitude is therefore even and the square term is $f^2 n$ modulo $2b$, as in THREE_INDICES. Since $n+2ds=2L(q_*+s)$ and $\gcd(f,b)=1$, substitution yields $q_*+s\equiv0\pmod d$, contrary to $0<s\le q_*+s<d$.

For a single index (2) gives no nonattachment contributions. The counts are therefore constant $d$, and total signed hands equal and divisible by $d$ with absolute values at most $d$ by support at the attachment. This gives (1), completing the induction. Equal or adjacent singleton indices anywhere would save one. This proves the claim for arbitrary forest cost. $\square$
