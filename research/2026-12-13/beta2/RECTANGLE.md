# The straight prefix is one c run and one b run

Use [ONE_RAY](ONE_RAY.md) and the [full second-run lemma](SECOND_TURN.md). Suppose $2e^2>f^2$ and the scale-two tiling exists. Let the first turn on the central bank be at $V=mcR$.

**Theorem.** From the apex along $R$ the central bank starts with
$$
 C_1^m B_1^f,\qquad 1\le m\le\lfloor b/f\rfloor .
$$
In fact even immediately after the $f$-th $b$, the letter $C_1$ cannot follow on this bank.

## 1. The small rectangle

Suppose a first block of $h\le f$ successive $B_1$ tiles after $V$ is followed by a $C_1$ tile. Use horizontal step $bR$ and vertical step $cS$ from $V$, writing $(i,t)=V+i bR+tcS$. Thus the first row of up cells $(i,0),(i+1,0),(i,1)$ is given for $0\le i<h$. Its angles are $\alpha,\gamma,\beta$. At $T=(h,0)$ the following $C_1$ tile issues with $bS$.

Every supplied vertical column of up cells at the left has a continuing wall at its end by SECOND_TURN. On the right, every supplied chain of $t$ steps $cS$ from $T$ is straddled at $(h,t)$, for $1\le t<f$, since the opposite bank starts with $b$. No point of this grid with nonnegative coordinates can have vertical index $f$, since
$$
 H(i,t)=(m+t)c+ib\le2fb<fc .
$$

At the internal joints of each supplied horizontal row the standard down cells are forced. The same applies at its last point, provided the right endpoint is clamped against a diagonal overrun and the lower half-plane there is filled. At $t=0$ the line of the row continues past $T$ since we assumed a following $C_1$. At $t>0$ the right vertical straddle clamps that point. In this case the preceding row and the straddle already occupy the entire lower half-plane there. In particular a second $\gamma$ is impossible at the junction.

For precision, use the transposed argument in [MIRROR_FULL, Section 2](MIRROR_FULL.md#2-two-auxiliary-observations) on the shorter prefixes. A non-$a$ start against the final slant forces a diagonal straddle one step farther. The earlier down cells give a horizontal top segment of width one less, pure $b$ since its width is less than $f$ and its endpoints are clamped by the left wall and the diagonal straddle. Its first tile at the left must show $\alpha$ because the earlier $\beta,\gamma$ leave that sector within the wall. The shorter prefixes force the rest. The diagonal stays straddled through indices less than $f$. It reaches either the left wall or a point of vertical index $f$ which is already impossible. This includes width $f$ because the last required point in that case has vertical index at least $f$. These arguments require only left steps actually supplied.

The full down cells give a wall of length $hb$ on the next level. It is clamped at both ends by the left wall and right straddle. If $h<f$ the upper cover is pure $b$. It starts with $B_1$ by the angle at the left, and all subsequent letters are $B_1$ by exclusion of two $\gamma$ angles in the upper half-plane. This supplies another complete row. Repeating contradicts the height bound.

## 2. Width f

Suppose $h=f$. When the new horizontal row at height $t\ge1$ is supplied by down cells, it lies inside the target, so
$$
 (m+t)c+fb\le2fb,\qquad m+t\le\lfloor b/f\rfloor<e.
$$
A cover of $fb$ is pure $b$ or consists of $d=f-e$ edges each of $a,c$, by $fb=d(a+c)$ and $d<e$. A mixed cover begins with $C_1$ by the left angle. Its first run has width at most $d$, and must be followed by another letter.

For that run along $R$ facing $S$ the [turn lemma of BAND](BAND.md#3-passing-a-turn) applies. Indeed the preceding $t$ steps on $S$ from $V$ are supplied on the followed bank, and the opposite bank starts with $B_1$, with $B_2$ from the standard down cell of the first run, or with a reflected $C_1$ having a fresh short-rule start. If the reflected runs still coincide through $t$, the opposite outgoing $\alpha$ immediately gives a fresh start. If they parted earlier, the first $b$ after their common part has type $B_1$, so use only the remaining bridge. An initial $B_2$ requires a supporting run of width $m$ and depth covering $m+d$. This fits since $m+d<f$ by $m<e$. Use the separate depth $f-1$ of [LONG_RUN, Section 1](LONG_RUN.md#1-separate-allowances), with no previous extension, bridge width $t<e$ and new required width $d<e$. The followed bank on the $t$ steps has prescribed straddles through index $f-1$ from $b^f$ across the first ray, so it has the required start.

Consequently the terminal slant of the first $C_1$ run must match. Its terminal point is an internal junction of the horizontal cover. Either hand forces the next start to be $\alpha$, hence another $C_1$ since there is no $b$. Thus a mixed cover is impossible. Every upper row must again be pure $b$, giving the same height contradiction.

This excludes all first changes back to $C_1$ through width $f$. By ONE_RAY the prefix through the $f$-th $b$ exists and consists only of $C_1,B_1$. It therefore has the asserted form. $\square$
