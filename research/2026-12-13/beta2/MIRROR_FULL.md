# A full reflected-run rule and the two leg words

Use the tile notation of [APEX](APEX.md) with arbitrary coprime $0<e<f$. A straight wall is a continuous straight segment of actual tile edges, possibly on the boundary. It blocks transverse straddles at internal points and determines a half-plane on either bank even when the subdivision points disagree.

**Leg theorem.** For any tiling of $T_2(e,f)$ with $f/3<e<f$, each leg read from the apex has one of the following forms.

* It begins with $C_1^f$ and contains no $b$ anywhere.
* It is exactly $B_1^f A_1^{e-j} C_1^f A_2^j$ with $0\le j\le e$.

Here we use the side and corner-strip inputs of [CORNER_BLOCK](CORNER_BLOCK.md) in their range $f/3<e<f$. The local reflected-run argument below works without a ratio restriction and also rules out the exceptional short run in Bonfioli's corner-run alternative at a three-$\alpha$ apex. Reflections and arbitrary T-junctions are allowed.

## 1. The local statement

Let $A,B$ be unit directions at angle $\alpha$, let $C$ be the reflection of $A$ about $B$, and put $P_i=P+ibB$. An up cell at $Q$ in directions $A,B$ has vertices $Q,Q+cA,Q+bB$ with angles $\alpha,\beta,\gamma$. Its slant is the edge of length $a$. The down cell completes the parallelogram and has angles $\gamma,\beta,\alpha$ at $Q+cA,Q+bB,Q+cA+bB$.

A run consists of $k$ successive up cells from $P_i$ along $A$. Assume for all $0\le j\le i$ that there is an up cell at $P_j$ and that it has the reflected mate across $P_jP_{j+1}$, with third vertex $P_j+cC$. The total index is
$$
N=i+k<f.
$$
We require the following support at $P$.

> Whenever the consecutive mirror-side steps $cC$ from $P$ up to $P+tcC$ are supplied, $1\le t<N$, that point has a continuing wall on the line of $C$, or the proposed configuration is impossible. Here the supplied steps are the $c$ sides of consecutive up cells in directions $C,B$.

For example a wall from $P$ to $P+NcC$ is enough, regardless of subdivision. A $b$ start across $cC$ is enough by short-$c$ arithmetic. An exterior side also suffices, since no transverse straddle can occur there. In the shortening argument, a point on the exterior needed to have a transverse straddle is already a contradiction.

**Local lemma.** Under this support condition the diagonal obstruction of [MIRROR](MIRROR.md) is impossible. Explicitly, put $Z_s=P_i+(k-s)cA+sbB$. It is impossible that for every $1\le s\le k$ the far bank straddles $Z_s$ on the diagonal whenever the consecutive near-bank slants from $Z_0$ through $Z_s$ are supplied. In particular the last slant has a matching $a$ opposite it whenever the slant is internal and the far bank does not straddle $Z_0$. Indeed a non-$a$ start opposite it forces all these straddles by purity of $sa$, $s<f$.

We use the local lemma only for runs with a filled opposite half-plane at internal row junctions. This condition is automatic on a straight wall, including every row used here.

## 2. Two auxiliary observations

**Transposed rule.** If $i+1<N$, a non-$a$ start against the mirror-side slant from $P_{i+1}$ to $P_i+cC$ is impossible. The opposite side is now a row of $i+1$ cells with horizontal step $bB$ and vertical step $cC$. In this order the up cell angles are $\alpha,\gamma,\beta$. For any row at height $r$ from the vertical axis of width $w$ with $r+w<N$, induct on $w$. A non-$a$ start against its last slant forces a straddle at the other end by purity of $a$. Earlier down cells are forced by shorter prefixes since at internal junctions two $\gamma$ angles cannot fit in a half-plane. Their top horizontal segment of length $(w-1)b$ is clamped by the vertical wall and the transverse straddle. The upper cover is pure $b$. At the left end the preceding $\beta,\gamma$ leave $\alpha$ by the wall. This gives a standard up cell and the shorter prefixes force the remaining ones across the row. They extend the diagonal, which stays straddled by purity of a chain of fewer than $f$ edges $a$. Repetition reaches the vertical wall, a contradiction. At width one the contradiction is immediate. The required vertical wall at each stage follows from the supplied $cC$ up cells and Section 1. At the final endpoint of the original row, only the impossibility of a non-$a$ start is used. The two $\gamma$ angles there also exclude any straddle.

As a standalone rule, the same argument works for $r+w\le f-1$ whenever the supporting wall is available through that index. The bound $r+w<N$ above is used only to stay within the support promised in Section 1.

