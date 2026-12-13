# An upper exclusion for beta triangles at every scale

Use the notation of [APEX.md](APEX.md), including the letters on a straight bank. Write $0<e<f$ with $\gcd(e,f)=1$, $a=ef$, $b=f^2-e^2$, $c=f^2$.

**Theorem.** If the isosceles triangle $T_M(e,f)$ of legs $Mfc$ and base $Me(3f^2-e^2)$ admits a tiling by the prescribed tile, its positive integer scale satisfies
$$
\boxed{M(f^2-e^2)\ge f(e+1).}
$$
At $M=2$ this excludes in particular every pair with
$$
\frac ef>\frac{\sqrt{17}-1}{4}.
$$
All apex choices, reflections and T-junctions are allowed.

Follow edges of length $c$ from the apex in the two inner directions. A walk of at most $e$ steps must continue. The difficulty is the start after a turn. The two banks of the previous line may first align only *after* that turn. Even a horizontal edge passing straight through the alignment is possible in the local angle calculation. We allow this and control how far it can shift a row.

## 1. A local condition and the run lemma

Take unit directions $A,B$ separated by $\alpha$ in either order. Use $p=cA$ and $q=bB$ as steps. An up cell starting at $P$ has vertices $P,P+p,P+q$ and angles $\alpha,\beta,\gamma$. Its down cell completes the parallelogram and has angles $\gamma,\beta,\alpha$ at $P+p,P+q,P+p+q$. The slant is the side of length $a$ from $P+p$ to $P+q$.

Call an endpoint clamped on a bank if no edge of that bank passes straight through it on the line in question. For $1\le h\le e$, $0\le n\le e$, say that an actual up cell has **admissible start $(h,n)$** if both following conditions hold.

1. At $E=P+q$ there is no straddle parallel to the slant. If an edge straddles $E$ horizontally, there is a chain of $l$ whole $b$ edges from $E$ toward $-A$ on the bank facing $-B$, for some $1\le l\le n$, ending at a point clamped on the opposite horizontal bank.
2. If $h>1$, and both the down cell and the next up cell starting at $P+q$ are present, the latter start is admissible with $(h-1,n)$ in the same directions.

Decreasing $h$ or increasing $n$ preserves these conditions. We use $h$ for the width still to be controlled and $n$ to bound the extra edges on the left. We will repeatedly use the following arithmetic. For $0\le w<e,\ 0\le l<f$, every whole cover of $wc+lb$ contains precisely $w$ copies of $c$ and $l$ copies of $b$. Indeed the count of $b$ is $l$ modulo $f$. Remove $l$ such edges and apply purity to $wc$.

Three elementary sufficient conditions give $(e,0)$.

* The $q$ ray is on the exterior, or the opposite bank starts at $P$ with a non-$b$ edge. In the latter case all supplied $q$ prefixes of length at most $e$ in steps have endpoints straddled along $B$ by short-$b$ purity. These prescribed straddles, even when established by other means, suffice to the corresponding depth.
* The opposite tile on the $q$ edge forms a reflected pair, with $\alpha$ at $P$. There are then two $\gamma$ angles at $P+q$, so no straight sector fits. If the next row starts as in condition 2, the old down cell contributes $\beta$ and the new up cell $\alpha$, leaving $\alpha+\beta$. Thus the tile opposite the new $q$ step has $\alpha$ or $\beta$ at its start. It gives a reflected pair or a non-$b$ start. Induction on depth proves the assertion.
* More generally, if the tile across the initial $b$ edge starts with $\alpha$ or $\beta$, one of the previous cases applies.

**Run lemma.** Given a horizontal run of $k\le h\le e$ up cells beginning at a start admissible with $(h,n)$, the last slant has a matching $a$ opposite whenever its far bank does not straddle its interior terminal $\beta$ point. In particular each internal junction of the run has the preceding slant matched.

To prove the lemma, use coordinates $(i,j)=P+ip+jq$. Write $Z_t=(k-t,t)$. We show by induction on $k$ that the following obstruction cannot occur. For every $1\le t\le k$, whenever the consecutive near-bank slants from $Z_0$ to $Z_t$ have been supplied, an opposite edge straddles $Z_t$ on that diagonal. A non-$a$ start at $Z_0$ gives exactly this obstruction by purity of $ta$. We test for a match at interior terminal points. Internal junctions are clamped on the diagonal by the continuing line.

