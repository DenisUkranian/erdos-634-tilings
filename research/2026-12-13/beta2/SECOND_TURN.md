# The full second run after any first turn

Use the notation of [the first two runs](LONG_RUN.md#2-the-first-two-runs). Assume $2e^2>f^2$ and suppose the scale-two tiling exists. Write $D=\lfloor 2b/f\rfloor<f$. The initial run of $m$ cells on $R$ turns onto $S$ at $V=mcR$. Then **two-bank continuation holds at every supplied step of the second run that fits in the triangle**, for every $m$. For $m\le e$ the local argument supplies the matching-slant property on the opposite bank through every width less than $f$ even before applying the height bound.

The followed bank already has the full rule by the prescribed straddles from the $b^f$ chain. If $m>e$ the remaining possible second run has width less than $e$ and the short argument applies. Assume $m\le e$. Only the reflected last match with the following two reflected pairs remains, in the notation of LONG_RUN:
$$
 P_0=V,\qquad W=V-cR+bS,\qquad U=V+cC=W+bK .
$$
Here $R,S,K,C$ are consecutive units at angles $\alpha$, $W$ is the last $\gamma$ vertex, and the reflection of the final slant has vertices $V,W,U$ with angles $\beta,\gamma,\alpha$. We show that the transposed argument there works even when $WU$ initially has a $b$ opposite it. The proof is local and also applies at translated turns.

## 1. Descending to a shorter reflected run

Consider any run of $r\le e$ up cells along $R$ facing $S$ whose last slant has a reflected match. Assume that its initial $bS$ is a reflected pair or has a non-$b$ start opposite. We only use runs with the opposite half-plane filled at internal junctions. The initial run satisfies these conditions.

Shorten on the left to the suffix after the last earlier reflected match, if any. All intervening slants have been matched by [the short run lemma](BAND.md#1-a-local-condition-and-the-run-lemma). After a reflected match, the next $bS$ has an $\alpha$ neighbor by the two-$\alpha$ gap, giving a reflected pair or a non-$b$ start. A non-$b$ start would force a standard final down cell by [APEX, Section 2](APEX.md#2-a-local-run-lemma-with-either-bank-internal), impossible. Thus the shortened run begins with a reflected pair and has only standard internal down cells. Denote its length by $r_0\le r$. Its right end remains $V$ and $W,U$ are unchanged.

If $r_0=1$, the two $\gamma$ angles of the initial pair and that of the reflected match leave just $\beta$ at $W$, so an opposite start on $WU$ cannot have length $b$.

Suppose $r_0>1$. At $W$ the old up cell, its reflection and the preceding standard down cell contribute $\gamma,\gamma,\alpha$. The remaining angle is $\alpha+2\beta$ and hence comprises one $\alpha$ and two $\beta$ corners. If $WU$ has an opposite $b$ start, it must therefore be a tile with $\alpha$ at $W$, and the two intervening angles toward $-R$ are $\beta$.

The tops of the preceding down cells give a wall of length $(r_0-1)c$ ending at $W$ in direction $R$. Both ends are clamped by at least two $\gamma$ angles. Thus the opposite cover is pure $c$ since $r_0-1<e$. Its last tile gives the indicated $\beta$ at $W$, so it ends in a $C_1$ run facing $S$ of positive width $r'\le r_0-1$. If this run starts inside the cover, the preceding $C_2$ and first $C_1$ leave $\alpha+2\beta$, excluding a $\gamma$ neighbor across the first $bS$. If it begins the cover, the two $\gamma$ angles at that point, the preceding down cell's $\beta$ and the first $\alpha$ leave $\alpha+\beta$, also excluding $\gamma$. Thus its initial $bS$ is mirrored or has a non-$b$ start opposite. At $W$ no straddle is possible, so the short run lemma matches the last slant. The other $\beta$ proves that the match is reflected.

Consequently, whenever $WU$ has an opposite $b$ start, there is another run of the stated kind ending at $W$ of strictly smaller width. Its points in the roles of $W,U$ are $W-cR+bS$ and $W+cC$.

## 2. Transposed diagonal obstruction

Set $P_i=V+ibK$, $H_i=P_i+cC$. Thus $W=H_{-1}$ and $U=H_0$. For each $1\le j<f$ take a supplied row of $j$ up cells
$$
  (P_i,P_{i+1},H_i),\quad 0\le i<j ,
$$
with angles $\alpha,\gamma,\beta$. We show that the opposite bank on the diagonal from $P_j$ through $H_{j-1}$ cannot straddle every supplied endpoint through index $r$. More precisely, whenever the consecutive near-bank steps of length $a$ from $P_j$ along the ray toward $H_{j-1}$ have been supplied, their endpoints of indices $1,\dots,r$ cannot all be straddled as long as the respective steps are supplied. We use the logical convention of [MIRROR](MIRROR.md), so an assertion prescribing straddles at each such endpoint whenever reached is impossible. The statement places no condition on whether the opposite bank straddles $P_j$ itself.

Induct first on $r$, then on $j$. Assume the obstruction. Every internal down cell in this row is standard. Indeed a non-$a$ start against an earlier slant would prescribe straddles through index $r<f$ by short-$a$ purity, contradicting the assertion at the same $r$ and smaller $j$. A reflected match would put two $\gamma$ angles in one half-plane. Thus $WU$ and the tops of these down cells form a wall of $j$ consecutive edges $b$ from $W$ to $H_{j-1}$ on one bank. The endpoints are clamped by the two $\gamma$ angles at $W$ and the diagonal straddle at $H_{j-1}$. Its opposite cover is pure $b$ since $j<f$.

By Section 1 this is impossible for $r_0=1$. Otherwise the opposite cover starts with $\alpha$ and the new shorter reflected run ending at $W$ exists. Every later tile of this pure $b$ cover also starts with $\alpha$ because its predecessor ends with $\gamma$. Thus this entire cover is the transposed row of width $j$ for the new reflected run, with $V'=W$ and $P'_i=H_{i-1}$. Its terminal slant starts at $P'_j=H_{j-1}$ and has the same diagonal direction $cC-bK$ as the original one. It inherits the obstruction through index $r'$, since $1+r'\le r$ and the first original step has already been supplied. This contradicts induction on $r$. In particular the width $j$ does not increase, and no bound on $r+j$ is used.

## 3. The second bank

A non-$a$ start against the last transposed slant gives the obstruction of Section 2 through index $m<f$. Hence that start is impossible for every transposed width $j<f$. As in [LONG_RUN, Section 2](LONG_RUN.md#2-the-first-two-runs), this is precisely the replacement needed in [MIRROR_FULL, Section 3](MIRROR_FULL.md#3-proof-by-induction-on-total-index) at the original mirror sequence. At resets the actual suffix wall supplies the usual inductive support. The opposite $cS$ run therefore has the matching-slant property for all widths less than $f$. The two-bank continuation argument completes the proof. $\square$
