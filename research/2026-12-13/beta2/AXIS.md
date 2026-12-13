# An axis reaches f steps inside the remaining interval

Use [the height proof](HEIGHT_BOUND.md) and the notation of [the apex walk](BAND.md#4-the-walk-from-the-apex). Suppose the scale-two triangle tiles and
$$
 \frac{\sqrt5-1}{2}<\frac ef<\frac1{\sqrt2}.
$$
Let $D=\lfloor 2b/f\rfloor$. Then the walk must reach, in one order or the other, a point
$$
\boxed{fcA+tcB,\qquad 0\le t\le D-f<2e-f.}
$$
Here $A,B$ are the two inner unit rays. The $f$ steps on one axis need not be consecutive. If $D=f$, the walk begins with exactly the specified straight prefix of $f$ steps on $R$. In particular the central bank must contain $C_1^f$ there.

This result only constrains a potential tiling. The height bound alone can no longer give a contradiction by step $f$.

## Two budgets

In this interval $2e>f$, $\beta<\alpha$ and
$$
f\le D<2e.
$$
Indeed $1-(e/f)^2<e/f$ and $2\cos\alpha<2\cos(\pi/5)$. Also $2b/f$ is nonintegral by coprimality since $f>2$. Thus any point of the walk which fits is interior, and at most one run can have width at least $e$.

Stop when either direction has been used $f$ times. For a run along $A$ beginning after $x$ steps along $A$ and $y$ along $B$, give the followed bank the parameters
$$
 (h,n)=(\min(f-1-x,D-x-y),y).
$$
A run is tested only through width $\min(f-1-x,D-x-y)$. In particular each tested width is below $f$. At a turn to $B$ after a width $k$ the required depth on $B$ need be only
$$
 h'=\min(f-1-y,D-x-y-k).
$$
If the walk is already at height index $D$, the extra forced step itself is impossible and no new start is needed. A zero depth caused by reaching $f-1$ steps on the new axis means that the next step achieves the conclusion immediately.

For short runs with short supports the [separate allowances](LONG_RUN.md#1-separate-allowances) apply. A $B_2$ bridge uses the previous run of width $m$ on the new axis, with initial parameters $(h_0,x)$ where $h_0=\min(f-1-y+m,D-x-y+m)$, so $m+h'\le h_0$ and $x+k<f$. For a $B_1$ bridge use only its actual width and no earlier extension. A paired continuation gives a fresh start. The other bank is handled as in the height proof.

## The one long run

We detail why its local arguments still apply. The uses of $f-1$ in [the height proof](HEIGHT_BOUND.md) concern short-chain purity on a single line, available depth, or the number of steps *outside* the long run.

1. All short-chain tests stay below $f$. For each run of width $N$ we have $x+N\le f-1$. After $j$ vertical shortenings the remaining depth is at least $\min(f-1-x,D-x-y)-j\ge N-j$. The horizontal extension is at most $y<f$. All initial descriptions before this run have ordinary cost at most $x+y$.
2. At each long horizontal cover, the width $w\ge e$ and $x+y+j+w\le D$ give $x+y+j\le D-e<e$. Also $j+w\le h$, hence $j\le h-e$. Thus the early conflict test in Sections 1–2 is still available. The transposed index $i$ required for a mirror of total width $N$ is at most $N-e$. Its preceding cost plus width plus $i$ is therefore at most $D-e<e$. These are exactly the order conditions of Sections 3–5. The mirror support depth itself is less than $e$ since $N<f<2e$. Following a reset, charge the shifts already made before testing the smaller width. This proves two-bank continuation through every tested prefix as in Section 6.
3. In a long bridge after the run, let $u_0,m_0$ be the supporting cost and width, or zeros for a $B_1$ bridge. At a tested alignment $j$, $u_0+m_0+k+j\le D$. In particular $m_0+j\le D-e<e$. The exceptional mirror in Section 7 needs $u_0+m_0+s+i\le D-e<e$, since $s\le j$ and $i\le k-e$. The displacement allowance is at most $x+k<f$. Thus the long turn is covered.
4. If the long run supports a subsequent short bridge, its width $m$ and the number $s$ of strip levels satisfy $x+m+s\le f-1$ and $x+y+m+s\le D$, with $x,y$ taken at the beginning of that long run. These inequalities follow from the two restrictions in the choice of $h'$ at the return to its axis. Hence each shifted row has the required depth. Whenever $w\ge e$ at level $j\le s$ we again have $x+y+j\le D-e<e$. This proves the strip conclusion in Section 6 with at most $y$ extra edges. The short bridge displacement condition still follows from the counter on the other axis.

Thus every tested prefix forces a further step until one counter reaches $f$. Otherwise the walk would reach step $D+1$. At the first visit the other counter is at most $D-f$, proving the assertion. $\square$
