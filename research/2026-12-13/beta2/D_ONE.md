# No scale-two beta triangle for $e=f-1$ and $f\ge4$

Use the [apex notation](APEX.md). Suppose $e=f-1$ and $f\ge4$. **There is no tiling of $T_2(e,f)$.** All configurations at the apex, reflections and T-junctions are included.

Write a point as $xR+yS$, with $H=x+y$. The outer unit rays are $L=tR-S$ and $K=-R+tS$, where $t=2\cos\alpha=1+b/c$. In particular $t x+y\ge0$ throughout the triangle. Its base has $H=2fb<4c$. Thus any step $cR$ or $cS$ advances $H$ by $c$, and at most three successive such steps fit. Following the first three steps either forces a fourth step or forces a strip to leave the target.

## 1. Short runs

We use the local run lemma of [Section 2 of APEX.md](APEX.md) and its [reflected case](MIRROR.md). A tile with incident edges $cA,bB$ at its $\alpha$ angle starts a run on $A$ in the half-plane facing $B$. Here $A,B$ are unit directions separated by $\alpha$. In this run the tile is a $C_1$. Its slant is the edge $a$ opposite $\alpha$. All runs below have length at most $3\le e<f$.

We use the following initial conditions on the first $b$ edge.

* Opposite edges straddle each endpoint along the successive $bB$ steps from the start when such steps are supplied, up to the length of the run. A non-$b$ start on the opposite bank suffices by purity.
* The $b$ edge starts a reflected pair, with $\alpha$ angles at the start.
* The ray of this $b$ edge is on the exterior leg, with the run inside.

In each case, across the slant of the last tile a matching $a$ is forced whenever the far bank of the slant does not straddle the terminal point of the run. The exterior-leg case follows by the first run lemma with the wall replacing all left straddles. At the left endpoints the same half-plane is unavailable and the final diagonal straddle there is impossible. The slants considered here are internal. Their terminal points are strictly interior as they are on the forward $R,S$ steps from the apex and $3c<2fb$.

A matching $a$ puts either $\gamma$ at the terminal point, the down cell case, or $\beta$ there, the reflected case. Only the down cell occurs under the first or third initial condition.

We record how to continue such a run when the other bank on its $c$ line either starts with $b$ or consists initially of reflected $C_1$ tiles whose first $b$ also has one of the stated initial conditions. In the latter situation, require that the two $c$ edges start at the same point. At each successive terminal point the following argument applies.

* If a $b$ has begun on the other bank, the point is straddled along the run. A whole cover of $kc$, $k<f$, cannot contain $b$. The last slant therefore matches. The incoming $\beta$ and the matching tile leave either $\alpha$ or $3\alpha$ in the half-plane, so the outgoing tile along the run shows $\alpha$.

* While the other bank has a reflected run of the same length, two $\beta$ angles meet. Neither slant can be straddled at this point. Such a straight sector would leave $3\alpha$ adjacent to the other slant, forcing a non-$a$ edge opposite it. Thus both slants match. The gap between the matching tiles is $2\alpha$, $4\alpha$ or $6\alpha$, according as zero, one or two matches put $\beta$ here. It consists entirely of $\alpha$ tiles. The forward ray of the run splits this fan after one or three $\alpha$ angles, since in each bank it is separated from the incoming ray by $\pi$. Thus the outgoing tiles on both banks show $\alpha$. The other bank continues with a $C_1$ or starts a $b$, justifying the two cases at the next point.

On the bank we are following, the outgoing tile either continues with $cA$ or turns with $cB$ while using $bA$. At a turn the new $cB$ has, on its opposite side, either the $b$ of a down cell or the edge of a neighboring $\alpha$ tile from a $3\alpha$ gap. In this last situation, if the neighboring tile uses $cB$ too, its other edge $b$ is adjacent to the third $\alpha$ tile of that gap. That $b$ therefore has either a non-$b$ start opposite or a reflected pair. Thus at a turn the new $c$ line again has one of the two allowed opposite-bank starts. This statement concerns the opposite bank only. We check the new run's own initial $b$ separately.

## 2. Reaching the third step

Start with the central tile using $cR,bS$. Its $b$ is opposed by $c$ or by a reflected pair. Across $cR$ the opposite bank starts either with $b$ or with a reflected $C_1$ run whose $b$ is on the leg $L$. The continuation argument therefore applies. There must be a turn at $P=kcR$, $k\le2$, since a further step is forced even at the last point of this run.

The new run on $S$ starts with $bR$. We check that this $b$ has the required initial condition, with one exception that already puts us at the third step.

* If the other bank of $OR$ starts with $b$, it supplies $f$ consecutive such edges by the [apex theorem](APEX.md). All required $P+j bR$, $1\le j<f$, are straddled whenever those $b$ steps are supplied. Indeed a common endpoint would give $kc+jb=A'a+B'b+C'c$, where the opposite chain is still entirely $b$ or $B'\ge f$. In either case $B'>j$. Reduction modulo $f$ gives $B'\equiv j\bmod f$. Removing $jb$ gives a whole cover of $kc$ containing $b$, impossible.
* If the other bank still has the reflected run at $P$, the neighboring outgoing tile has $\alpha$ there, giving a non-$b$ start or a reflected pair.
* The only exception is $k=2$ with the other bank having turned earlier, at $P_0=cR$. That bank starts with $B_1$ from $P_0$ along $R$. Our new $cS$ step is already the third. Record this as **case I**.