**Two-bank continuation.** If opposite $c$ starts on the same ray are a reflected pair, and both have the matching-slant property through index $h<f$, then the ray continues as a wall at every endpoint of a supplied run through index $h$ on either side. This is the argument of [D_ONE, Section 1](D_ONE.md#1-short-runs). While the two runs match, their two $\beta$ angles exclude either slant being straddled, since a straight sector would leave $3\alpha$ beside the other slant and force a forbidden non-$a$ start. Both slants match. Each bank has consumed $\beta$ and either $\gamma$ or $\beta$, leaving $\alpha$ or $3\alpha$ up to the forward ray. The entire intervening fan consists of $\alpha$ angles and is therefore split by the forward ray. If one bank turns to $b$, every further endpoint of the other continuing $c$ run is straddled by short-$c$ arithmetic. A point on another exterior side gives a contradiction instead, since two $\beta$ angles there leave $3\alpha$ and a $b$ straddle is also impossible.

## 3. Proof by induction on total index

Prove the local lemma by induction on $N$, and inside fixed $N$ by increasing width $k$. Width one follows from the two $\gamma$ angles at $P_{i+1}$. Suppose the diagonal obstruction holds for $k>1$.

At internal junctions the earlier slants must match by the assertion for shorter prefixes. If a match is reflected, the two $\beta$ angles and the next $\alpha$ leave $2\alpha$ in the half-plane. The two intervening tiles have angle $\alpha$. Let $J$ be this junction and $l$ the width of the suffix starting there. If its initial $bB$ has a non-$b$ opposite start, that suffix contradicts [APEX, Section 2](APEX.md), since it inherits the diagonal obstruction. Otherwise it has a reflected mate, and the mate's $cC$ is opposed either by $b$ or by $c$ of the second intervening $\alpha$ tile.

In the $b$ case the new support is immediate. In the $c$ case we verify support through depth $l-1$. Regard the first intervening tile as an up cell along $C$ facing $B$. Its $bB$ mate is the first up cell of the given suffix, with $cA$ on the actual wall from $J$ to $J+lcA$. Thus for each supplied run in directions $C,B$ of width $t\le l-1$ starting at $J$, the lemma at total index $t<N$ applies, using this very wall. On the other bank of $cC$ the second intervening tile has its $b$ opposed by the $c$ of the reflected slant match, whose angle at $J$ is $\beta$. Thus the other bank has the full matching property by APEX. Two-bank continuation now gives the claimed support. In both cases the suffix at $J$ starts afresh at total index $l<N$ and inherits the obstruction, again impossible.

Consequently all internal down cells are standard. Their tops give a segment of length $(k-1)c$ starting at $V=P_{i+1}$. The left end is clamped by two $\gamma$ angles and the right end by the prescribed diagonal straddle. The upper cover has no $b$ by short-$c$ arithmetic. At $V$ the two $\gamma$ angles and the down cell's $\beta$ leave $\gamma=2\alpha+\beta$.

* An initial $\gamma$ in the upper cover would fill the gap. Since its side along this row must be $a$, it puts $b$ against the old mirror's slant. This contradicts the transposed rule, applicable since $i+1<N$.
* An initial $\beta$ leaves $2\alpha$, putting an $\alpha$ tile against the same slant. This is impossible for the same reason.

The upper cover therefore begins with $C_1$. The remaining gap $\alpha+\beta$ gives either a non-$b$ start opposite its first $bB$ or another reflected pair. In the latter case the required mirrors now reach one step farther. If the $C_1$ run stops before the end of this row, its final slant matches by APEX in the first case or by the shorter assertion in the second. Either hand forces an $\alpha$ start for the next tile, hence another $C_1$, as the upper cover contains no $b$. Thus the whole upper row is standard.

This row inherits the obstruction starting from $Z_1$, since the first slant has already been supplied. In the first case APEX gives a contradiction. In the second case its total index remains $(i+1)+(k-1)=N$ but its width decreases. This contradicts the inner induction and proves the local lemma.

## 4. Applying the rule at the apex

Use rays $L,R,S,K$ in order, with $L,K$ on the exterior. For the central tile take the $c$ step along $R$ and the $b$ along $S$, after reflection as needed.

* The central $C_1$ run on $R$ has the matching-slant property through index $f-1$. Its $bS$ has either a non-$b$ start opposite, or a reflected mate whose $cK$ is on the exterior. Apply APEX or the local lemma.
* A reflected $cR$ start on the other side of $R$ has its $bL$ on the exterior. It has the matching-slant property by the exterior version of APEX. Thus whenever the opposite $cR$ start is present, the two-bank wall is available through index $f-1$. With a $b$ opposite, the same wall follows from short-$c$ arithmetic.
* On either exterior side beginning with $c$ the initial run has its $b$ opposed by a non-$b$ or has a reflected mate with $cR$ on the wall just verified. Again the full matching-slant property follows.

Consequently any initial $C_1$ run on a leg of fewer than $f$ edges has its last slant matched and the next tile must begin with $\alpha$. This excludes Bonfioli's exceptional corner-run alternative, which would give a next tile of initial $\beta$ or $\gamma$. Hence there are at least $f$ copies of $c$ on this leg. [APEX, Section 3](APEX.md#3-the-exterior-leg-has-no-b) excludes any $b$, so the first $f$ edges are $C_1$.

For a leg beginning with $b$, the initial $B_1$ run has its associated $c$ wall on the inner ray. When this is the ray $R$ the preceding bullets apply. When it is $S$, the central $bS$ gives the short-$c$ straddles directly. Apply the transposed rule to every shorter prefix with a supporting wall available through $f-1$. Its proof uses only the wall and the actual $B_1$ cells. At these leg junctions the matching slant cannot be reflected because two $\gamma$ angles cannot meet in this half-plane. Hence the down cell is forced, and the following start is $\alpha$. By [CORNER_BLOCK](CORNER_BLOCK.md) the prefix before $C_1^f$ consists of $f$ copies of $B_1$ and $e-j$ copies of $A_1$. The run therefore lasts the full $f$ steps, proving the asserted word. $\square$
