# The first ray must reach its f-th b edge before its f-th c edge

Let $0<e<f$ be coprime, $a=ef$, $b=f^2-e^2$, $c=f^2$, $d=f-e$. Assume
$$
 \frac{\sqrt5-1}{2}<\frac ef<\frac1{\sqrt2}
$$
and suppose that the scale-two beta triangle tiles. Use [the apex notation](APEX.md) with rays $L,R,S,K$ in order and the middle tile on $cR,bS$. Read the bank of the ray $R$ facing $S$ from the apex $O$. We call this the upper bank and the one facing the leg $L$ the lower bank. All statements concern actual whole tile edges.

**Theorem.** The upper bank reaches its $f$-th edge of length $b$. Up to and including this edge the word is on $C_1,B_1$, begins with $C_1$ and has $m$ copies of $C_1$ with
$$
 1\le m\le\lfloor b/f\rfloor<e.
$$
No interior breakpoint of the prefix is a breakpoint of the opposite bank. In particular the walk of [AXIS](AXIS.md) must turn before reaching $f$ steps on the first axis.

The new point relative to [ONE_RAY](ONE_RAY.md) is that there is room for $f$ copies of $c$. We first rule out their occurrence even when separated by copies of $b$.

## 1. The grid and the short rules

The leg theorem [SHIFT_ALL](SHIFT_ALL.md) gives the $c$ start on $L$. By [APEX](APEX.md) the whole triangular grid on $O,fbR,fcL$ is present. Use coordinates
$$
 u=bR,\quad v=cL,\quad (i,j)=iu+jv,\quad Q=(f,0).