Otherwise repeat Section 1 for the second run. It must turn back to $R$ and the new step must be the third. Thus the first two runs both have length one, $P=cR$, and the new start is $X=P+cS$. If the other bank of $PS$ still has the reflected run at $X$, the next $bS$ has a non-$b$ start or a reflected pair. In that event Section 1 already gives the impossible fourth step. Hence the other bank starts from $P$ with $bS$. This is **case II**.

## 3. The last slant

In both cases use $D$ for the start of the preceding step, $X=D+cB$ for the start of the third, and $J=X+cA$, $W=X+bB$ for the other two vertices of its tile. The data are

| Case | $D$ | $A$ | $B$ | First edge on the other bank of $DX$ |
| --- | --- | --- | --- | --- |
| I | $cR$ | $S$ | $R$ | $B_1$ |
| II | $cR$ | $R$ | $S$ | $B_1$ or $B_2$ |

In case II the $B_2$ option comes only from a down cell of the first run.

We claim $W$ is straddled along $JW$. The opposite bank of $XJ$ has the start described at a turn in Section 1. If this is $b$, then $J$ is straddled along $XJ$. Unless a non-$a$ edge starts across $JW$ at $J$, we obtain a matching $a$ and the impossible fourth step. If instead the opposite bank starts with $c$, the opposite tile on $XJ$ is a reflected $C_1$ whose own $b$ has the stated initial condition. Its slant cannot have a non-$a$ start at $J$. Thus the bank across $JW$ cannot straddle $J$, since this would leave just $3\alpha$ adjacent to the reflected slant. If both slants match there would be a fourth step as before. If the reflected slant is straddled at $J$, this again leaves $3\alpha$ beside $JW$. In all possible cases the bank across $JW$ starts with a non-$a$ edge at $J$, so $W$ is straddled by purity of $a$.

The segment $DW$ of length $c+b$ is clamped at $D$ by the turn there (case I by the actual initial edge on each bank), and at $W$ by the straddling just proved. On the other bank its first edge is $DQ$ of length $b$, where $Q=D+bB$. Thus $QW$ is covered by one $c$ since $1<e$.

Suppose the $QW$ tile has $\beta$ at $W$. At $W$ the straight sector and the other $\gamma$ leave just $\alpha$ beside this $\beta$. Thus the opposite bank of this tile's $a$ side straddles its far endpoint $Z$, where the tile has $\gamma$. But $QZ$ is its $b$ side. At $Q$ the $DQ$ tile has either $\alpha$ or $\gamma$, so beside the $\alpha$ of $QW$ there remains $\alpha+2\beta$ or $\beta$ in this half-plane. Neither permits $\gamma$. A matching $b$ would therefore also have $\gamma$ at $Z$, impossible in the presence of the straight sector. A non-$b$ would straddle $Z$ on the other line, likewise impossible.

Thus the tile on $QW$ has $\alpha$ at $W$ and $\beta$ at $Q$. Its third vertex is $W-bA$. The remaining angle at $W$ beside the $b$ edge is $\beta$, providing an opposite edge there of length $a$ or $c$. The $DQ$ tile cannot have $\gamma$ at $Q$. Otherwise the remaining $\alpha$ between it and $QW$ uses a non-$a$ edge along the slant from $Q$ to $W-bA$. The latter point would be straddled twice, once along this slant and once along the $b$ side from $W$. Hence only case II remains and the $DQ$ tile is the first down cell. Its edge from $Q$ along $-R$ has length $c$.

## 4. A forced strip

Put $Q_i=Q-i bR$, $W_i=W-i bR$. The two outside banks along $-R$ both start with non-$b$ edges, as just seen. Therefore every $b$ chain supplied on either of these lines has its vertices of strictly positive index less than $f$ straddled on that line.

We have the tile $Q_0 W_0 W_1$ with angles $\beta,\alpha,\gamma$. Suppose $Q_i W_i W_{i+1}$ is present, $0\le i<f-1$. The opposite bank across the slant $Q_iW_{i+1}$ cannot overrun either endpoint. At $Q_i$ the straddle along $-R$ blocks this if $i>0$, and the first down cell's $c$ edge along $-R$ blocks it for $i=0$. For $i=0$, orient $R$ horizontally with $S$ counterclockwise. The heading of $cS-bR$ is $\alpha+\beta$, so $-R$ lies strictly inside the half-plane that a straddling tile would occupy. At $W_{i+1}$ it is blocked by the $-R$ straddle. Purity gives one matching $a$ edge. A $\gamma$ at $W_{i+1}$ would give two such angles and a straight sector there, so the matching tile is $Q_i Q_{i+1} W_{i+1}$ with $\gamma$ at $Q_i$.

Now both ends of $Q_{i+1}W_{i+1}$ are straddled along $-R$, so the other bank of this $c$ is one $c$. The two tiles present at $W_{i+1}$ and its straight sector leave just $\alpha$. Thus $Q_{i+1}W_{i+1}W_{i+2}$ is forced. In particular $Q_{f-1}$ must lie in the target.

But $Q_{f-1}=(c-(f-1)b)R+bS$ requires $(f-1)b\le c+b/t$. Put $z=f-4\ge0$. Multiplying by the positive $c+b$ gives a contradiction since
$$
((f-1)b-c)(c+b)-bc=z^4+13z^3+55z^2+77z+3>0.
$$
This finishes the proof. $\square$

The [arithmetic check](d_one.py) tests the local angular decompositions, this polynomial identity and sample coordinates. The geometric proof, including the two run lemmas, is a manuscript argument.
