# The first ray alone forces f copies of b

Let $2e^2>f^2$ and suppose the scale-two beta tiling exists. Use the notation of [LONG_RUN](LONG_RUN.md). Thus the middle tile has $cR,bS$, and the two exterior legs begin with $c$. Put
$$
 D=\lfloor 2b/f\rfloor<f,\qquad F=\lfloor b/f\rfloor< f/2<e .
$$
Read the ray $R$ from $O$, taking its bank on the side of $S$. We do not follow its turns away from this ray.

**Theorem.** On that very bank the chain reaches its $f$-th edge $b$. The prefix up to and including this edge is a word on $B_1,C_1$ with exactly $f$ letters $B_1$ and $k$ letters $C_1$, where
$$
 1\le k\le F.
$$
It begins with $C_1$ and ends with $B_1$. No internal subdivision point of this entire prefix is a subdivision point of the other bank. In particular the first run from the apex in [LONG_RUN](LONG_RUN.md) has length at most $F$ and **cannot be the long run**. More precisely, if the prefix has $r$ maximal $B_1$ runs, then $r\le k$ and one of them has width at least $\lceil f/k\rceil$.

## Proof

By [APEX](APEX.md) the opposite bank begins with $f$ consecutive $b$ edges. Any supplied prefix of the followed bank up to a point
$$
  (xc+yb)R,\qquad 1\le x<f,\quad 0\le y<f
$$
is straddled on the opposite bank. Indeed a common endpoint would give a whole cover of $xc+yb$ with $y$ edges $b$ modulo $f$. If this endpoint lies inside the first $f$ opposite edges, all the edges in the cover are $b$, and there are more than $y$ of them. Otherwise there are at least $f>y$. Removing $y$ edges gives a cover of $xc$ containing $b$, impossible by short-$c$ arithmetic.

Now suppose the followed prefix is a word on $C_1,B_1$ and $y<f$. The height inequality gives $x\le D<f$. Its last point is interior. In fact equality $xc+yb=2fb$ would give $b\mid x$ by coprimality of $c,b$, whereas $0<x<f<b$. The opposite straddle supplies a wall there, and no transverse slant can be straddled. We check that the next start must be $\alpha$.

* On the initial $C_1$ run use [MIRROR_FULL, Section 4](MIRROR_FULL.md#4-applying-the-rule-at-the-apex). The slant is matched. Either hand leaves $\alpha$ or $3\alpha$ on the near bank, forcing $\alpha$ for the next tile.
* On the first $B_1$ run let $V=mcR$ be the turn. In the direction $S$ from $V$ there is a wall at every supplied endpoint of the $cS$ column by [the full second-run result](SECOND_TURN.md). This is exactly the supporting wall in the transposed rule of [MIRROR_FULL, Section 2](MIRROR_FULL.md#2-two-auxiliary-observations), now with horizontal step $bR$ and vertical step $cS$. Every required prefix of the $B_1$ run has width at most $y<f$. The cells supplying the vertical column are up cells in directions $S,R$. A supplied column past the available height already contradicts containment. The transposed rule thus excludes a non-$a$ start opposite the last slant. Two angles $\gamma$ cannot occur in the half-plane, so the match is the standard down cell. Its $\beta$ beside the old $\gamma$ leaves $\alpha$ for the next tile.
* At a subsequent change from $B_1$ to $C_1$ the new first $bS$ is opposed by the $cS$ of that standard down cell. The full down-cell rule of [APEX, Section 2](APEX.md#2-a-local-run-lemma-with-either-bank-internal) applies through every prefix of that $C_1$ run since its width is at most $x<f$. It supplies standard down cells and the next start is again $\alpha$.
* At a subsequent change from $C_1$ to $B_1$ the new initial $cS$ has a $bS$ opposite it from the previous standard down cell. This gives the transposed left straddles by short-$c$ arithmetic without any further reflected-run issue. Apply the same transposed rule as for the first $B_1$ run. These last two arguments repeat through any number of changes.

Every $\alpha$ start is $B_1$ or $C_1$. Therefore, starting with the central tile, the straight chain continues until $y=f$, since infinitely many positive-length edges cannot fit in the bounded triangle. The height at that point is $kc+fb\le2fb$, proving $k\le F$. Counting runs now gives the last assertion. $\square$

## A forced alignment test

If the endpoint of this prefix is common, its opposite word is exactly $b^f C_1^k$. Indeed removing the first $f$ copies of $b$ leaves $kc$ with $k<e$, hence only $c$ edges. At $X=fbR$ the last tile of the apex grid offers $\gamma$ on that bank. Suppose the first additional letter were $C_2$. Its $\beta$ leaves $\alpha$ next to the horizontal grid chord of length $fa=ec$. That chord is clamped at $X$ by the first straddle calculation with the roles of the two physical banks understood as follows. A common endpoint at $X$ would give a whole cover by an initial segment of the already established prefix, impossible since it contains $c$ and fewer than $f$ edges $b$. Hence a whole edge straddles $X$ on $R$. The exterior leg clamps the other end of the chord.

The opposite cover of $ec$ is either $a^f$ or $c^e$, since $e<f$. An angle $\alpha$ cannot meet an edge $a$, hence this cover starts with $C_1$ from $X$ and is pure $c$. Its first $b$ is opposed by the $a$ side of the supposed $C_2$. The full down-cell rule forces $C_1$ throughout and a down cell at the exterior end. There the old $\beta$ and the new $\beta$ would leave $3\alpha$, incompatible with the forced $\gamma$. This excludes $C_2$. With a first $C_1$ the gap after the old $\gamma$ at $X$ is $\beta$, opposing the first $b$ by a non-$b$. The full down-cell rule forces $C_1$ on all $k$ subsequent copies of $c$.

This test is conditional on alignment at the specified endpoint. The main theorem makes no alignment assumption.