$$
The up cell $F(i,j)$ has vertices $(i,j),(i+1,j),(i,j+1)$ with angles $\alpha,\gamma,\beta$ respectively. Its complementary down cell $G(i,j)$ has vertices $(i+1,j),(i,j+1),(i+1,j+1)$ with angles $\beta,\gamma,\alpha$. A slant has direction $v-u$ and length $a$. The given grid has $F(i,j)$ for $i+j<f$ and $G(i,j)$ for $i+j<f-1$, with nonnegative indices throughout. The base is on $i+j=2f$. We also use the column conclusion of [APEX, Section 4](APEX.md#4-the-apex-columns): whenever the column along $v$ starting at $(f-1,0)$ reaches $(f-1,t)$, its grid supplies the entire chord of $f-1$ slants from there to $(0,f-1+t)$.

We recall the two short rules used below. Along a run of fewer than $f$ letters $C_1$, a non-$b$ start opposite the initial transverse $b$ gives the standard down cell at the last slant whenever the far bank does not straddle its starting point. This is [APEX, Section 2](APEX.md#2-a-local-run-lemma-with-either-bank-internal). In particular it applies at every internal junction of a continued straight word. The resulting $\beta,\gamma$ leave $\alpha$ for a next letter.

The transposed rule of [MIRROR_FULL, Section 2](MIRROR_FULL.md#2-two-auxiliary-observations) concerns a row of $w<f$ letters $B_1$ in the directions $u,v$. We give its obstruction formulation to include the case when the first point of the diagonal is itself straddled. From the terminal point of the row, take successive steps $v-u$ along the slants. Call it an obstruction if at every index $1\le l\le w$ the far bank straddles that endpoint whenever the first $l$ consecutive near-bank slants have been supplied. A non-$a$ start opposite the first slant gives this condition by purity of a chain of $l<f$ edges $a$.

An obstruction is impossible when the initial column of the row has a continuing wall, or an exterior wall, at every supplied step through depth $w$. In particular a non-$c$ start opposite the initial $c$ provides this support for $w<e$, by purity of the short $c$ chains. For clarity, induct on width with the support allowed to be inherited from the original column. Earlier slants have standard down cells by shorter prefixes: a non-$a$ start gives a shorter obstruction and a reflected match puts two $\gamma$ angles in a half-plane. At width one the diagonal straddle contradicts the column wall. Otherwise the tops of these down cells form a wall of $(w-1)b$, clamped by the column and the first diagonal straddle. Its pure $b$ cover starts with $\alpha$ by the preceding $\beta,\gamma$ and the column wall. Every later letter is $B_1$ since two $\gamma$ angles cannot meet in a half-plane. This row inherits the obstruction and needs only $w-1$ further levels of the original column. This proves the rule. In particular, at a continued straight word a supported $B_1$ run has a standard final down cell and a next $\alpha$ start.

## 2. The first lower run after the grid

Suppose the upper bank straddles $Q$ on the ray $R$. The grid gives $\gamma$ at $Q$ and a chord of length $fa=ec$ to $(0,f)$. Its other cover is clamped at both ends and is pure $a$ or pure $c$ by short-$c$ arithmetic.

The first lower letter beyond $Q$ must be $B_1$ or $C_1$. Indeed it cannot show $\gamma$ beside the grid's $\gamma$. A $\beta$ start would leave $\alpha$ beside the chord, forcing its cover to be pure $c$ and to start with $C_1$. Its first transverse $b$ is opposed by an $a$ or $c$ side from that $\beta$ start. The short rule forces $C_1$ all the way to the leg and a standard final down cell, as in [the alignment test](ONE_RAY.md#a-forced-alignment-test). The leg blocks transverse straddling and the two $\beta$ angles and the forced $\gamma$ leave $\alpha-\beta$, impossible by angular independence.

If the first lower letter is $C_1$, its transverse $b$ is opposed by the remaining $\beta$ at $Q$, hence by a non-$b$ start. We now handle a run beginning with $B_1$.

**Claim.** For $1\le k<d$, a lower prefix $B_1^k$ after $Q$ cannot be followed by $A_1$ or $C_2$.

Suppose it is. At $(f+k,0)$ the last $\gamma$ and the next $\beta$ leave just $\alpha$ between them. Thus the opposite side of the last slant starts with a non-$a$ edge. In particular the diagonal from $(f+k,0)$ has the obstruction of Section 1 through index $k$. If the cover of the chord at $Q$ is pure $c$, its first letter starts with $\beta$ and puts $a$ opposite the initial $cL$. The transposed rule gives a contradiction since $k<d<e$. Hence the chord cover is pure $a$. Its first $\beta$ supplies $G(f-1,0)$. Together with the grid we have $G(i,0)$ for $0\le i<f$.

### Shortening with a wall reaching the leg

At level $j$, beginning at $j=0$, maintain the following facts with $w=k-j\ge1$.

* The consecutive up cells $F(f,j),\ldots,F(f+w-1,j)$ are present. The diagonal obstruction holds for this row through index $w$.
* All $G(i,j)$ with $0\le i<f$ are present. The cells $F(f-1,t)$ have been supplied for $0\le t\le j$.

All relevant points are on or inside the triangle since the diagonal has coordinate sum $f+k<2f$ and lies between the two rays $L,R$.

Every internal junction of the indicated $w$ cells has the standard down cell. Indeed the $\gamma$ and $\alpha$ of adjacent letters leave a single $\beta$. If the tile there does not use $a$ on the preceding slant, it places $a$ against the next transverse $cL$. The remaining nonempty suffix now has the short column support, and it inherits the terminal obstruction through its own width. This contradicts Section 1. This argument needs no match at the terminal point of the row.

The tops of the internal down cells together with the $f$ given tops to their left supply a wall of $(f+w-1)b$ from the leg $(0,j+1)$ to $(f+w-1,j+1)$. Its far end is the first straddled point of the diagonal, so its opposite cover is clamped. The first $w$ up cells on this cover are already present in the original grid, since
$$
 (w-1)+(j+1)=k<f.
$$
The number of $b$ edges in a cover of $(f+w-1)b$ is $w-1$ modulo $f$. As there are already $w$ such edges, the cover is pure $b$. It consists entirely of $B_1$ since it begins with that letter and two $\gamma$ angles cannot meet in a half-plane. In particular $F(f-1,j+1)$ is supplied.

If $w>1$, at $(f,j+1)$ the adjacent $B_1$ letters again leave $\beta$. A nonstandard choice would put $a$ against the initial $cL$ of the new suffix to the right of this point. This suffix, of width $w-1$, inherits the diagonal obstruction because the first original slant was supplied. Its short column support would contradict Section 1. Thus $G(f-1,j+1)$ is present. The other $G(i,j+1)$ for $0\le i<f-1$ follow by the transposed rule on prefixes of widths at most $f-1$ from the exterior leg. This proves the induction step.

At $w=1$ the last cover has supplied $F(f-1,k)$. The cells in column $f-1$ now give a continuous vertical chain through $(f-1,k+1)$. By the column conclusion of APEX cited in Section 1, the slants already supplied from $(f+k,0)$ to $(f-1,k+1)$ extend to a complete chord ending at $(0,f+k)$. Its length is $(f+k)a$.

### The cover of the extended chord

The whole opposite cover starts at $(f+k,0)$ with the $\alpha$ identified above and ends at the exterior leg. It cannot contain $b$. Indeed if its counts are $A,B,C$, reducing modulo $f$ gives $B=lf$ and
$$
 (f+k-A+le)e=f(lf+C).
$$
Write $lf+C=he$. If $l\ge1$ then $h\ge l+1$ and $f+k=A+hf-le\ge f+l(f-e)$, contradicting $k<d$. Thus $l=0$. The initial $\alpha$ cannot use $a$, so the inventory must be $e$ copies of $c$ and $k$ copies of $a$ by $f+k<2f$.

The first $C_1$ of this cover has a non-$b$ opponent across its transverse $b$ from the proposed $A_1$ or $C_2$. Its maximal initial run has length at most $e<f$ and ends internally. The short rule forces the next letter to start with $\alpha$, hence another $C_1$, a contradiction. This proves the claim.

## 3. No first alignment with f copies of c

Suppose the upper bank reaches $f$ copies of $c$ in a prefix on $C_1,B_1$, allowing $y$ copies of $b$ interspersed among them. Necessarily
$$
 yb\le 2fb-fc=f(f^2-2e^2)<db .
$$
The strict inequality is equivalent to $e^2+ef>f^2$. In particular $y<d$.

Every earlier upper endpoint is straddled on the lower bank. Indeed it has position $(xc+y'b)R$ with $1\le x<f$, $0\le y'\le y<f$. A common endpoint would give an opposite cover containing more than $y'$ copies of $b$: inside the initial grid bank it would be pure $b$, and beyond it the first $f$ copies would already be present. Removing $y'$ copies would leave a cover of $xc$ containing $b$, impossible. The upper bank therefore straddles $Q$ as well, since $fb<fc$.

Take the first common endpoint $E$ after $O$, including the possibility that it is the last point of the prefix. Such an endpoint exists: as long as one ray bank straddles a breakpoint of the other, the latter must continue straight to fill its half-plane. The tiling is finite and a straddle on the ray cannot continue through the base. Write
$$
 OE=fc+T,\qquad T=Aa+Bb+Cc,
$$
where $T$ includes the earlier $y$ copies of $b$ and all new upper edges up to $E$. We have $T\le2fb-fc<db$, and $b<a<c$, so $A+B+C<d$.

If $E$ is on the base, $T=2fb-fc$. Reduction modulo $f$ gives $B=0$, and then
$$
 eA+fC=f^2-2e^2,\qquad A\equiv-2e\equiv2d\pmod f,
$$
impossible since $A<d$ and $2d<f$.

Otherwise the lower cover from $Q$ to $E$ has length
$$
 fc-fb+T=ea+T<fb.
$$
It has exactly $B$ copies of $b$ by reduction modulo $f$. Its other counts must be $e+A$ copies of $a$ and $C$ copies of $c$, since $e+A<f$ and $C<e$. It must contain an $a$.

We show that this word cannot have a first $a$. Its initial letter is $C_1$ or $B_1$ by Section 2, and all its $B_1,C_1$ runs have width less than $d$. An initial $C_1$ run has the non-$b$ support at $Q$ already proved. An initial $B_1$ run cannot be followed by $A_1$ or $C_2$ by the claim, nor by a $\gamma$ start beside its terminal $\gamma$. Thus if it stops internally it is followed by $C_1$.

At every change $B_1$ to $C_1$, the preceding $\gamma$ and the new $\alpha$ leave $\beta$ across the initial transverse $b$, giving the non-$b$ support. Every supported $C_1$ run stopping internally forces an $\alpha$ start and a standard down cell. At a change to $B_1$ that cell puts $b$ opposite the new transverse $cL$. The transposed rule now applies through the whole $B_1$ run since its width is below $d<e$. It too forces another $\alpha$ start whenever it stops internally. All these internal junctions have the straight wall from the opposite bank. Thus the whole word is on $B_1,C_1$, contradicting its inventory. We have excluded the proposed upper prefix.

## 4. Reaching the f-th b edge

We spell out why the upper-bank continuation of [ONE_RAY](ONE_RAY.md) applies in the present interval. At every supplied prefix on $C_1,B_1$ with counts $1\le x<f$ and $0\le y<f$, the endpoint $(xc+yb)R$ is straddled on the opposite bank by the same deletion argument of Section 3. Hence its slant is clamped and its opposite half-plane filled. The apex run of $C_1$ has the matching property by [MIRROR_FULL, Section 4](MIRROR_FULL.md#4-applying-the-rule-at-the-apex). Either match forces the next start to be $\alpha$.

For the first $B_1$ run, which starts at $V=pcR$ with $1\le p<f$, the transposed rule along $bR$ needs the wall along $cS$ through the width of the run, always less than $f$ up to the last tested prefix. Here is the support argument, including the change of height range in [SECOND_TURN](SECOND_TURN.md).

* For every supplied chain of $j<f$ transverse steps $bR$ from $V$, the endpoint is straddled by the deletion argument with $x=p$, $y=j$. Thus the followed bank of the second run on $S$ has the full standard rule. At its initial point, the opposite $cS$ bank has a $b$ start or the reflected $C_1$ with a short start by the turn fan of [BAND, Section 4](BAND.md#4-the-walk-from-the-apex).
* If $p\le e$, the local argument of SECOND_TURN gives two-bank continuation on $S$ at every supplied width below $f$. Its shortening uses only $p\le e$ for the pure cover of fewer than $e$ copies of $c$ and each transposed width separately below $f$. The apex straddles and the two $c$-starting legs hold here as well.
* If $p>e$, any supplied width $j$ on $S$ has $p+j\le2b/f<2e$, so $j<e$ and the short two-bank rule suffices. At all these supplied points the height index $p+j$ is integral and strictly below $2b/f$, since $f>2$ and $\gcd(f,b)=1$. Thus they are interior, and a proposed longer chain exceeding the height is itself impossible.

This supplies the required wall and gives a standard final down cell on every tested prefix of the first $B_1$ run. On each subsequent change from $B_1$ to $C_1$, or from $C_1$ to $B_1$, the preceding standard down cell gives the opposite transverse start of the other length. For a new $C_1$ this gives the short rule through all widths below $f$. For a new $B_1$ the initial $cS$ is opposed by $bS$, so every supplied endpoint of fewer than $f$ such $cS$ steps is straddled by the no-$b$ property of a cover of $jc$ for $j<f$. The transposed rule therefore also holds through all these widths.

Consequently the next letter always starts with $\alpha$, so is $C_1$ or $B_1$, until one count reaches $f$. There cannot be infinitely many positive-length edges on this segment. Section 3 excludes $x=f$ first. At $y=f$ the height bound $mc+fb\le2fb$ gives $m\le\lfloor b/f\rfloor<e$. This proves the theorem. $\square$
