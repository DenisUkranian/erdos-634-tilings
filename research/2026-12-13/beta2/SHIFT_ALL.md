# No shifted leg when $2e>f$

Use [APEX](APEX.md), [MIRROR_FULL](MIRROR_FULL.md), [BAND](BAND.md), [CORNER](CORNER.md), [CORNER_BLOCK](CORNER_BLOCK.md) and [SEAM](SEAM.md). Assume $e,f$ coprime with $f/2<e<f$. Put $d=f-e$. All arguments concern actual tile edges and allow T-junctions.

**Claim.** In a tiling of the scale-two triangle neither exterior leg starts with $b$. Consequently both leg words start with $C_1^f$ and contain no $b$. There is no height restriction.

Suppose a leg starts with $b$. Write $O=0$ for the apex, $L$ for the unit leg direction, $R$ for the adjoining inner ray, and $D=2fcL$ for the foot. By MIRROR_FULL and CORNER_BLOCK this leg has word
$$
 B_1^f A_1^{e-j} C_1^f A_2^j,\qquad 0\le j\le e .
$$
Put
$$
 T=(fc-ja)L,\quad Y=T+fbR,\quad U=Y+jaL,
 \qquad V=(cR-bL)/a,\quad u=(bR-cL)/a .
$$
Here $V,u$ are unit directions, $\angle(R,V)=\beta$, and $U=D+fa\,u$ is on the base. The shifted grid and, if $j>0$, the strip up to the base are given by CORNER_BLOCK. Read the other bank of $TY$ from $T$, calling it $W$. This word has $d$ copies each of $a,c$ and no $b$. It begins with angle $\beta$, and every internal subdivision point of $W$ is straddled along $R$ on the grid side.

## 1. The word under an initial mismatch

Use $R$ horizontally and $V$ vertically. On a series of $A_1$ or $C_2$ the respective steps are $(aR,cV)$ or $(cR,aV)$. First suppose the transverse side of the first tile faces an edge of a different length starting there. This holds when $j<e$ since the last $A_1$ before $T$ gives a $b$ along $V$. When $j=e$, the last $B_1$ before $T$ gives an $a$ along $V$, so only an initial $C_2$ requires separate treatment.

Under this mismatch, every supplied transverse chain through $d$ steps has its endpoint straddled, by purity of $na$ and $nc$ for $1\le n\le d<e<f$. The local down-cell rule of CORNER Section 2 applies to each prefix of the initial homogeneous series terminating strictly before $Y$. At each shortening the straddled left line blocks transverse straddles and cuts out the same $\beta$ sector as the exterior in that rule. Only heights up to the tested width are needed.

For clarity, no separate containment hypothesis is needed in this use of CORNER. The diagonals here have directions $-L$ or $R-L$ and are internal, as are all horizontal walls parallel to $R$. The former diagonal direction cannot lie on the exterior leg since its initial point has strictly positive displacement along $R$ or $V$ from $T$. The latter direction is not parallel to any side of the target by the angle identities and irrationality. If an endpoint meets the exterior, a transverse straddle there is already impossible. The shortening uses only actual edges built from preceding cells.

The rule forces the next letter to start with $\beta$, hence $A_1$ or $C_2$. At a switch the preceding down cell supplies the preceding transverse length opposite the new one. These two lengths are $a,c$ in either order, giving a fresh mismatch. Thus the word is on $A_1,C_2$, with standard down cells at internal junctions. The argument works as well from any later position of $W$ with the same mismatch.

## 2. A decreasing sequence of terminal widths

Let $j=e$ and suppose $W$ starts with $C_2$. We show that each letter of its first $C_2$ run has its standard down cell, including the one before the first change. This obtains the mismatch required by Section 1.

Use the coordinates
$$
 (i,r)=i p+r q,\qquad p=bL,\qquad q=cR,\qquad T=(f,0).
