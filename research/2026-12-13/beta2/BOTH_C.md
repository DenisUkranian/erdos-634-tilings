# Both exterior legs above the height threshold

Use the [full reflected-run lemma and leg words](MIRROR_FULL.md). If $2e^2>f^2$, every tiling of $T_2(e,f)$ must begin with $C_1^f$ on **both** legs. Neither leg has a $b$ edge. This strengthens the shape restriction inside the interval left by the [apex bound](BAND.md).

Suppose a leg $L$ starts with $b$ at the apex $O$. Write $R$ for the adjoining inner ray. Put
$$
p=bL,\quad q=cR,\quad (i,s)=ip+sq,\quad T=fp,\quad d=f-e.
$$
The leg word is $B_1^f A_1^{e-j} C_1^f A_2^j$. An up cell at $(i,s)$ has the other two vertices $(i+1,s),(i,s+1)$ with respective angles $\alpha,\gamma,\beta$ in the three positions. At $(i+1,s)$ its complementary down cell has angle $\beta$.

## A width of f

For any supplied consecutive up cells along the left column from the apex, the wall on $R$ continues at each positive endpoint of index less than $f$ by [the two-bank argument](MIRROR_FULL.md#4-applying-the-rule-at-the-apex). The other bank there is either part of the reflected run, or a $b$ has started earlier and the endpoint is straddled. In the height coordinate of [the apex walk](BAND.md#4-the-walk-from-the-apex),
$$
H(i,s)=i b^2/c+sc,\qquad H\le 2fb<fc.
$$
Thus no supplied endpoint in these nonnegative coordinates has second index $f$ or higher.

Consider a horizontal row of width $k\le f$ from $(0,s)$ with the left column supplied up to its start. At its terminal point, suppose the opposite bank across the last slant does not straddle that point, and the incoming $\gamma$ belongs to a filled half-plane on this bank. Then the standard down cell is forced.

Indeed another $\gamma$ cannot fit. A non-$a$ start opposite the slant gives the diagonal obstruction, with straddles at all supplied steps of positive index less than $f$. Apply the [transposed shortening argument](MIRROR_FULL.md#2-two-auxiliary-observations) by induction on width. The internal down cells follow from shorter prefixes. For $k>1$ their upper wall has length $(k-1)b$ and is clamped at the left by the continuing wall on $R$ and at the right by the slant straddle. Its cover is pure $b$, starts at angle $\alpha$ by the left wall and continues in standard up cells by shorter prefixes. Each shortening supplies the next left-column cell, so the left wall remains available. For $k<f$ the diagonal straddles reach the wall or a point already above the height limit. For $k=f$ only the first $f-1$ straddles are needed. The last shortened row of width one would itself require the vertex $(0,s+f)$ above the height limit. This proves the assertion also at width $f$.

Applying this to the $f$ tiles along $OT$ gives a full row of down cells. At $T$ the angles $\gamma,\beta$ require an $\alpha$ start. Hence $j=e$.

## The first mixed row

The [individual block at the shifted corner](CORNER_BLOCK.md#a-mandatory-individual-block-in-the-shifted-case) runs from $T$ to $T+fbR$. The bank facing the apex has $d$ sides of each length $a,c$ and no $b$, since $2e>f$. The last down cell just forced starts this bank with $c$. Every full rectangular row of width $f$ contributes one more $c$ here. In particular, after $t$ such rows,
$$
1\le t\le d,\qquad tc\le dc<fb.
$$
The upper wall from $(0,t)$ to $(f,t)$ is clamped at both ends, on the left by the continuing wall and on the right by the opposite $b$ bank of the single block. Its cover has length $fb$, hence it consists of $f$ edges $b$ or $d$ edges of each length $a,c$. It starts at angle $\alpha$ because of the left wall and the preceding $\beta,\gamma$. A pure $b$ cover therefore starts with $B_1$ and continues across the whole row by the width argument. At the right endpoint the straddle on the $b$ bank prevents a slant overrun. Thus another full rectangular row would be supplied. Since $t\le d$, a first mixed cover is necessary.

This mixed cover starts with a run of at most $d$ copies of $C_1$ along $L$ facing $R$, followed by another letter. At $(0,t)$, if the opposite $R$ bank still follows the reflected run, the outgoing tile across the new $bR$ has angle $\alpha$, giving start $(e,0)$ in the notation of [BAND](BAND.md#1-a-local-condition-and-the-run-lemma). Otherwise that bank began a $B_1$ at some $(0,i)$ with $0\le i<t$. Apply the [$B_1$ case of the turn lemma](BAND.md#3-passing-a-turn) with $A=L,B=R,k=t-i<e$ and $h'=d$. In either case the run lemma applies to the whole initial $C_1$ run. Its last slant matches, forcing the following tile to start with $\alpha$. There is no $b$ in this cover, so the next tile is another $C_1$, impossible. This proves the assertion. $\square$

Since a leg has length $2fc$ and at least $f$ copies of $c$, its inventory in the order $(a,b,c)$ is now $(0,0,2f)$ or $(f,0,2f-e)$, by coprimality.
