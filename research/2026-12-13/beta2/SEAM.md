# A leg-parallel seam starting on the base

Use the notation of the [corner theorem](CORNER.md). Let $O$ be the left foot, $X$ a point on the base at distance $ma$ from $O$, with $0\le m\le2f$. Suppose a straight tile seam starts at $X$ in the direction of the left leg. Read the right bank of this seam away from $X$. Use the same convention for a leg when $m=0$.

**Lemma.** If the first $j$ edges on this bank all have length $a$, with $1\le j\le e$, and there is a further edge on that bank, then that edge starts with angle $\beta$. In particular it cannot have length $b$. More generally, the first $b$ along this bank cannot occur after at most $e$ edges $a$ without an intervening $c$.

The initial wedge between the seam and the base to the right is $\beta$ and hence consists of a unique tile. Use the seam as horizontal axis with unit $a$, and the base to the right as vertical axis with unit $c$, reflecting the picture if necessary. The seam supplies the filled lower bank and horizontal continuation required in Section 2 of the corner theorem at each junction up through the $j$-th. The opposite bank may have different subdivision points. This does not affect the filled half-plane there. The target base supplies the vertical boundary. With $p=a$, each prefix of width at most $j\le e<f$ therefore forces its final down cell and the next beta start. Induction gives the asserted orientations for the entire initial run and the next edge.

For completeness, the necessary clearance in this shifted frame follows from
$$
 \frac{ma+yc}{2eP}+\frac{xa}{2fc}<1
 \qquad (x,y\ge0,\ x+y\le e+1).
$$
By linearity it suffices to check the two endpoints on $x+y=e+1$. For $x=0$ use $ma+(e+1)c\le(3e+1)c\le4ec<2eP$. For $y=0$ use $ma/(2eP)<1/2$ and $(e+1)a/(2fc)\le e/(2f)<1/2$. All applications of the down-cell rule stay within this range.