$$
Write $F(i,r)$ for the triangle with vertices $(i,r),(i+1,r),(i,r+1)$, with angles $\alpha,\gamma,\beta$ respectively. Its complementary triangle $G(i,r)$ has angles $\beta,\gamma,\alpha$ at $(i+1,r),(i,r+1),(i+1,r+1)$ respectively. Since $q-p=aV$, a letter $C_2$ of $W$ from $(f,r)$ is exactly $G(f-1,r)$, and its standard down cell in the coordinates of Section 1 is $F(f-1,r+1)$.

At level $r$, suppose we have $k$ consecutive cells $F(i,r)$ ending with $i=f-1$. Their initial transverse $q$ side has one of the following supports.

* For $k=f$ the left column along $R$ from $O$ is supplied through this cell. It has the continuing wall of MIRROR_FULL Section 4 through the needed indices $r+1\le d<f$. This holds for either exterior leg. The opposite initial bank either gives a reflected pair with two-bank continuation, or starts with $b$ and gives the short-$c$ straddles.
* For $k<f$ some earlier level $r_0\le r$ on this same column starts with $a$ against the first $q$ step. All intervening first-column $q$ steps are supplied. Hence the endpoint of this step is straddled since $r+1-r_0\le d<e$.

Initially $r=0,k=f$ by the leg word. The half-plane below the row is exterior for $r=0$ and filled by the previous cells at each positive level. After level $d$ no further support is needed. Suppose the next $C_2$ of $W$ is given, so that $G(f-1,r)$ is present. Take the longest nonempty terminal suffix of these $k$ cells whose $G$ cells are present, of width $w$.

If $w<k$, at $(f-w,r)$ the two consecutive $F$ cells have angles $\gamma,\alpha$ in the same half-plane. The remaining $\beta$ is one tile. Putting $a$ on the preceding slant would give the missing preceding $G$. Hence this tile has $c$ along that slant and $a$ opposite the $q$ edge of the first cell of the suffix. This supplies the second support above with $r_0=r$. When $w=k$ simply retain the existing support.

The tops of the $w$ cells $G$ give a wall of length $wb$ ending at $(f,r+1)$. Its left end is clamped by the support just checked. Its right end is clamped by the grid-side straddle along $R$ since $(r+1)c\le dc<fb$. On the upper bank its initial angle is $\alpha$, from the preceding $\beta,\gamma$ and the left wall. If $w<f$ its cover is pure $b$.

If $w=f$, a whole cover of $fb$ is either pure $b$ or contains $d$ copies each of $a,c$ and no $b$, by the same arithmetic as for $W$. The mixed cover is impossible by the first mixed row argument of BOTH_C, repeated here to emphasize that no height bound is needed. This cover must begin with $C_1$ and its maximal initial run has width at most $d$ and ends internally. On the opposite $R$ bank, if the reflected $c$ row continues up to $(0,r+1)$, the opposite next tile starts with $\alpha$ by two-bank continuation. Thus the initial $bR$ of this run has elementary support. Otherwise a first $B_1$ starts at some $(0,i)$ with $0\le i<r+1$. The $B_1$ case of BAND Section 3, with bridge width $r+1-i\le d<e$ and new depth $d$, supplies the start. In both cases the run lemma forces a matching terminal slant and hence a next $\alpha$ start, impossible by maximality since no $b$ is present.

Thus the cover is pure $b$. It starts with $B_1$ and consists entirely of $B_1$ since two $\gamma$ angles cannot meet on one bank. These are precisely the next $w$ cells $F(i,r+1)$ ending with $i=f-1$. Their starting column has the support just described, with the new column step supplied. The last cell is the required standard down cell of the $C_2$ in $W$, so the following letter starts with $\beta$. Continue until the first change, which must occur since there are $d$ copies of $a$ in $W$. The first $A_1$ then has its $cV$ opposed by $aV$, as required.

In all cases $W$ now consists of $A_1,C_2$ with a standard down cell before each switch.

## 3. The base seam and final letter

