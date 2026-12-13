# An upper exclusion at scales at least two

Use the notation and local lemmas of [BAND](BAND.md). Let $0<e<f$ be coprime, $a=ef$, $b=f^2-e^2$, $c=f^2$. A tile has angles $\alpha,\beta,\gamma$ opposite $a,b,c$, with $3\alpha+2\beta=\pi$ and $\gamma=2\alpha+\beta$. Reflections and T-junctions are allowed.

**Theorem.** If $T_M(e,f)$ tiles at integer scale $M\ge2$, then
$$
 M(f^2-e^2)\ge f^2 .
$$
In particular at scale two, $2e^2\le f^2$ is necessary.

Suppose $Mb<f^2$. Then $2e^2>f^2$, so $2e>f$ and $\beta<\alpha$. For the latter, $2\cos\alpha=2-e^2/f^2<3/2<2\cos(\pi/5)$. The height calculation of [BAND, Section 4](BAND.md#4-the-walk-from-the-apex) allows fewer than $f$ steps from the apex. In fact $Mb/f$ cannot be integral, since then $f\mid M$ and $Mb\ge fb>f^2$.

We continue that walk through index $f-1$. At most one run can have width at least $e$. Such a run affects three arguments: the continuation of its two banks, the turn after it, and the use of its standard down cells at the following turn. The latter two are different because a turn lemma uses both a bridge and a supporting run.

## 1. Short runs and earlier turns

Let $A,B$ be unit vectors at angle $\alpha$, in either order. An up cell at $P$ has vertices $P,P+cA,P+bB$ with angles $\alpha,\beta,\gamma$. Its slant is the $a$ side. A standard down cell completes the parallelogram. Runs are consecutive up cells. We use the letters $A_i,B_i,C_i$ of [APEX](APEX.md) for the tiles on a line, distinguishing them from the directions $A,B$.

Use the separate allowances of [LONG_RUN, Section 1](LONG_RUN.md#1-separate-allowances): the admissible starts $(h,n)$ of BAND may have $h,n<f$. The run lemma holds up to width $\min(h,e)$, the strip lemma for width $m<e$ and $m+s\le h$, the turn lemma for bridge width $k<e$ with $n+k<f$ and, if needed, $m<e$, $m+h'\le h$. The proof uses $wc+lb$ only when $w<e,l<f$, and $jb$ with $j<f$. For $w<f$, removal of $l$ copies of $b$ shows that any whole cover of $wc+lb$ has inventory
$$
 (\#a,\#b,\#c)=(0,l,w)\quad\text{or}\quad(f,l,w-e).
$$
Indeed reduce the $b$ count modulo $f$, use short-$c$ arithmetic, and recall $2e>f$.

For the earlier part of the walk keep the following descriptions of an actual start. The cost is an upper bound on steps spent reaching it.

* An elementary start costs zero. The initial $bB$ lies on an exterior wall, has a non-$b$ start opposite, or has a reflected mate. Thus an $\alpha$ or $\beta$ neighbor suffices.
* A bridge from $D$ to $P=D+kcB$ on the bank facing $+A$ has $k$ whole $c$ steps and starts opposite a $B_1$ or $B_2$. In the $B_1$ case the cost is $k$. For $B_2$ require, as in BAND Section 3, a supporting run of width $m$ along $A$ facing $B$ ending at $D$, whose final standard down cell supplies that $B_2$. If its start costs $u$, the resulting cost is $u+m+k$.
* Each shift through a standard down cell to an up cell at $P+bB$ costs one more. A new elementary start at any stage resets the cost to zero.

Throughout Sections 1–3 the bounds on total costs and widths are at most $e$. In particular bridges used with a positive further width have $k<e$. At cost $u$ the BAND parameters $(f-1-u,u)$ are available. This follows inductively from the short turn lemma, with the supporting width subtracted from the available depth. A shift decreases that depth by one.

We need an additional elementary condition, used only in the early argument. One may prescribe straddles along $B$ at all supplied initial $b$ endpoints through depth $e$. Alternatively prescribe them through depth $l-1$, then require a second $\gamma$ at depth $l$ whenever an up cell reaches there. This second tile must lie in the half-plane across the transverse line from the up cell. Require its entire sector there to start at angular distance $\theta\in\{0,\alpha,\beta\}$ from $-B$, measured in that half-plane toward $+B$. It leaves an angle $\pi-\theta-\gamma$ equal to $\alpha+\beta,\beta$ or $\alpha$ adjacent to $+B$. Such a start costs zero, with parameters $(e,0)$: at the last step the two $\gamma$ angles exclude straddles, and a shift through the point gives an $\alpha$ or $\beta$ neighbor across the next $b$. The ordinary reflected pair corresponds to $\theta=0$.

A second permitted end to the prescribed straddles is a straddle at level $l$ on the line making angle $\alpha-\beta$ from $A$ toward $B$, again whenever the up cell is supplied. This direction is distinct from both the slant and the horizontal. It excludes both tested straddles and prevents any further shift, since the up, down and next up cells would fill the entire half-plane on their bank. This again gives $(e,0)$. In this early argument use the depth $e-u$ for starts of cost $u$ if the additional condition occurs in the description. The turn and shift inequalities still hold. No later long run uses this extra condition as a start.

## 2. An early conflict at the end of a strip

Consider an earlier run of width $m$ and cost $u$, with a standard final down cell at $D$, followed on its bank toward $-A$ by an initial block of $s$ letters $B_2$ along $B$, counting the standard down cell first. Write $G=D+sbB$. On the horizontal from $G$ along $-A$ facing $+B$, none of the following starts is possible if $u+m+s+v\le e$:

* $B_1$ with $v=0$.
* $C_1$ with an $\alpha$ or $\beta$ neighbor across its initial $b$, with $v=0$.
* $B_2$ supplied by the standard final down cell of a run along $-B$ facing $-A$ ending at $G$, with $v$ its cost plus width.

Induct on $u+m$. We record a consequence of the induction hypothesis at earlier bridges. Take a first common endpoint $E=P+jbB$ as in BAND Section 3 with bridge width $k$, choosing $u_0,m_0$ for its supporting cost and width, both zero for a $B_1$ bridge. Assume
$$
 u_0+m_0<u+m,\qquad u_0+m_0+k+j\le e.
$$
If the opposite word from the beginning of this bridge ends in $C_2^r$, its reverse along $-B$ facing $-A$ **cannot have an elementary start**, including the additional condition of Section 1. Indeed the preceding letter is $B_1$ or the end of an initial $B_2$ block by the word rules in BAND Section 3. More explicitly, $C_1$ forces the following start to be $\alpha$, and $B_2$ cannot follow $B_1$ or $C_2$, the latter by the forbidden $\beta$ neighbor in that section. The reversed run would have a matched terminal slant by the short run lemma. Its terminal $\beta$ with a preceding $B_1$ leaves only $\alpha$ there, impossible. At the end of an initial $B_2$ block of length $s_0\le j$, a standard match gives the third conflict with $v=r$. A reflection leaves $2\alpha$ between the $B_2$'s $\alpha$ and the reflected $\beta$. These two $\alpha$ sectors give the first or second conflict. The induction hypothesis excludes them since $r\le k$.

Now use the strip proof in BAND Section 2 through level $s$. The upper cover at the last level ends at $G$. Its unextended wall runs from $E$ to $G$ with width $w\le m<e$ in $c$ steps. The row below starts at cost $h\le u+s-1$. Indeed in following the terminal suffixes of standard down cells at each level, the whole-row shift adds one, while an internal suffix starts afresh with cost zero. After an internal reflection the next $b$ has an $\alpha$ neighbor. In particular any bridge still in this description came from the original cost $u$.

At the left endpoint $E$ the row below contributes $\gamma,\beta$. Along its initial transverse line we either have a wall, a straddle, a second $\gamma$ as in Section 1, or the first common endpoint of an earlier bridge. These alternatives follow by following the shifts since the last reset: the first alignment of a bridge, if crossed by a shift, resets the start by BAND Section 3. In the bridge case $u_0+m_0+k+j\le h+1\le u+s$ and $u_0+m_0\le u-1$, so the preceding consequence applies.

**Clamped left endpoint.** The horizontal cover is pure $c$, so only the second proposed conflict needs consideration. The reversed $C_1$ from $G$ has an elementary start, so the entire cover back to $E$ is $C_1$ by the short run lemma. At $E$ its terminal $\beta$ in addition to $\gamma,\beta$ cannot fit with a wall or straddle, since this would leave $\alpha-\beta$. Thus its slant must have a match. If there is a second $\gamma$ of Section 1 it is distinct from both the terminal $\beta$ and its match. Indeed in coordinates $+A=0,+B=\alpha$ the potential matching $\gamma$ spans $[\beta,\pi-\alpha]$, crossing the $+B$ ray since $\beta<\alpha$. The second $\gamma$ lies wholly on the other side of that ray, in $[\alpha,\pi+\alpha]$. The two $\gamma$ and two $\beta$ leave only $2\alpha$, impossible for a match.

At a first common endpoint, the opposite word ends in $C_1$ or $C_2$. A final $C_1$ gives another $\beta$ at $E$, leaving $4\alpha$, again impossible. A final $C_2$ gives $\alpha$ and leaves $3\alpha+\beta$. The horizontal reverse match uses $\gamma$ or $\beta$ and therefore leaves $\alpha$ or $3\alpha$ beside the $C_2$'s transverse $b$. This gives an elementary start on reversing that vertical $C_2$ run, already excluded.

**Horizontal overrun at the left.** Only a first common endpoint ending in $C_2^r$ can give this case by BAND. Reverse that run from $E$. Its initial transverse $b$ points toward $-A$. The segment $GE$ supplies it with a bridge of width $w$. For the proposed $B_1$ or $B_2$ conflict the starting cost is at most $w+v$. For the proposed $C_1$ conflict, read the cover from $G$ to the first $B_1$. Such a $B_1$ must intervene before reaching $E$: the first $C_1$ run has an elementary start and its matched slant forces the following start to be $\alpha$, while a full $w$ copies of $C_1$ would align at $E$. This shorter bridge costs at most $w$.

Thus the reversed $C_2^r$ run has a matching terminal slant, since $v+w+r\le e$. As above it follows an initial $B_2$ block of length $s_0\le j$ and gives a conflict there, now with cost plus width at most $v+w+r$ on the reversed side. The induction hypothesis applies since
$$
 u_0+m_0+s_0+v+w+r\le u+s+v+m\le e .
$$
This proves the conflict assertion.

**Consequence without induction restrictions.** At a first common endpoint of any bridge with $u_0+m_0+k+j\le e$, the reverse of a terminal $C_2^r$ has no elementary start. This follows from the same argument now using the proved assertion. In particular the old transverse $b$ can have no $\alpha$ or $\beta$ neighbor. If the endpoint is overrun horizontally, BAND supplies a first horizontal clamp $F=E-lbA$. For a bridge cost at most $u\le e$ in this early range, one has $1\le l\le u$ by the horizontal allowance, so both additional conditions of Section 1 can be tested at step $l$.

## 3. A reflected terminal slant supporting the next turn

We next supply the transposed rule needed for a mirror on the opposite bank of a turn. The shortening now decreases the width of the **previous** run. Directions in this section are named by their angles, taking reflected coordinates if necessary:
$$
 A=0,\qquad B=\alpha,\qquad C=2\alpha,\qquad D=3\alpha,\qquad W=\pi-\beta.
$$
Use these letters also as unit vectors. The identities are
$$
 aW=bB-cA=cD-bC.
$$
Here $D$ denotes a direction throughout, not a point. Let $H$ be a run along $A$ facing $B$, of width $m\ge1$ with a Section 1 start of cost $u$ using only ordinary conditions throughout the description. No additional elementary condition from Section 1 occurs in this section or in the applications of this section. Its terminal slant at $Y$ has a reflected match. Write
$$
 Y_j=Y+jbC,\qquad Z_j=Y_j+aW .
$$
The preceding up cell is based at $Y-cA$ and its reflected mate has vertices $Y,Z_0,Z_1$.

Suppose a row of $i$ cells along $bC$ facing $cD$ starts at $Y$, where $u+m+i\le e$ and $1\le i$. Its cells have vertices
$$
 Y_j,\quad Y_{j+1},\quad Z_{j+1}=Y_j+cD,\qquad 0\le j<i.
$$
Suppose the row lies on a straight segment with the other bank filled. We claim the last slant from $Y_i$ to $Z_i$ cannot have the diagonal obstruction. In this section a diagonal obstruction means every successive supplied step $aW$ from $Y_i$ has the far bank straddling its endpoint, through at least $m+i$ steps if supplied. This is the conclusion from a non-$a$ start since $m+i\le e<f$. The claim is proved by induction on $m$, with a subsidiary induction on $i$.

### The parallel column

At interior junctions of the row all earlier slants match by smaller $i$. Since the incoming cell has $\gamma$ there, its matching tile must have angle $\beta$ there on this bank. Thus all the triangles $Y_j,Z_j,Z_{j+1}$ for $0\le j<i$ are present, the first from $H$. They give $i$ edges $b$ on $Z_0Z_i$. At $Z_0$ the two $\gamma$ angles prevent an overrun. At $Z_i$ the prescribed straddle along $W$ prevents one along $C$. Hence the other bank of this column is pure $b$. It faces $D$, and read along $C$ it consists of some number $q$ of $B_2$ followed by $i-q$ letters $B_1$: a $B_1$ cannot be followed by a $B_2$ because of the two $\gamma$ angles.

Retain only the terminal suffix of $H$ after its last internal reflected match, if any. Earlier matches hold by the short run lemma. If this truncates $H$, the suffix has a fresh zero-cost start and we can use the smaller-$m$ assertion directly. So all earlier matches of $H$ are now standard.

### When $m\ge2$

At $Z_0$ the preceding standard down cell gives $\alpha$ beside the original two $\gamma$ angles. Thus the first opposite $b$ on $Z_0Z_i$ cannot have $\gamma$ since this would leave $\beta-\alpha$. Hence $q=0$ and the first $B_1$ has a $cD$ side at $Z_0$. Between this side and the direction $-A$ the remaining angle is $2\beta$. The top edges of the earlier down cells of $H$ give a horizontal segment of length $(m-1)c$ ending at $Z_0$. Its upper cover thus ends in a tile showing $\beta$. By Section 2, using any needed horizontal extension on the left, it has only $b,c$, so the final tile is a $C_1$. Its final run $H'$ has width $m'\le m-1$ and starting cost at most $u+1$, either by a shift or by an internal fresh start. The last slant of $H'$ must match, and the remaining $\beta$ shows this match is reflected. The $i$ consecutive $B_1$ just found on $Z_0Z_i$ are precisely the proposed row at this new terminal point. The obstruction at $Y_i$ passes to $Z_i$ since the first slant was supplied and $m'+i\le m+i-1$. This contradicts the smaller-$m$ assertion.

### When $m=1$

We inspect the start of $H$ by Section 2. A wall or straddle is impossible at $Z_0$ because of the two $\gamma$ angles. A mirror at the initial $b$ of $H$ would give a third $\gamma$ at $Z_0$, leaving only $\beta$, impossible for the first opposite $b$ of the parallel column. Thus the only possibility is a first common endpoint at $Z_0$ of an earlier bridge. Its opposite word along $B$ terminates in $C_2$ or $C_1$, and the word has at most $u$ copies of $c$. A final $C_2$ would supply $\alpha$, excluding an initial $\gamma$ on the parallel column as above. An initial $\alpha$ there would leave $2\beta$ beside that $C_2$'s transverse $b$, impossible by Section 2.

Thus there is a final $C_1$ run $J$ of width $r\le u$ along $B$ facing $C$ with terminal point $Z_0$. Its start is elementary with an $\alpha$ or $\beta$ neighbor across its $b$, by the word rules. In particular $r+i\le e$. The initial $B_2$ block of the parallel column, if nonempty, starts with the standard down cell of $J$: the angles at $Z_0$ are then exactly $2\gamma+\beta+\gamma=2\pi$, and its $a$ side matches the final slant of $J$.

We claim that at $Z_q$ there is a $C_1$ run along $B$ facing $C$, ending there with a matched final slant. For $q=0$ this is $J$ by the short run lemma. For $q>0$ the strip lemma of BAND at $J$ supplies a horizontal cover along $B$ ending at $Z_q$, pure $c$ since the start has allowance zero. At that point, if $q=i$ the sector from $W$ to $-B$ has size $\alpha+\beta$. If $q<i$ the next tile of the column starts with $\alpha$ and has side $cD$, leaving between $D$ and $-B$ a sector $\alpha+2\beta$. Thus a terminal $\alpha$ of the horizontal cover would have a $\beta$ neighbor across its $b$. But this is a forbidden $C_1$ conflict read backwards at the end of the $B_2$ block. Both $\alpha$ and $\beta$ neighbors are forbidden by Section 2, with $r+q\le e$. The left endpoint is clamped throughout this strip, since the original start is elementary with allowance zero, and shifts or suffix resets preserve this. Hence the cover ends with $\beta$. Its terminal $C_1$ run has cost at most $q$ and width at most $r$ by the same strip argument in Section 2. This proves the claim, since at $Z_q$ an overrun along its slant is prevented by the $W$ straddle if $q=i$ or by the column if $q<i$.

For $q=i$ this match is impossible in the sector $\alpha+\beta$ just described. For $q<i$ its match is reflected, and there is just one $\alpha$ sector between its reflected $\beta$ and the $cD$ of the next column tile. Thus opposite that $cD$ at $Z_q$ is a $b$ or a $c$ whose transverse $b$ is opposed by the $c$ of the reflected match. In the latter case the opposite $c$ bank along $D$ has the full APEX rule.

### Finishing the $B_1$ tail

Apply the transposed shortening of MIRROR_FULL Section 2 to the $t=i-q$ consecutive $B_1$ edges from $Z_q$ along $C$ facing $D$. The straddles along $W$ from $Z_i$ are inherited through at least $t$ steps. Here only the **far** bank of the transverse line along $D$ has a continuation rule, so we spell out why this suffices.

Whenever $l\le t$ successive transverse $cD$ edges of up cells are supplied from $Z_q$, at each internal junction the other bank continues with $C_1$ or turns to $b$, by APEX or the short-$c$ straddles. At their last endpoint this other bank therefore either straddles along $D$ or shows $\beta$. In the latter case a straddle along $W$ is impossible: the two $\beta$ angles would leave $3\alpha$ next to the far slant, contradicting its APEX match. Also, if a down cell is present at this endpoint on the near bank, it gives $\gamma$ beside the near $\beta$. The two $\beta$ angles and this $\gamma$ prevent any straddle. With the far slant match the remaining fan is made entirely of $\alpha$ angles, and the near side up to the forward $D$ ray has exactly $\alpha$ left. This supplies the same clamp and initial $\alpha$ as a continuing wall.

Thus at every shortening stage a width-one obstruction contradicts exclusion of the $W$ straddle. For a larger width the shorter prefixes force standard down cells by induction, since two $\gamma$ angles cannot fit in one half-plane. The top $b$ segment is clamped at its left by the preceding paragraph and at its right by the diagonal straddle. Its pure $b$ cover starts with $\alpha$ and is all $B_1$ by the same shorter-prefix argument. This gives the shorter obstructed row, as in MIRROR_FULL. The contradiction proves the claim in all cases.


## 4. Support needed for mirror starts

The reflected-run lemma of [MIRROR_FULL](MIRROR_FULL.md) works at total width $N<f$ if the transposed rule at the original mirror is available through
$$
 d_*=\max(0,N-e).
$$
Indeed at a row of width $k\le e$ its current reflected start suffices by the short run lemma, regardless of the earlier rows. At a row of width $k>e$ the transposed rule in MIRROR_FULL Section 3 is used at index $i=N-k+1\le N-e$. In an internal reset after a reflected slant, the actual suffix wall supplies its own support as in that proof. Equivalently, through the smaller depth $d_*<e$ each bank of a reflected $c$ pair needs only the short matching property, which gives two-bank continuation. A shorter prefix always requires weakly less support.

Here are the cases we need. A mirror across the initial $b$ of a run has a $c$ side on the next ray beyond the $b$.

* If this $c$ lies on an exterior wall or has a $b$ opposite, the transposed rule follows from MIRROR_FULL. If opposed by an $\alpha$ tile with $c$ there, the mirror itself has the short rule since its $b$ is reflected. It suffices that the opposing tile's $b$ has an $\alpha$ or $\beta$ neighbor, for then both banks have the short rule through $d_*$.
* At a turn with paired $c$ runs to the junction, the opposite bank of the old run has an $\alpha$ continuation. If this gives a mirror across the new $b$, a previous standard down cell puts $b$ opposite the mirror's $c$. A reflected match instead gives three $\alpha$ angles on that bank. The mirror is first. If the second puts $c$ opposite the mirror's $c$, the third supplies an $\alpha$ neighbor across the second tile's $b$. This gives the preceding test. The same argument applies after a shift at a bridge alignment with a terminal $C_1$ on the opposite vertical word: its match is standard or reflected.
* At an internal reflected slant match of a run continuing straight, there are again three $\alpha$ angles. If the first up cell of the suffix has a mirror across its $b$, the mirror occupies the middle sector. If the third puts $c$ opposite the mirror's $c$, the third tile's $b$ is opposed by the $c$ of the reflected slant match. Again the first test applies. At the apex itself, MIRROR_FULL Section 4 covers both banks.

One mirror needs Section 3. At a turn following a run $H$ ending with a reflected slant match, use directions $A,B,C,D$ of Section 3. Suppose the turn uses $bA,cB$, and the opposite tile across $cB$ also puts $c$ there. It uses $bC$. If that $b$ is mirrored, its mate has $cD$, touching the $\beta$ of the reflected slant match. For this opposite run of width $N$ after $v$ steps, we have $u+m\le v$ for the preceding $H$ and $v+N\le f-1$. For every required transposed index $1\le i\le N-e$,
$$
 u+m+i\le f-1-e\le e .
$$
The $i$ cells of the transposed row of Section 3 are exactly the $i$ consecutive mirrors supplied in the hypothesis of MIRROR_FULL Section 3. The conclusion of Section 3 here gives the transposed rule, so the opposite run has the full matching property. The previous run $H$ uses only ordinary conditions since all earlier turns are short.

## 5. Long horizontal covers

The following argument excludes both a diagonal obstruction in the first long run and a failure when that run supplies a strip at a later turn.

### Left endpoint

Suppose a run starts after $u$ steps, all previous runs being shorter than $e$. Its start is as in Section 1 with ordinary conditions. Consider the top edges of a consecutive suffix of standard down cells, giving a horizontal segment of width $w$ in $c$ steps starting at $E$. At level $j\ge1$ the row immediately below has undergone $j-1$ shifts, possibly interspersed with resets to shorter suffixes. We work with
$$
 u+j\le f-1-e\qquad\text{when } w\ge e .
$$
At such levels any surviving bridge has supporting cost $u_0$, width $m_0$, length $k$, with $u_0+m_0+k\le u$. Its first common endpoint on the transverse line at height $j$ therefore satisfies the bound of Section 2. After a reset no new bridge occurs in this process.

Assume the opposite horizontal bank is clamped on the right. Extend left, if needed, to the first clamp $F=E-lbA$ as in BAND, where $l\le u$. Take $F=E$ for $l=0$. A first $b$ on the upper cover is impossible by minimality if $l>0$ and by arithmetic if $l=0$. The remaining possibilities at the left end have these properties:

1. The first letter cannot show $\gamma$.
2. If the first letter is $C_2$, its reversed run cannot have a standard final down cell at $F$. Its terminal slant there is clamped.
3. If the first letter is $C_1$, the run has a short admissible start. At a first common endpoint with $l=0$ the start is elementary with the mirror support of Section 4 if mirrored.

Here is a verification in each case.

**Horizontal overrun.** The vertical opposite word ends in $C_2$. At $F$ no second $\gamma$ with the angles allowed in Section 1 can occur, since this would give the reversed vertical $C_2$ run an elementary start, contrary to Section 2. In coordinates $+A=0,+B=\alpha$ the forbidden extra $\gamma$ at $F$ can start at $0,\alpha$ or $\beta$ on the upper bank, since the transverse ray for the reversed vertical run is $-A$ and its reverse is $+A$. These are precisely a first $\gamma$, a $\gamma$ neighbor across the first $b$ of $C_1$, and a standard reversed down cell of the first $C_2$. A straddle along the latter's slant at $F$ would have direction $\beta$ relative to $+A$. In coordinates of the reversed vertical run, whose axes are $-B,-A$, this line has direction $\alpha-\beta$ from its first axis toward its second. It gives the other forbidden elementary condition of Section 1. Thus the slant is clamped. All these uses have $l\le u\le e$. The $C_1$ case needs only the short start here, since $l>0$ forbids an entire upper cover of $C_1$.

**Clamped with a terminal $C_2$ opposite.** This $C_2$ contributes $\alpha$ at $E$ in addition to the lower up and down cells' $\gamma,\beta$. By Section 2 its transverse $b$ has no $\alpha$ or $\beta$ neighbor. It therefore has a $\gamma$ neighbor, leaving $\alpha+\beta$ on the upper bank. A first $\gamma$ or $C_2$ followed by its reversed standard match cannot fit. A first $C_1$ leaves a $\beta$ neighbor at its $b$.

**Clamped with a terminal $C_1$ opposite.** The known $\gamma,\beta,\beta$ exclude any straddle, since one would leave $\alpha-\beta$. Thus this vertical $C_1$ has its slant matched by the short rule. A first $\gamma$ on the horizontal cover would leave only $2\alpha$ beside that slant. A first $C_2$ with its reversed standard match would leave $2\alpha-\beta$. Both are impossible. A first $C_1$ has the elementary start described in Section 4.

**Remaining starts.** A wall or transverse straddle leaves just $\alpha$ at the start of the upper cover. For an initial reflected pair or a sequence of vertical shifts preserving that pair, use the transposed rule of Section 4. The two $\gamma$ angles and the lower down cell's $\beta$ leave $\gamma$. An initial $\gamma$ would use $a$ on the horizontal and place $b$ against the previous mirror slant. An initial $\beta$ would leave $2\alpha$ beside it. Both are impossible by the transposed rule. An initial $C_1$ either has a non-$b$ opponent across its first $b$ or continues the mirror sequence. Here the required transposed depth is at most $j\le f-1-u-e$. After a reset at level $p$, use the remaining width budget $f-1-u-p$ and depth $j-p$ instead. Thus Section 4 applies to all originally supported or reset mirrors.

### The first $A_2$ or $B_2$

A mixed cover has $f$ copies of $a$, $w-e<e$ copies of $c$, and $l$ copies of $b$. It cannot contain $A_2$ or $B_2$. Indeed before the first such letter every maximal $C_1$ run is short with an admissible start by the preceding left-end test or by the gaps $\alpha+2\beta,\beta$ at an internal start. Its matched slant forces the next letter to start with $\alpha$. A preceding $A_1$ or $B_1$ would put two $\gamma$ angles together. A preceding $C_2$ has a $\beta$ neighbor across the transverse $b$ at its end. Thus [APEX, Section 2](APEX.md#2-a-local-run-lemma-with-either-bank-internal) forces a standard down cell on reversing this $C_2$ run, also when it starts at $F$ since its slant there is clamped. This was excluded at $F$. At an internal start the resulting $\gamma$ beside the initial $\beta$ would require the previous letter to end with $\alpha$, impossible among $A_1,B_1,C_1$. The first letter itself cannot have $\gamma$ by the left-end test.

Consequently a mixed cover ending with angle $\beta$ has a final $C_1$ run of width less than $e$, starting internally. An unmixed cover ending with $\beta$ also ends in $C_1$. If its final run is internal and has width at least $e$, the same first-letter argument applies to the prefix preceding it, since fewer than $e$ copies of $c$ remain for the prefix. There is no $B_2$ there. A preceding $B_1$ gives a $\beta$ neighbor across the new $b$. After $C_2$, the gap is $\alpha+2\beta$. If the new $b$ had an $\alpha$ neighbor, the old $b$ would have a $\beta$ neighbor, already excluded by the reversed down-cell argument. Thus a long internal suffix always has a non-$b$ opponent across its first $b$.

If the entire cover is $C_1$, then $l=0$. The same vertical scan continues, with the elementary resets at alignments already verified above.

## 6. The first long run and its strip

**Run.** The bank followed in the first long run has the matching property through every width $N$ with $u+N\le f-1$. Use the diagonal obstruction of BAND Section 1. Induct on width. A reflected internal match at an earlier junction gives an elementary suffix with the support of Section 4. That shorter suffix inherits the obstruction, which is impossible by MIRROR_FULL or APEX. Otherwise all internal down cells are standard, and their tops form the next horizontal wall. At the diagonally straddled right endpoint the old $\gamma$ and down cell's $\alpha$ leave $\beta$. After $j$ shortenings the width is $w=N-j$ as long as whole rows persist. If $w\ge e$, Section 5 applies since $u+j\le f-1-e$. An internal terminal $C_1$ suffix inherits the diagonal obstruction, impossible by the short run lemma or the non-$b$ rule proved there. The only remaining possibility is a whole $C_1$ row. Continue with that row, using the same argument for its shorter prefixes. Formally this is induction on the current width with all admissible earlier shifts included, keeping the bound $u+j+w\le f-1$. For width at most $e$ the available depth $f-1-u-j\ge w$ suffices for the short lemma. This proves the assertion. The opposite bank has a $b$ start or the matching property by Section 4, so two-bank continuation holds at every available step.

**Strip.** Suppose the run has width $m$, ends with a standard down cell and supports an initial $B_2$ block of length $s$ at a subsequent short bridge, with $u+m+s\le f-1$. We need only that a clamped upper cover at $D_s$ starts with a non-$b$ edge and contains at most $u$ copies of $b$.

Follow the strip proof of BAND Section 2. At each level $j<s$ the next $B_2$ forces an upper cover ending in $\beta$. Its width $w$ is at most $m$, so if $w\ge e$ then $u+j\le f-1-e$. Section 5 gives a terminal $C_1$ run. An internal one has a short start or the full non-$b$ rule. A whole one continues the same vertical scan. If $w<e$, BAND already gives the terminal $C_1$ run and a sufficient start, and later widths cannot increase. In every case the run argument just proved gives the required internal matches, since $u+j+w\le f-1$. Take the last suffix with standard down cells as usual. This propagates the strip to $j=s$. There the clamped upper cover has exactly $l\le u$ copies of $b$ by the inventory of Section 1, and starts with a non-$b$ edge by minimality of the extension.

For a short bridge with this long support, the last part of BAND Section 3 uses only this weaker conclusion. A final horizontal $B_1$ always has a preceding edge, whose angle is one of $\alpha,\beta,\gamma$ even when that edge has length $a$. The successive parallel covers have width at most the short bridge length and so are pure $c$. Thus the two-strip contradiction and the turn lemma remain valid.

## 7. The turn after the long run

Only a bridge of length $k\ge e$ needs [LONG_TURN](LONG_TURN.md). Its supporting run, if present, is short, and we can take the required depths at most $e$ since the steps outside the bridge are fewer than $e$. For a first alignment at level $j$ we have $u_0+m_0+k+j\le f-1$ with supporting cost and width $u_0,m_0$ as before. The mixed opposite word is handled by LONG_TURN Sections 1–4.

In the word with no $a$, take the first potentially exceptional $C_1$ run of width $N>e$ with a mirror across its initial $b$. By LONG_TURN Section 5 this follows $s$ initial $B_2$ edges. There is a final horizontal run $H$ of the supporting strip with a reflected terminal match at that point. Its cost plus width is at most $u_0+m_0+s$, since each whole shift adds one and each internal suffix resets to zero. The two $\beta$ angles of that reflected slant, then the mirror and the long $C_1$, are exactly the configuration of Section 4. At each transposed index $i\le N-e$,
$$
 u_0+m_0+s+i\le f-1-e
$$
since $s\le j$ and $N\le k$. Section 3 supplies the rule and Section 4 gives the matching property. In LONG_TURN Sections 3–4 only that property is needed for the $C_1$ run, so the endpoint tests follow as there. There cannot be two runs longer than $e$ in the word because $k<f<2e$.

## 8. Conclusion

Use the walk of BAND Section 4 with $(h,n)=(f-1-v,v)$ after $v$ steps. Before any long run all turns use Section 1, with the ordinary starts there, at cost at most $v$. In a turn following a reflected pair of runs the next start is elementary. Otherwise take the bridge from the first opposing $b$, accounting also for the previous supporting width in the $B_2$ case. A bridge of width $k$ with support width $m$ and earlier allowance $u$ requires only $j\le f-1-u-m-k$ rows. In particular $u+k<f$ and $u+m+j\le f-1$.

Sections 4–6 give the continuation of the single possible long run. Section 7 handles its long bridge if present. If the next short bridge uses the long run as support, Section 6 gives the required strip. All other turns use short bridges with short supports. Thus every supplied step that fits forces a further one. This contradicts the available height $Mfb<fc$, proving the theorem. $\square$
