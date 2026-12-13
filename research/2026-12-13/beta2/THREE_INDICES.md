# The cost of a nonterminal component with three lower indices

Assume a scale-two beta tiling with $2/3<e/f<0.6706$. Put $L=f+e$, $d=f-e$ and $b=Ld$. Use the full labels of [ORIENTATION](ORIENTATION.md) and the cuts of [AXIS_CLUSTERS](AXIS_CLUSTERS.md).

**Lemma.** A nonterminal nonroot component with at least three lower indices starts a subtree with at least $8b$ tiles. Throughout this proof the unit of cost is $b$, so this gives four units in [the exclusion at two thirds](TWO_THIRDS.md).

Suppose that $G$ is nonterminal (automatic for a central index by [HEIGHT](HEIGHT.md)) and starts such a subtree of cost at most seven. By [the parity argument](ONE_RUN.md#1-cost-and-phases) a component of odd cost costs at least seven, so the subtree costs at most six. As in [ONE_RUN, Section 5](ONE_RUN.md#5-why-six-units-do-not-suffice-above-two-thirds), $G$ of cost four has just one two-unit leaf and at least two cut parts, each with only one index by [ONE_RUN, Section 2](ONE_RUN.md#2-a-two-unit-part-facing-one-two-unit-leaf). If $G$ costs two, both gaps need descendants, hence there are precisely three indices $j,j+3,j+6$, and the descendants have two distinct indices, one in each gap. Indeed a cost-four leaf has at most two indices, two cost-two leaves have just two, and a two-component chain has just two by [ONE_RUN, Section 2](ONE_RUN.md#2-a-two-unit-part-facing-one-two-unit-leaf).

Apply the uniform/nonuniform argument of [ONE_RUN, Section 5](ONE_RUN.md#5-why-six-units-do-not-suffice-above-two-thirds). Uniform phase counts are impossible, and in the nonuniform case there is only one active nonattachment full label $z$. Each of the two distinct descendant indices has a nonzero coefficient of magnitude one multiplying the shifted polynomial with coefficients $(f,d,d,f)$. For a cost-four leaf with two indices this follows by the separate two-unit cuts. Two zero coefficients give uniform counts. A single nonzero coefficient would give a single polynomial, excluded by [ONE_RUN, Section 2](ONE_RUN.md#2-a-two-unit-part-facing-one-two-unit-leaf). The only nonattachment projected jump is therefore at $z$, and one of the counts there must be below $d$.

The table of [ONE_RUN, Section 2](ONE_RUN.md#2-a-two-unit-part-facing-one-two-unit-leaf) forces the first descendant index to be $j+2$, since $j+1$ would already contribute at least $d$ in each direction at $j$. Likewise the second must be $j+4$, since $j+5$ would do so at $j+6$. The two signs must be opposite, by the outer indices. Negate both coordinates and the arc signs simultaneously if needed. The three signed hand pairs at $z$ are now
$$
(-f,0),\quad(-e,e),\quad(0,f).
$$
For the second coordinate normalize the first of these exponents to multiplier one (multiply by an appropriate power of $u=-e/f$ modulo $b$). Thus the outer unpaired arrows are $f$ copies of step $-f$ at $j$, and $f$ copies of step $+e$ at $j+6$. Both are negative first-coordinate steps. The total jump is $-2L$. If $z$ has phase $s$ in $1,\ldots,L-1$, then the aggregate $P$ is higher by $2L$ on $[0,s)$, and at its lower value elsewhere. Write $q_i=Q_{i,0}$. Therefore
$$
\sum_i q_i=d-2s,\qquad 1\le s\le d/2.
$$

Each individual current vanishes. Indeed a nonzero current at an index, with all projected jumps confined to $0,s$, costs at least $L^2/2$ by the two-interval estimate used in [SPLIT, Section 2](SPLIT.md#2-when-one-component-uses-six-lower-indices), greater than the whole $2b$. Alternatively, the two individual linear ramps on the lengths $s$ and $L-s$ cost at least $s^2+(L-s)^2$ by nonnegativity. Thus for each of the two outer indices $i$,
$$
n_i=2Lq_i+2sf.
$$
Write the normalized second coordinate of $z$ as $y=fs-Lx$ modulo $b$, with $x$ integral. Indeed the normalized second coordinate divided by $f$ reduces to the first coordinate modulo $L$ on every increment. Testing the zero endpoint measure on the square of this coordinate gives
$$
n_j-2y=0\pmod b,\qquad n_{j+6}+2(e/f)y=0\pmod b .
$$
In fact the paired arrows cancel in the linear term, the attachment coordinate is zero and the two remaining step sums are $-f^2$ and $ef$. The squared step weights agree modulo $b$. If $b$ is even, take these congruences modulo $2b$ instead. Then $e,f$ are odd. At each index the number of steps of magnitude $e$ is even because zero current makes the two total signed hands equal and the first moment makes both multiples of $d$, which is even. Hence the correction from $e^2=f^2-b$ vanishes modulo $2b$.

Substitute and multiply the second congruence by $f$. This gives $2L(q_j+x)$ and $2fL(q_{j+6}+s-x)$ congruent to zero, using $dL=b$. Since $\gcd(f,b)=1$ and the modulus is doubled for even $b$, we obtain
$$
q_j+x=0\pmod d,\qquad q_{j+6}+s-x=0\pmod d .
$$
Their sum is impossible, since
$$
0<s\le q_j+q_{j+6}+s\le d-s<d.
$$
This proves the claim for every nonterminal start, including all starts on the two central axes.