If $j=0$, the available sector at $Y=U$ is $\pi-\gamma=\alpha+\beta$. A final $A_1$ cannot fit. A final $C_2$ leaves a $\beta$ neighbor across its transverse $b$. Read the terminal $C_2$ run backwards. By APEX the reversed $C_1$ run must have its matching terminal slant. This is impossible since the preceding letter of $W$ is $A_1$ and its $\gamma$ leaves just $\alpha$ beside the terminal $\beta$ of the reversed run.

Suppose $j>0$. The remaining polygon has angle $\pi+\alpha=2\gamma$ at $Y$ and angle $\beta$ at $U$. If the bank of $UY$ towards that polygon overruns $Y$, the remaining angle $\alpha$ forces a terminal $C_2$ in $W$ with $b$ extending the line of $UY$ along $-L$. Every supplied chain of $t$ such steps on this extension, $1\le t<f$, ends at a straddle. Otherwise there would be an opposite whole cover from $U$ of length $ja+tb$. The $b$ count is $t$ modulo $f$, and removing $t$ such edges leaves the pure length $ja$. The first $b$ after at most $j\le e$ copies of $a$ contradicts SEAM at distance $fa$ from the foot.

These straddles give the full APEX rule for the reversed $C_2$ run, of width at most $d$, again impossible beside the preceding $A_1$. Thus the seam is clamped. Its length $ja$ now gives $A_1^j$ from $U$, since the initial angle is $\beta$ and two $\gamma$ angles cannot meet on a straight bank.

If $W$ still ended with $C_2$, the $\gamma$ of this seam and the $\alpha$ of the last $C_2$ would leave $\alpha+\beta$. Its transverse $b$ has an $\alpha$ or $\beta$ neighbor, so the reversed run has the matching-slant rule by MIRROR or APEX, as $d<e$. Again the preceding $A_1$ makes either match impossible.

## 4. Simultaneous shortening

Thus $W$ ends with a maximal $A_1^m$, $1\le m\le d<e$, beginning at $P=Y-maR$. Its first $cV$ has the $aV$ of the preceding $C_2$ down cell opposite it. Every supplied chain of $t$ steps $cV$ from $P$, $1\le t\le m$, has its last point straddled. There are two rows of $A_1$ with widths $m,j$ from $P,U$ ending at $Y$. Their steps are respectively
$$
 (p,q)=(aR,cV),\qquad (p',q')=(-aL,cu).
$$
Both final slants have displacement $v=q-p=q'-p'=(bc/a)(R-L)$. Put $Y_i=Y+iv$.

At level $i$ the widths are $m-i,j-i$ and the common end is $Y_i$. All internal down cells follow by CORNER Section 2. For the first row the initial straddles are needed through height at most $m-1$, for the second the base provides the wall. Internal junctions on the current row have a filled lower bank. The tops of the internal down cells give two new walls ending at $Y_{i+1}$ whenever both new widths are positive. Their opposite endpoints are clamped respectively by a straddle at $P+(i+1)q$ and by the base at $U+(i+1)q'$. These walls, parallel to $R$ and $-L$, are internal. In particular the second stays at a positive offset from the outer leg.

At $Y_{i+1}$ the final up cells give two $\alpha$ angles and the last internal down cells give two $\beta$ angles. The residual sector has size $\pi+\alpha$. If one top wall is straddled there, only $\alpha$ remains beside the other wall. The latter is then clamped at both ends and has a pure $a$ cover, impossible at that angle. Therefore both covers are pure $a$. Each starts at $\beta$ against its own vertical wall, so each is entirely $A_1$ since two $\gamma$ angles cannot meet in a half-plane. This proves the next pair of rows.

At $i+1=\min(m,j)$ at least one wall disappears. If $m=j$, the point $Y_m=P+mq=U+jq'$ is simultaneously straddled along $V$ and on the exterior base, impossible. Otherwise one top wall survives, ending either at that straddle for $m<j$ or on the base for $j<m$. The surviving cover is clamped and pure $a$ and must again end with $\gamma$. But in the available half-plane the two $\alpha$ angles and the single surviving down cell's $\beta$ leave only $\alpha+\beta$. This is impossible. $\square$
