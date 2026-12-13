# A single long run in the upper sector

Use the notation and local proofs of [BAND](BAND.md). Let $0<e<f$ be coprime, $a=ef$, $b=f^2-e^2$, $c=f^2$ and $2e^2>f^2$. Let $D=\lfloor 2b/f\rfloor<f$. The two inner rays $R,S$ at the apex are ordered so that the middle tile has $cR,bS$.

**Theorem.** If the scale-two beta triangle tiles, the apex walk has to reach $e$ consecutive $c$ steps in a single direction, and must take a further step. At its first such visit it is at
$$
c((u+e)A+vB),\qquad \{A,B\}=\{R,S\},\qquad 0\le u+v\le D-e-1.
$$
In fact
$$
\boxed{2(f^2-e^2)\ge f(e+3).}
$$
Here the walk uses actual tile edges and starts at the apex. There is room for at most one run of width at least $e$, since $2e>f$. The last inequality is a necessary condition only in the stated upper sector.

## 1. Separate allowances

In [the start condition](BAND.md#1-a-local-condition-and-the-run-lemma) allow $1\le h<f$ and $0\le n<f$. The following versions of the local results hold.

* The exterior, prescribed straddles through index $f-1$, and the reflected-pair start each give $(f-1,0)$. The same induction works using short-$b$ purity through $f-1$.
* The run lemma holds for $k\le \min(h,e)$. The only arithmetic for the upper wall uses $w=k-1<e$ and $l\le n<f$. The fresh starts are now $(f-1,0)$.
* In the strip lemma take $m<e$ and $m+s\le h<f$. Each tested horizontal run has width at most $m$ and the extra extension still has length at most $nb$. Thus the same proof works.
* The turn lemma holds for $k<e$, $h'<f$, $n+k<f$. In the $B_2$ case require $m<e$ and $m+h'\le h<f$. At the first alignment $j\le h'<f$ and the strip has $s\le j$. Every displacement in the proof uses at most $n+k<f$ transverse steps. The other widths in the proof are at most $k$ or $m$. For the one application with $k=e$ below we use the [long turn argument](LONG_TURN.md) only at its original depths.

Keep separate counts of the previous steps on each axis. For a run in direction $A$ starting after $u$ steps on $A$ and $v$ on $B$, maintain
$$
(h,n)=(f-1-u,v).
$$
On the other bank of its $c$ line require an initial $b$ or a reflected $C_1$ start with $(f-1,0)$. These hold at the apex. At every tested prefix of length $k\le e$, $u+v+k\le D$ implies $k\le h$. By [two-bank continuation](BAND.md#4-the-walk-from-the-apex), a further step is forced, and a turn again gives the asserted other bank. All points in question are interior by the height calculation there, since $f\ge4$ and $2b/f$ is nonintegral.

Suppose the run ends at $k<e$ and one turns to $B$. We need $(f-1-v,u+k)$. Matching runs to the junction give a fresh start. An opposite $B_1$ gives the turn lemma with bridge width at most $k$ and no earlier extension. An initial $B_2$ comes from a previous run on $B$ of some width $m<e$, whose original start had $(f-1-v+m,u)$. Thus the required inequalities in the turn lemma are exact or follow from $u+k\le D$. This proves the induction until the first width $e$. If no such width were reached the walk would exceed the available height. At width $e$ another step is still forced. This proves the localization.

## 2. The first two runs

Both exterior legs start with $c$ by [BOTH_C](BOTH_C.md). By [APEX](APEX.md) the bank opposite the central $cR$ starts with $f$ copies of $b$. At the initial $bS$ there is a reflected pair.

For the first run, on $R$, [the full reflected-run rule](MIRROR_FULL.md#4-applying-the-rule-at-the-apex) gives the matching-slant property for every prefix of length less than $f$. Opposite it, the $b$ start gives the continuing wall. If the first run has ended at $V=mcR$ and the next step is along $S$, its initial transverse $bR$ has prescribed straddles for every supplied index $j<f$. Indeed a first alignment would give a whole cover of $mc+jb$. As its $b$ count is $j$ modulo $f$, it has at least $j$ such edges. Removing $j$ leaves a cover of $mc$ which cannot contain $b$. But the opposite bank started with $b^f$ and the alignment cannot occur within that block, since it would then give a pure $b$ cover of $mc$ after deletion. This is impossible.

Hence the followed bank on the second run has the full standard down-cell rule through index $f-1$. Its other bank has the short rule through $e$. We record the extra fact needed when $m=1$.

**If the first run has length one, the second run has the two-bank continuation property through $f-1$.** Set $V=cR$, $W=bS$. Only the case of a reflected slant match at $V$ needs attention, since a standard down cell gives an opposite $b$ on $S$. In the reflected case the three $\alpha$ angles between the second $\beta$ and the forward ray contain the new up cell with $cS$ and $bR$. The next $\alpha$ can oppose this $cS$ with $b$, which suffices. Otherwise it has $cS,bK$ with $K$ the reflection of $R$ in $S$. If the last $\alpha$ uses a non-$b$ against $bK$, the full rule again applies.

In the remaining case the last $\alpha$ has $bK$ and $cC$, where $C$ is the reflection of $S$ in $K$. Put $U=V+cC$. The reflection across $VW$ has third vertex $U$ and
$$
U=W+bK.
$$
Indeed, writing the directions $R,S,K,C$ as $1,z,z^2,z^3$ gives $1+z^3=(b/c)(z+z^2)$ by $z+z^{-1}=1+b/c$. The original two apex tiles sharing $bS$ and the reflection across $VW$ give three $\gamma$ angles at $W$. The remaining angle is $\beta$, so the edge across $WU$ starts there with a non-$b$.

We can now use the [full reflected-run proof](MIRROR_FULL.md#3-proof-by-induction-on-total-index) for the opposite $cS$ run from $V$, with one replacement for the support hypothesis. That proof uses support at the original start only to exclude a non-$a$ start opposite the last mirror slant of a transposed row of $j$ steps along $bK$. The resets at internal reflections prove their own support from the given suffix wall. Here for $1\le j<f$ set
$$
P_i=V+ibK,\quad H_i=U+ibK.
$$
The transposed cells are $P_i,P_{i+1},H_i$ for $0\le i<j$. A non-$a$ start at $P_j$ opposite the last slant would straddle $H_{j-1}$. Induction on $j$ gives all internal standard down cells, since two $\gamma$ angles cannot fit in the same half-plane. Thus $WU$ and the down-cell tops form a chain of $j$ whole $b$ edges on the same bank from $W$ to $H_{j-1}$. The other bank is clamped at both ends and starts with a non-$b$ at $W$, contradicting short-$b$ purity. This includes $j=1$. The replacement proves the claimed matching property, and two-bank continuation follows.

## 3. Excluding the two smallest budgets

Assume $D\le e+2$. By Section 1 a width-$e$ run has at most one step before it. The first two runs described in Section 2 therefore exhaust the possibilities for its position.

* If the long run starts at the apex, it continues or turns at every available endpoint until it ends, by Section 2. The second run, if needed, has at most two steps within budget, so its short rule suffices. The only case requiring a third run is the pattern $R^e S R$, with $D=e+2$.
* If the long run starts after one step, the pattern begins $R S^e$. Here the second run also continues or turns at every available endpoint. The only case requiring a third run is $R S^e R$, again with $D=e+2$.

For $R S^e R$ the third run needs depth one. If both banks matched up to the turn, the other outgoing $\alpha$ gives a fresh start. If a $B_1$ started, use the [turn rule through width $e$](LONG_TURN.md), taking the bridge from that start. Otherwise the opposing $B_2$ came from the standard down cell of the first step. Use the same rule with $m=1$, $h=2$, $n=0$, $h'=1$, $k=e$. This forces a further step.

For $R^e S R$ the only case requiring extra care is an initial $B_2$ opposite the $S$ step. It comes from the last standard down cell on $R$. The single test at depth one either has a prescribed straddle or meets a word of length $c+b$ starting with $B_2$. Short-chain arithmetic gives precisely one $b$ and one $c$. If the last letter is $C_1$, its short match gives the test as in [BAND, Section 3](BAND.md#3-passing-a-turn). For $C_2$, a prescribed straddle at the first transverse $b$ endpoint would force the reversed standard down cell. As in the two-strip argument this would put a $B_1$ on the horizontal upper cover ending at the top of the initial $B_2$. But take the final suffix of the first run with all down cells standard. Its width $w$ is in $[1,e]$. Its upper wall is clamped at that top by the continuing word and at the left by the original start or by the fresh start after a reflection, both with zero extension. No cover of $wc$ can contain $b$ since $w<f$. This contradiction supplies exactly the required transverse test, excluding also a $\beta$ neighbor. Again the third step of the pattern forces a further step.

In every case the walk exceeds $D$. This proves the theorem. $\square$
