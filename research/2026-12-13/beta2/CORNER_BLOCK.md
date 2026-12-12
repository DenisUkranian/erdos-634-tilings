# A forced triangle of scale f in every scale-two tiling

Use the [apex notation](APEX.md) with $f/3<e<f$ coprime. Put $a=ef$, $b=f^2-e^2$, $c=f^2$, $P=3f^2-e^2$. The target has apex $O=0$, feet $D=2fcL$ and $E=2fcK$ and base length $2eP$. Orient it so the central apex tile uses $cR,bS$.

**Theorem.** The tiling contains a standard triangular grid of $f^2$ tiles
$$
\mathcal K(T)=\operatorname{conv}\{T,T+fcL,T+fbR\}.
$$
It is in one of the following positions.

* **At the apex**, $T=O$. The entire leg $OD$ has no $b$ edges.
* **Along the leg**, $T=(fc-ja)L$ for an integer $0\le j\le e$. In addition to $\mathcal K(T)$ the tiling contains the standard $j$ by $e$ parallelogram of $2ej$ tiles between its horizontal side and the base. For $j=0$ this parallelogram is empty.

The second alternative, with the appropriate choice of inner ray, also holds on **any** leg beginning at the apex with a $b$ edge. No matching of subdivision points is assumed.

## Proof

A tile at the apex has angle $\alpha$ and its incident lengths are $b,c$. If the first tile on $OD$ uses $cL$, [the apex theorem](APEX.md) gives the first alternative. Now take a leg starting with $bL$, with the adjoining ray denoted by $R$. The proof for this case uses only the outer tile, independently of the hand of the central tile.

By [Bonfioli's corner-run proposition](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/paper/erdos634_primes_and_N200_v1.tex#L1336-L1349) the leg has $f$ consecutive identically oriented $c$ edges. Its exceptional alternative starts with $c$. The $b$ count is a positive multiple of $f$ by reduction modulo $f$. After removing $fb+fc$ from $2fc$, the remainder $ea$ has only the pure $a$ representation. Thus the leg has exactly $f$ edges $b$, $e$ edges $a$ and $f$ edges $c$, the latter in a single run.

Read the leg from the foot. Before reaching the $c$ run no $b$ can occur. The first such $b$ would start at the foot or follow at most $e$ edges $a$, contradicting the angle at the foot or the [short initial run lemma](SEAM.md). These initial $j$ edges are all $A_1$ and the next tile starts with $\beta$, including when $j=0$. Thus in the direction **from the apex** the word is
$$
V\, C_1^f A_2^j
$$
where $V$ consists of $f$ copies of $B_1$ and $e-j$ copies of $A_1$ in some order, beginning with $B_1$. The first tile has its $\alpha$ at $O$ and ends with $\gamma$. Each subsequent tile of $V$ also ends with $\gamma$, since two such angles cannot meet in a half-plane. The start of the $c$ run is therefore $T=(fc-ja)L$.

Set $p=cL$, $q=bR$ and write $(i,t)=T+ip+tq$. The top row of up cells in [the local run lemma](APEX.md#2-a-local-run-lemma-with-either-bank-internal) is given for $i=0,\ldots,f-1$. At $T$ the preceding $\gamma$ and the new $\alpha$ leave $\beta$ across the $q$ ray. Thus the opposite bank begins with a non-$b$. Every supplied left chain of $t<f$ steps $q$ has its endpoint straddled, by purity of $tb$.

The end of the row is $J=(f,0)$. When $j=0$ the slant from $J$ to $(f-1,1)$ is on the base. When $j>0$, the [corner strip theorem](CORNER.md) from the foot applies because $j\le e<f$. It gives the full $j$ by $e$ parallelogram, since the first $j$ edges $a$ switch to $c$. Its side opposite the base, from $J$ to $(0,f)$, has $e$ whole $c$ edges of total length $ec=fa$. In particular each point $(f-t,t)$ for $0<t<f$ lies strictly inside one of these edges, as $ta/c=te/f$ is nonintegral.

Now shorten the row as in the run lemma. At height $t$ its width is $f-t$. The down cells at the internal junctions are forced by the rule on prefixes of lengths $1,\ldots,f-t-1$, using only the left straddles with indices at most $f-1$. For $f-t>1$ their upper edges give a segment of length $(f-t-1)c$. Its left end is clamped by the left straddle. The right end lies on the base or is straddled along the slant by the strip just proved. Its opposite cover therefore has no $b$ by short-$c$ arithmetic. The first angle is $\alpha$ by the old $\gamma,\beta$ and the left straight sector. This forces $C_1$, and the down-cell rule on the shorter prefixes forces the next $\alpha$ and hence $C_1$ successively across the row. Repeating down to width one gives every cell of the standard triangle. No purity assertion for $fb$ or $fa$ was needed.

## Exact reduction to smaller polygons

Let $u=(bR-cL)/a$ be the unit direction along the base from $D$ to $E$. In the apex case remove $\mathcal K(O)$. In the shifted case put $J=T+fcL$, $X=T+fbR$ and $U=D+fa\,u$. Remove $\mathcal K(T)$ and the parallelogram $JXUD$. The remaining closed polygons, in cyclic order, are

| Case | Vertices | Tiles left |
| --- | --- | ---: |
| Apex | $fcL,D,E,O,fbR$ | $4P-f^2$ |
| Shift $j$ | $O,T,X,U,E$ | $4P-f^2-2ej$ |

For $j=0$ suppress the repeated vertex $X=U$. Existence for $T_2$ is equivalent to existence for **at least one** of these polygons using the original tile. Necessity follows from the theorem. For sufficiency put back the standard grid, and in the shifted case also the standard strip. They fit because $X-J=fa\,u$, $D-J=jaL$ and the angle between $-L$ and $u$ is $\beta$. All vertices of the removed pieces lie in the target by convexity and the displayed lengths. Subdivisions on either side of a restored seam may differ.

For $f-e\ge2$ this reduction alone leaves open whether the smaller polygons admit a tiling in the remaining band.

## A mandatory individual block in the shifted case

The shifted case forces the entire segment $TX$ to be one block, with bank inventories
$$
(0,f,0)\quad\text{and}\quad (d+hf,0,d-he),
\qquad d=f-e,\quad 0\le h\le\lfloor d/e\rfloor.
$$
In particular $h$ is zero or one throughout the band and is zero for $2e>f$. Here we take the bank containing $a,c$ first for the sign of $h$.

In fact the bank opposite the grid starts at $T$ with a $\beta$ corner, hence a non-$b$ edge. As before there are no common endpoints at the intermediate $b$ steps. For $j=0$ the base stops the other bank at $X$. For $j>0$ the angle at $X$ already occupied by the grid and the strip is $\gamma+\beta$. A straddle along $TX$ would leave precisely $\alpha$ next to $XU$. But then the opposite cover of $XU$ would be clamped at $X$ by this straddle and at $U$ by the base. Its length $ja$, $j<f$, would force pure $a$, incompatible with $\alpha$. Thus $X$ always stops the opposite bank of $TX$.

In the resulting whole cover of $fb$, the $b$ count is a multiple of $f$ and a non-$b$ is present. This leaves no $b$. Now $fb=d(a+c)$ gives the stated counts. With no interior common endpoint the block contains exactly $f+2d+hd-2$ interior T-junctions.