For $k=1$ the obstruction violates condition 1. At any earlier junction the matching $a$ is forced by the shorter-prefix assertion. It cannot be a reflection across this $a$ side. Otherwise the two $\beta$ angles and the next $\alpha$ leave $2\alpha$ in this half-plane, giving an $\alpha$ neighbor across the next $b$ edge. That shorter suffix therefore has an admissible start and inherits the same diagonal obstruction. Consequently all intervening down cells are standard.

Their tops give a horizontal wall from $E=P+q$ to $Z_1$ of width $w=k-1$ in steps of $c$. The right end is clamped by the diagonal straddle. At the left use condition 1, extending by $l$ edges $b$ if necessary and putting $l=0$ otherwise. The upper cover of the resulting wall consists of $w$ edges $c$ and $l$ edges $b$. At $Z_1$ the old $\gamma$ and down cell's $\alpha$ leave $\beta$ beside the straight sector. Thus this cover ends with $C_1$.

Take its last consecutive run of $C_1$. If it starts inside the cover, the previous letter is $C_2,B_1$ or $B_2$. The gap at the junction is $\alpha+2\beta$ or $\beta$, excluding $\gamma$ next to the new $b$. Thus this suffix starts with $(e,0)$. If it is the whole cover, then $l=0$ and condition 2 gives $(h-1,n)$. In either case the shorter run inherits the obstruction because its diagonal continues the step $Z_0 Z_1$. This proves the lemma.

A matching $a$ gives either the standard down cell or its reflection across the slant. In the first case the match has $\gamma$ at the junction. In the second it has $\beta$ there. After such a reflection, if the run continues, its next $C_1$ has an $\alpha$ neighbor across its $b$ as above and starts a new admissible suffix.

## 2. Consecutive $B_2$ edges at a turn

Consider a run of $m$ up cells with steps $p=cA,q=bB$, admissible at the start with $(h,n)$. At its right endpoint $D$ suppose the last matching tile is the standard down cell. On the line along $B$ from $D$ this cell gives a $B_2$ edge on the bank toward $-A$. Suppose this bank begins with $s$ consecutive $B_2$ edges, where
$$
1\le s,\qquad m+s\le h.
$$
Put $D_i=D+iq$. Each of these $B_2$ tiles is a down cell, with $c$ from $D_i$ along $-A$, $1\le i\le s$.

**Strip lemma.** If the opposite horizontal bank begins at $D_s$ toward $-A$, it covers a segment ending at $D_s$ consisting in total of $w$ edges $c$ and $l$ edges $b$, for some $1\le w\le m,\ 0\le l\le n$. Reading toward $+A$, this cover starts with $c$.

Take the final nonempty suffix of the run with standard down cells. It starts with parameters $(h,n)$, since after any reflected match Section 1 gives a fresh $(e,0)$ start. The tops of the down cells give $w$ edges $c$ ending at $D_1$. As in Section 1, extend the wall to the left by the least possible $l$ edges $b$ until clamped. The upper cover, when clamped on the right, has the stated counts since $w\le m<e$. It starts with $c$ because for $l>0$ an initial $b$ would give a nearer clamped endpoint.

If a second $B_2$ follows, the two consecutive $B_2$ edges have a gap of just $\beta$ on this bank at $D_1$. This $\beta$ tile starts the opposite cover. Thus its horizontal edge has length $c$ and it is the last up cell of the next row, with the second $B_2$ as its standard down cell. Take the final consecutive $C_1$ run of this cover.
It has width at most $m$ and parameters $(h-1,n)$ by the same two cases as in Section 1. Apply the run lemma at its internal junctions and again take the final nonempty suffix with standard down cells. Repeat. At level $i$ the available depth is at least $h-i+1\ge m$, so this gives the asserted cover at level $s$.

## 3. Passing a turn

Now take directions $A,B$ with steps to be $p=cA,q=bB$ for the **new** run. The preceding run advanced along $B$. Suppose from a point $D$ the bank facing $+A$ has $k$ consecutive $c$ steps on $B$ up to $P=D+kcB$. It then has the first $b$ step $P$ to $P+q$ of our up cell at $P$. On the other bank suppose the edge from $D$ is $B_1$ or $B_2$. Fix $1\le k<e$ and $1\le h'\le e$. In the $B_2$ case require that this first tile be the final standard down cell of an earlier run along $A$ facing $B$, of width $m$ with admissible start $(h,n)$ satisfying $m+h'\le h$. In the $B_1$ case put $n=0$. Require $n+k\le e$.

