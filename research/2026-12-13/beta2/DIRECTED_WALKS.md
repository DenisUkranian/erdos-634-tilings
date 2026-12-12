# Two lattice walks without a direction bound

Use $0<e<f$ coprime, $a=ef$, $b=f^2-e^2$, $c=f^2$, $P=b+2c$, $L=2eP$. Write $z=\exp(i\delta)$ with $z+z^{-1}=e/f$, $0<\delta<\pi/2$. Set $O=2ec+2fbz$ and $R=L$. The triangle $0RO$ is $T_2$ with its base horizontal. The coordinate $y$ of $x+yz$ is vertical height divided by $\sin\delta$.

**Theorem.** Any tiling of $T_2$ admits two directed walks on tile edges, one from $O$ to $0$ and the other from $O$ to $R$. These are paths of whole edges drawn from a prescribed six-type list for each side. All vertices on the first lie in $f\mathbb Z+fz\mathbb Z$, and all vertices on the second in $L+f\mathbb Z+fz^{-1}\mathbb Z$. The walks need not be disjoint. Every shared vertex is at one of the levels

$$
y=2fb-jf^2,\qquad 0\le j\le\lfloor 2b/f\rfloor.
$$

Both walks begin along the same edge of length $c$, running from $O$ down to $y=2fb-c$. For either walk, let $u$ be the number of downward steps with vertical decrement $a$ minus the corresponding upward count, and $v$ the analogous quantity for $c$. There exists an integer $i$ with

$$
u=fi-2e,\qquad v=2f-ei .
$$

In particular, if $e>2f/3$ and the walk is nonincreasing in height, it contains exactly $2(f-e)$ descending steps of each length. Here the lengths refer to the increments of the coordinate $y$. No monotonicity assumption is made in the theorem.

## Proof

All tile edges have directions $z^k$ up to sign, with $k$ integral. This follows by moving across positive-length contacts from the base using the three angles $\pi-2\delta,3\delta-\pi,\pi-\delta$. Distinct indices give distinct directions, since $z$ is not a root of unity. Orient tile boundaries counterclockwise. Select only edges with **strictly positive** direction index and take the sum of the signed endpoint measures, end minus start. Whole sides may make partial contacts, since subdivision leaves the endpoint measure unchanged. The sum over tiles is exactly $[0]-[O]$, the endpoint measure of the left leg. In fact $-O=2f^3 z^3$ and $O-R=2f^3 z^{-3}$.

Each tile has exponents $k,k+2s,k-s$ on its $b,c,a$ edges, where $s=\pm1$. All its direction vectors have a common sign relative to $b z^k,c z^{k+2s},a z^{k-s}$ by the triangle identity $b+cz^2+az^{-1}=0$. To see which tiles contribute, discard a tile if it has zero or three selected sides. Replace two selected sides by the reversed unselected side, preserving the signed endpoints. The following list gives every remaining arrow up to reversal.

| $k$ | $s$ | Displacement up to sign |
| ---: | ---: | --- |
| $1$ | $+1$ | $a$ |
| $2$ | $-1$ | $c$ |
| $1$ | $-1$ | $cz^{-1}=a-cz$ |
| $-1$ | $+1$ | $cz$ |
| $0$ | $+1$ | $cz^2=az-c$ |
| $0$ | $-1$ | $az$ |

Each displacement belongs to the first lattice. A finite directed graph of these arrows has excess outdegree one at $O$, excess indegree one at $0$, and equal indegree and outdegree elsewhere. Therefore a directed path from $O$ to $0$ exists. Intersections away from arrow endpoints are immaterial. Apply the same argument after reflection $p\mapsto L-\bar p$ for the second walk.

For a shared vertex, writing $y=fv$ gives $x\equiv0\pmod f$ and $x\equiv L-ev\pmod f$. It follows that $v\equiv 2b\pmod f$. The level constraint follows from containment.

At the apex of angle $3\alpha$, the angle equation and irrationality force exactly three copies of $\alpha$. In order from the left leg to the right leg the four rays have exponents $3,1,-1,-3$. The unique contributing tile is the middle one, whose two incident sides at the apex are $b,c$. Its arrow follows the $c$-edge from the apex. Reflection selects the same geometric edge. Thus neither walk can choose another initial arrow. Adding the increments down either walk gives $au+cv=2fb$, yielding the displayed parametrization by coprimality. For $e>2f/3$ nonnegative $u,v$ give $2e/f\le i\le 2f/e$, forcing $i=2$.

## A constraint after any initial common path

A step of height $a$ on either path from a shared vertex cannot reach another shared vertex since $f^2\nmid a$. A path can return to the common lattice using nonhorizontal steps only if its net number of $a$-steps between the two common levels is divisible by $f$. This follows from the same height equation and applies even if it reverses direction in between.
