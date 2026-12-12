# The mismatched apex at scale two forces a whole corner

Let $1\le e<f$ be coprime, $a=ef$, $b=f^2-e^2$, $c=f^2$, with respective opposite angles $\alpha,\beta,\gamma$. Write $P=3f^2-e^2$. Assume $3e>f$, the remaining band. Suppose the triangle $T_2$ with legs $2fc$ and base $2eP$ is tiled. Reflections and arbitrary T-junctions are allowed.

At the apex $O$ there are three $\alpha$ angles. Label the unit rays $L,R,S,K$ in this order with exterior legs $L,K$. Choose the reflection for which the middle tile uses $cR$ and $bS$.

**Claim.** If the tile in the angle $L,R$ uses $cL$ and $bR$, the entire standard $f^2$-tile triangle with vertices $O,fcL,fbR$ is present. Here $O$ is the vector origin. In particular the first $f$ tiles on this leg are translates of the first, the $b$-chain extends to $fbR$, and the horizontal chord consists of $f$ whole $a$ edges.

The proof adapts the [scale-one reverse-apex argument](https://github.com/DenisUkranian/erdos-634-tilings/blob/076265c0c5ebb9fe22c5b394302caff976bc372b/docs/prime-case-candidate.md) and the run method of [Bonfioli](https://github.com/ElVec1o/erdos634_primes_and_N200/tree/3680042ed966dd9b1ad052950b1e971fb2236e95). The new issue is that a column can be long enough to have a $b$ on the other bank. We rule this out using its terminal point and the total number of $c$ edges available there.

## 1. Conventions

We have $3\alpha+2\beta=\pi$, $\gamma=2\alpha+\beta>\pi/2$, and $\alpha/\pi$ irrational since $2\cos\alpha=2-e^2/f^2$ is rational and nonintegral. Thus angular sectors with integer combinations of $\alpha,\beta$ can be compared coefficientwise for equality, including sums of tile angles and straight sectors. For positive $j<f$, the length $jb$ has just the whole-edge representation $b^j$, and $ja$ just $a^j$. A representation of $jc$ contains no $b$. These are the three arithmetic facts (1)–(3) of the scale-one proof.

At a point in the interior of an edge we call its contribution a straight sector and say that the edge straddles the point. An interior segment of whole edges on one bank is covered on the opposite bank by collinear edges. If neither endpoint is straddled there, it is covered by a whole chain. This remains valid at T-junctions by filling the half-plane across each edge. An exterior wall blocks any transverse straddling, as does an existing straddling edge on another line.

Read the types on a straight segment in a fixed direction. $A_1,B_1,C_1$ have lengths $a,b,c$ and angle pairs $(\beta,\gamma),(\alpha,\gamma),(\alpha,\beta)$ respectively. Subscript 2 reverses the pair.

We use the [local beta-corner rule](SEAM.md) for a leg or a leg-parallel interior segment meeting the base at distance $ma$ from the nearer foot, $0\le m<f$. Reading from the base along that segment on the side with angle $\beta$, a first run $A_1^j$ with $j\le e$ cannot be followed by any $B$ tile.

## 2. A local run lemma with either bank internal

Use separate coordinates in this section. Consider a run of $k<f$ copies of $C_1$ on a line, with steps $p,q$ of lengths $c,b$ and angle $\alpha$. Write $(i,j)$ for $ip+jq$ from the start of the run. The up and down cells are

$$
U(i,j)=((i,j),(i+1,j),(i,j+1)),\qquad
D(i,j)=((i+1,j),(i,j+1),(i+1,j+1)).
$$

Their orders of angles are $(\alpha,\beta,\gamma)$ and $(\gamma,\beta,\alpha)$. The given row is $U(i,0)$ for $0\le i<k$.

Assume that whenever consecutive $q$ steps are supplied from $(0,0)$ on the row side up to $(0,t)$, $1\le t\le k$, an opposite edge straddles $(0,t)$ along that line. This follows, for example, if the opposite bank starts at $(0,0)$ with a non-$b$ edge, by purity of $tb$. An extended initial chain of $m$ steps $q$ with an opposite non-$b$ start also suffices when $m+k<f$.

**Local rule.** Suppose the bank beyond the slant $a$ of the last cell, from $J=(k,0)$ to $W=(k-1,1)$, is not straddling $J$ along that slant. Then $D(k-1,0)$ is forced, with the following understanding. If the slant lies on the exterior, this is a contradiction. In particular, at every internal junction of the run, the down cell is forced because the original line continues across the junction. This rule uses the filled side across the original line only locally, and the supplied left-hand straddles.

Prove the rule by induction on $k$. Earlier down cells follow by shorter prefixes. If the far bank of $JW$ is present, a non-$a$ start makes it straddle $W$. A matching $a$ with $\gamma$ at $J$ is exactly the claimed down cell. A matching $a$ with $\beta$ at $J$ is the mirror, giving two $\gamma$ angles at $W$.

In each unresolved case ($W$ straddled, exterior, or two $\gamma$ angles there), horizontal straddling at $W$ is impossible. If $k=1$, this already contradicts the prescribed straddle on the left. Otherwise the tops of the earlier down cells supply a horizontal segment from $(0,1)$ to $W$, clamped at both ends. Its upper cover contains no $b$ by the length $(k-1)c$. At $(0,1)$ the old $\gamma$, the down cell's $\beta$ and the left straight sector leave $\alpha$, so the upper cover starts with $C_1$. At each internal junction, induction on the shorter upper prefix forces a down cell and hence the next start is $\alpha$, again $C_1$. This use of induction is legitimate because adjoining the first $q$ step to any new left prefix gives the old straddle hypothesis. Thus the complete next row of up cells is present, and its last slant continues $JW$.

In the mirror case the upper row's last slant cannot be straddled at $W$ since two $\gamma$ angles meet there. Induction would force its down cell. But the old $\gamma$, lower down cell's $\alpha$, new upper $\beta$ and mirror $\gamma$ leave only $\alpha+\beta$ at $W$, too little for this down cell.

In the exterior or straddled case repeat the shortening. At $W_t=(k-t,t)$ the diagonal stays on the exterior or is straddled because the chain from $J$ has length $ta$ with $t<f$ and has a non-$a$ start opposite it. The next shorter row follows by the same reasoning. At $W_k$ this clashes with the prescribed left straddle. This proves the rule.

**Extension.** Keep the same left straddle hypotheses. The straddled case gives the same contradiction if the slant is already part of a chain of $m$ edges $a$ ending at $J$, with a non-$a$ start opposite this longer chain, provided $m+k<f$. Indeed use purity for $(m+t)a$ at each $W_t$. More generally one may assume the longer chain's far bank is clamped at its initial point and straddles $J$, since then alignment at $W_t$ would contradict purity on the whole chain.

## 3. The exterior leg has no $b$

Bonfioli's [Proposition 7.3](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/paper/erdos634_primes_and_N200_v1.tex#L1336-L1349) gives a run of $f$ consecutive equal oriented $c$ edges on the leg $L$, since the alternative starts with a reflected pair on the inner $b$ and our central tile uses $c$ there. If any $b$ occurs, its count is a multiple of $f$ by reduction modulo $f$. After removing $fc+fb$ the remaining length is $ea$, pure. Thus the initial $C_1$ belongs to the only $c$ block, which is $C_1^f$. Reading the remaining $a,b$ edges from the foot, the first has to be $A_1$. Each later one has its $\gamma$ at its far end since two $\gamma$ cannot meet. The first $B$ would therefore follow $A_1^j$ with $j\le e$, contrary to the local beta-corner rule.

## 4. The apex columns

Use $u=bR$, $v=cL$, $Z(i,j)=iu+jv$. Then $v-u$ is parallel to the base and has length $a$, and the base is on the line $i+j=2f$. Denote the cells with vertices $Z(i,j),Z(i+1,j),Z(i,j+1)$ by $F(i,j)$ and their parallelogram complements by $G(i,j)$. In these coordinates the angles of $F$ are $\alpha,\gamma,\beta$ in the listed order, and those of $G$ are $\beta,\gamma,\alpha$ at $Z(i+1,j),Z(i,j+1),Z(i+1,j+1)$ respectively.

Let $T(m,h)$ consist of all $F(i,j)$ with $0\le i<m,\ j\ge0,\ i+j<h$ and all $G(i,j)$ with $0\le i<m,\ j\ge0,\ i+j<h-1$. Here $h\ge m$. We will prove successively for $m=1,\ldots,f-1$ that the $u$-chain reaches $V_m=mu$ and that the maximal component $M_m$ from $V_m$ along $v$ has these properties.

1. Its leg-facing bank is made of consecutive $G(m-1,j)$ cells with $c$ on $M_m$.
2. At every reached $Z(m,j)$ the full $T(m,m+j)$ is present.
3. The other bank contains no $b$ edge.

At $V_m$ the opposite bank of the $u$-chain straddles $V_m$ by purity of $mb$, since it starts at $O$ with $c$. This prevents all transverse straddling. The initial $F(0,0)$ is given. When advancing to a new $m$ we have $T(m,m)$, including the $m$ edges of length $a$ from $V_m$ to $mv$.

The other bank of that chord is clamped at the leg and $V_m$, hence pure $a$. The existing $\gamma$ at $V_m$ and the straddling straight sector leave $\alpha+\beta$, so its first tile must show $\beta$. All $m$ tiles are standard $G$ cells since two $\gamma$ angles cannot meet in a half-plane. At the leg this leaves $\alpha$ and the absence of $b$ forces the next $F$ with $c$ along the leg. At every internal chord junction the unique remaining $\alpha$ has to use $c$ along its earlier column, by property 3 there. The new $G$ has supplied the connected $c$ edge of that earlier column. This gives the first $c$ edge of $M_m$ and $T(m,m+1)$.

If $T(m,m+j)$ has been reached and $M_m$ continues beyond $Z(m,j)$, on its leg-facing bank the old $G,F$ cells contribute $\alpha+\gamma$. Thus the next tile there shows $\beta$ and uses $a$ or $c$ on the column. Its other side is along the whole chord of length $ma$ to the leg. The chain on that chord starts with this tile and ends at the exterior leg, so is pure $a$. Thus the new tile is a standard $G$ with $c$ on the column. The same propagation along the chord gives $T(m,m+j+1)$. This proves properties 1 and 2. Boundedness gives an endpoint
$$
X=mu+nv,\qquad 1\le n\le 2f-m.
$$

After property 3 has been proved below, at $V_m$ the first $G$ and the existing $\gamma$ and straight sector leave $\alpha$ on the other bank of $M_m$. By property 3 that tile uses $c$ there, so it is $F(m,0)$. This supplies $T(m+1,m+1)$ and advances the $u$-chain by one.

## 5. No $b$ on the other bank

Suppose a $b$ occurs on the bank of $M_m$ away from the leg. Read this bank from $V_m$ to $X$. Its first tile shows $\alpha$. Let $A,B,C$ denote the counts of the three lengths. By reduction modulo $f$, $B\ge f$. Removing all $C$ edges and applying the short-$c$ rule gives
$$
C\le n-f\le f-m<f.
$$

The following possibilities at $X$ come from the chord of length $ma$ to $Y=(m+n)v$ on the leg. When $X$ lies on the base this chord is on the base, and the final tile necessarily shows $\beta$. Otherwise the last $G$ and $F$ at $X$ contribute $\alpha+\gamma$ on the leg-facing side.

* A terminal $\gamma$ or $\alpha$ on the other bank forbids straddling at $X$. In the first case $2\gamma>\pi$, and in the second case the residual after a straight sector would be $\beta-\alpha$, impossible. Consequently the opposite cover of $XY$ is pure $a$. At $X$ it cannot offer $\beta$ since that would emit a $c$ edge along the continuation of $M_m$. It has to offer $\gamma$. Thus a terminal $\gamma$ is impossible, as $3\gamma+\alpha$ exceeds the allowed coefficient of $\alpha$. For a terminal $\alpha$ the remaining sector is exactly $2\beta$.
* A terminal $\beta$ allows the same pure $a$ cover if the chord is unstraddled at $X$. Again its first tile must give $\gamma$, leaving just $\alpha+\beta$ after the terminal tile. If the chord is straddled at $X$ we keep that possibility for the run argument.

First dispense with $C=f-m$. This gives $n=2f-m$, so $X$ is on the base. Also $(n-C)c=fc=fb+ea$ implies $B=f$, $A=e$ by short-$a$ purity. If the word starts with all its $C$ edges in a $C_1$ run, its remaining suffix contains only $a,b$ edges and ends with $\beta$. From $X$ the first $B$ must come immediately after $A_1^j$ for $1\le j\le e$, impossible by the local beta-corner rule on this leg-parallel segment. Thus any initial $C_1$ run has length $k<f-m$.

Consider a run of $C_1$ whose first $b$ edge has the left straddles required by Section 2. It cannot be terminal. Indeed the slant of its last tile continues $YX$ along the same line through $X$. On the base this is the exterior case of Section 2. Off the base the run has length $k\le C\le n-f<f-m$. If $X$ is straddled on that line, apply the extension with the $m$ preceding $a$ edges. Otherwise the down cell would have angle $\gamma$ at $X$, impossible in the residual $\alpha+\beta$. For a nonterminal maximal run the down cell is forced and the next tile starts with $\alpha$, necessarily $B_1$.

This applies to the initial $C_1$ run if present. Its left straddles are supplied by the existing chain from $O$ through $V_m$ continuing along the same ray with the new $b$ steps. Its total relevant length in steps is $m+k<f$. Thus the word contains a tile ending in $\gamma$, either the very first $B_1$ or the $B_1$ after the initial run.

Take the last tile ending in $\gamma$. It is not terminal and cannot be followed by another tile starting with $\gamma$, so the next tile must be $C_1$ or $C_2$. For $C_1$, the $\gamma,\alpha$ pair leaves $\beta$ across its $b$ edge, providing a non-$b$ start. The run argument forces a later $B_1$, impossible.

It remains to consider a maximal $C_2$ run after this last $\gamma$. If the tile immediately across the $b$ edge at the far end of that run has $\beta$ there, reverse the run and apply Section 2. Its first $b$ has a non-$b$ start opposite, so the down cell at the opposite end of the reversed run is forced and would place $\gamma$ beside the original $\gamma$ in one half-plane. This is impossible.

A terminal $C_2$ indeed has such a $\beta$ neighbor by the residual $2\beta$ calculated above. For a following tile starting with $\gamma$, the junction of $\alpha,\gamma$ again leaves $\beta$. The only remaining possibility after the $C_2$ run is $C_1$. The two endpoint $\alpha$ angles leave $\alpha+2\beta$, necessarily one $\alpha$ and two $\beta$ tiles. Thus at least one of the two $b$ edges has a $\beta$ neighbor. For the left one the reversed argument applies, for the right one the forward argument forces a later $B_1$. Both are impossible.

This proves property 3 and closes the induction. The region $T(f,f)$ is exactly the claimed standard corner. $\square$