**Turn lemma.** The new start at $P$ is admissible with $(h',n+k)$.

Test conditions 1 and 2 successively for up to $h'$ rows. As long as the down cell and next up cell are supplied, the $b$ chain advances along the original $B$ line. At $E=P+jq$ for $1\le j\le h'$, assume the current up cell ends there with $\gamma$. Straddling along $B$ automatically excludes transverse straddles. Consider the first common endpoint $E$ instead.

The opposite word from $D$ to $E$ has length $kc+jb$. It has exactly $j$ edges $b$ and $k$ edges $c$ and no $a$. Indeed its $b$ count is $j$ modulo $f$ and at least $j$. Remove $j$ such edges and use purity of $kc$, $k<e$. There was no common endpoint at $P$, since the opposite word started with $b$. Therefore the last edge of the word to $E$ is $c$, or else the preceding endpoint would have already aligned.

Two facts about this opposite word will be useful.

* Each maximal $C_1$ run has a start with $(e,0)$. It follows a $B_1$, $B_2$ or $C_2$, leaving $\beta$ or $\alpha+2\beta$ at the junction, so no $\gamma$ neighbor across its first $b$ is possible. Its last slant must match whenever its right endpoint is internal to the word. This forces an $\alpha$ start next, hence a $B_1$ after the maximal run.
* For every maximal $C_2$ run, at its final point $F$ on this word the transverse side $b$ goes toward $-A$. It is impossible that **every** supplied chain of $i$ such steps starting there on that same bank, $1\le i\le n+k$, has its endpoint straddled along $A$ by the other bank. In particular a $\beta$ neighbor across this first transverse edge is impossible, since it would start with a non-$b$ and give exactly these straddles.

To prove the second fact choose the earliest run with these prescribed straddles. Write its length as $r\le k$, its beginning as $V$ and its end as $F=V+rcB$. Read backwards, it is a $C_1$ run with steps $-cB,-bA$. Its terminal point $V$ is internal to the word, so the [full down-cell rule](APEX.md#2-a-local-run-lemma-with-either-bank-internal) gives all standard down cells. The resulting $\gamma$ at $V$ rules out a preceding $B_1$, and the first fact rules out $C_1$. Thus the preceding letter is $B_2$.

This $B_2$ belongs to an initial block of $s$ consecutive $B_2$ edges. Indeed $B_2$ cannot follow $B_1$ because two $\gamma$ angles exceed a half-plane, cannot follow $C_1$ by the first fact, and after $C_2$ would give a $\beta$ neighbor across that earlier transverse $b$, contradicting the choice of the earliest run. Hence $V=D_s$ in Section 2, and $s\le j\le h'$.

### Why the two strips cannot coexist

The reversed down cells just forced give a $B_1$ edge from $Y=V-bA$ to $V$ on the bank facing $+B$. By Section 2, the horizontal cover ending in this edge starts with $c$ and has at most $n$ edges $b$. So the edge $YV$ has a preceding tile on this bank. The same down cells give a parallel chain of $r$ edges $c$ from $Y$ to $Z=F-bA$.

At $Z$ a prescribed horizontal straddle clamps this parallel chain. At $Y$ its bank away from $V$ cannot overrun $Y$ along $B$, because the preceding horizontal edge toward $-A$ would be inside the straddling half-plane. Thus this bank has a pure $c$ cover since $r<e$. It ends with $C_2$, as the sector at $Z$ between $-B$ and $-A$ is $\alpha$.

In fact the whole cover is $C_2^r$. Otherwise some maximal $C_1$ run is followed by $C_2$. If it starts after $C_2$, its first $b$ has no $\gamma$ neighbor by the gap $\alpha+2\beta$. If it starts at $Y$, write $\theta$ for the angle there of the preceding horizontal tile. The $B_1$ on $YV$ and this $C_1$ each contribute $\alpha$. The gap $\pi-2\alpha-\theta$ is $2\beta$, $\alpha+\beta$ or the impossible $\beta-\alpha$. Again no $\gamma$ neighbor is possible. Thus the run lemma applies and forces the next start to be $\alpha$, contradicting $C_2$.

Reverse the new $C_2^r$ run. The transverse $b$ chain now starts at $Z$, with the initial step $FZ$ already supplied. Provided $1+r\le n+k$, the full down-cell rule applies again. The line at $Y$ is clamped against a slant overrun by the horizontal edges there. Thus the down cell forces the preceding horizontal edge to be another $B_1$ ending at $Y$, and supplies the next parallel chain.

Repeat with $V,F$ displaced by $-ibA$. Each time we have already used $i$ prescribed transverse steps, and the next reversed run needs only $r$ more. While the horizontal suffix consists of $i$ letters $B_1$, we have $i\le n$ and $i+r\le n+k$. There is always a preceding edge since the cover starts with $c$. This would force more than $n$ copies of $b$, impossible. This proves the second fact.

### Finishing the turn
We now check the new conditions at $E$. The last opposite edge is either $C_1$ or $C_2$.

* In the $C_1$ case a horizontal straddle in direction $A$ is impossible. Between the $-B$ ray and the $-A$ ray the angle is $\alpha$, which cannot accommodate the terminal $\beta$ by irrationality. A straddle along the current up cell's slant would leave just $\alpha$ beside this $\beta$ and hence force a non-$a$ neighbor across the terminal $C_1$ slant, contrary to the run lemma.
* In the $C_2$ case a straddle along the current slant would leave exactly $\beta$ beside the transverse $b$, forbidden by the second fact. If there is a horizontal straddle, the second fact supplies precisely the extension required by condition 1. Indeed otherwise every supplied transverse chain up to $n+k$ would end at a straddle.

If the current down cell and next up cell are present, their angles with the current $\gamma$ fill the half-plane. Across the new $b$ the next neighbor cannot start with $\gamma$. After $C_1$ this follows from the matching slant in the first fact, and after $C_2$ it would give the forbidden $\beta$ neighbor. Thus the next row has a fresh $(e,0)$ start. This verifies condition 2 and proves the turn lemma.

## 4. The walk from the apex

Suppose $Mfb<(e+1)c$. Label the rays at the apex $O$ in order $L,R,S,K$ with outer legs $L,K$. Reflect so the middle tile uses $cR,bS$. For a point $xR+yS$ set $H=x+y$. The two leg directions are $tR-S,tS-R$, where $t=2\cos\alpha=1+b/c$. The base thus has $H=Mfb$. At most $e$ steps of length $c$ on $R,S$ fit, and each endpoint of a positive number of such steps that fits is interior. Indeed $Mfb/c=Mb/f$ is nonintegral. Otherwise $f\mid M$ by coprimality, giving $Mb\ge fb\ge f(e+1)$.

Follow runs in directions $R,S$ alternately. If $u$ steps have already been taken before the current run, maintain these two conditions.

* The run has start $(e-u,u)$.
* Across its $c$ line the initial tile either uses $b$ or is a reflected $C_1$ with its own start $(e,0)$.

They hold at $O$. Across the middle $b$ the other tile has $\alpha$ there, and across the middle $c$ a reflected tile would have its $b$ on the exterior.

Here are the details of continuation, as in [the three-step argument](D_ONE.md#1-short-runs). While the two banks on the $c$ line both use matching $C_1$ runs, each has its slant match whenever clamped. Neither slant can be straddled at their joint endpoint. A straight sector would leave $3\alpha$ beside the other slant after the two $\beta$ angles, forcing a non-$a$ opposite that other slant. The two matches leave $2,4$ or $6$ copies of $\alpha$ in the gap, all filled by $\alpha$ tiles. The forward ray splits this fan after one or three such angles, completing a half-plane on each side. Both banks therefore continue with $\alpha$.

Once the other bank starts a $b$, every subsequent endpoint of the followed run is straddled along the run, since a whole cover of fewer than $f$ steps $c$ cannot contain $b$. The slant matches, leaving $\alpha$ or $3\alpha$ on the followed bank. Thus again the outgoing tile shows $\alpha$.

This forces a further $c$ step, either continuing the run or turning onto the other inner direction. At a turn the new $c$ is opposed by the $b$ of a standard down cell, or by the next $\alpha$ tile of a $3\alpha$ gap. If this last tile uses $c$ too, its $b$ is adjacent to the third $\alpha$ tile, giving $(e,0)$. This proves the second condition for the new run.

For the first condition let the just completed run have width $k$ and put $v=u+k$. We need only check $v<e$, since a further step at $v=e$ is already impossible. The initial $b$ of the new run continues the line of the completed run.

* If both banks had matching $C_1$ runs to the turn, the other outgoing $\alpha$ gives $(e,0)$.
* If the other bank first used $b$ with $B_1$, apply the turn lemma from the point where that edge started. The intervening width is at most $k$. Take $h'=e-v$ and $n=0$.
* Otherwise it used $B_2$ at the beginning of the completed run. This is possible only from the final standard down cell of an earlier run, say of width $m$ starting after $u-m$ steps. Use the turn lemma with $n=u-m$, $h=e-u+m$ and $h'=e-v$. We have $m+h'\le h$ and $n+k\le v$.

In every case the new start has $(e-v,v)$. Consequently the walk must reach an $(e+1)$-st step, which exceeds the available height. This proves the theorem. $\square$
