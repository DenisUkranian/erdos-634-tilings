# An exact filling criterion for the W frame

**Research manuscript · 13 December 2026**

At the first undecided scale of W one might try keeping the first two cuts of [Bonfioli's layout](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/paper/erdos634_v3W2.tex) and completely rearranging the other pieces. We prove a limitation valid for any number of pieces, with arbitrary T-junctions. It applies when every remaining tile has its $a,c$ edges parallel to the two axes of the remaining region, in either order. The criterion also gives a direct construction.

**Scale three.** The [component argument](W_REMAINDER.md) removes the restriction on tile directions at this scale for $1/2<e/f<2/3$, as long as the two initial regions are retained.

## 1. Two triangles in oblique coordinates

Let $0<e<f$ be coprime integers, $a=ef,\ b=f^2-e^2,\ c=f^2$. Choose coordinate vectors of length $f$ meeting at angle $\beta$ opposite $b$ in the tile $(a,b,c)$. For integers $v>0,\ s\ge0$ with $fs\le ev$ take
$$
 H_v=\operatorname{conv}\{(0,0),(fv,0),(0,ev)\},\qquad
 V_s=\operatorname{conv}\{(0,0),(es,0),(0,fs)\}.
$$
Fill the closure of $H_v\setminus V_s$. Allow any translates, half-turns and axis exchanges of $H_1,V_1$. These are exactly the congruent tiles with $a,c$ along the two axes, since the included angle is $\beta\ne\pi/2$.

**Theorem.** Such a filling exists exactly when
$$
 \boxed{s=0\quad\text{or}\quad v\ge e+f\left\lceil s/e\right\rceil.} \tag{1}
$$

**Necessity.** Assume $s>0$. Fill the missing $V_s$ by the standard grid of $V_1$ and its half-turn. In the completed $H_v$, every diagonal in the interior pairs with an entire equal edge. Indeed neither diagonal is parallel to an axis, and the two slopes $-e/f,-f/e$ are distinct. Along a maximal connected interior chain of collinear diagonal edges, both sides partition the same segment into lengths $b$. Thus the breakpoints agree from one end to the other. Isolated vertices of other edges do not affect the two partitions. The outer diagonal has no collinear continuation inside by convexity.

Consequently each interior pair makes an axis-parallel rectangle of coordinate size $f\times e$ or $e\times f$. Call the latter vertical. The diagonal of the outer boundary forces the usual $v$ half-cells. After taking them out, the rectangles fill precisely the staircase of cells
$$
 [if,(i+1)f]\times[je,(j+1)e],\qquad i,j\ge0,\quad i+j\le v-2
$$
with integral $i,j$. It contains the following prescribed vertical cells from the added triangle, including those completed along its diagonal:
$$
 [ie,(i+1)e]\times[jf,(j+1)f],\qquad i,j\ge0,\quad i+j\le s-1. \tag{2}
$$
Here and in the argument below, rectangularity refers to coordinates in the oblique basis.

The height on the left is $(v-1)e$. The vertical rectangles there have total count divisible by $e$, because each has height $f$, all other heights are $e$ and $(e,f)=1$. There are at least $s$ by (2). Thus the highest of them has top at height at least $ef\lceil s/e\rceil$.

Every horizontal slice away from vertices has width divisible by $f$, so it crosses a multiple of $f$ vertical rectangles. In fact the number of vertical rectangles **starting at each given height** is divisible by $f$. The jump at height $y$ equals the number starting there minus the number starting at $y-f$. Induct from the bottom through the finite list of starts. This argument allows nonintegral coordinates.

Apply this to the bottom of the highest vertical rectangle on the left. At least $f$ vertical rectangles of width $e$ end together at its top. Just below that top, the staircase width is at most $f(v-f\lceil s/e\rceil)$. It must be at least $fe$, proving (1).

**Sufficiency.** If $s=0$ take the ordinary grid. Otherwise begin with the horizontal grid of $H_v$. For each $k\ge0$ with $kf<s$ set $j_k=\lceil(s-kf)/e\rceil$. Exchange the horizontal rectangles for vertical ones in the blocks
$$
 [kef,(k+1)ef]\times[0,j_k ef].
$$
Each block is a union of whole cells in both grids. Its upper right corner belongs to $H_v$ because $(k+1)e+j_k f\le v$. This holds at $k=0$ by (1) and then the left side decreases, since $j_k$ drops by at least one at each step. In particular these blocks avoid the exposed outer half-cells. Every rectangle in (2) is in the block with $k=\lfloor i/f\rfloor$, since $j+1\le s-i\le s-kf\le ej_k$. Split the rectangles along the negative-slope diagonals. The prescribed $V_s$ can now be removed exactly. This proves (1). $\square$

## 2. Applying the criterion to W at every scale

In the [W frame](EXTERNAL.md#one-undecided-scale-at-most-for-w) use Bonfioli's coordinates along $PO,PB$ (unit vectors with inner product $e/(2f)$). The outer vertices and points for an integral first cut $0\le ft\le eM$ are
$$
 O=(fbM,0),\quad A=(0,-ef^2M),\quad B=(0,ebM),\quad P=(0,0),
$$
$$
 P_2=(bet,0),\quad P_3=(0,-e^2ft),\quad Q=(0,fbt).
$$
Keep the large triangle $OAP$ minus its corner $PP_2P_3$, and the triangle $P_3P_2Q$. These have the standard fillings since their scales are $fM,et,ft$ respectively, with zero pieces omitted. The remainder has vertices $Q,B,O,P_2$ in cyclic order, allowing coincidences. Use the vectors $(f,-e),(e,-f)$ as the axes of Section 1. Each has length $f$ and the cosine of the angle between them is $e(3f^2-e^2)/(2f^3)=\cos\beta$. Translating the origin gives
$$
 Q=(0,fs),\quad B=(es,0),\quad O=(fv,0),\quad P_2=(0,ev),\qquad
 v=fM-et,\quad s=eM-ft.
$$
Indeed $ev-fs=bt$, and applying the two axis vectors to the differences from $Q$ recovers the original coordinates.

For $s>0$, (1) now reads
$$
 f\lfloor ft/e\rfloor-et\ge e
 \quad\Longleftrightarrow\quad (f-e)t\ge e.
$$
For the equivalence write the left side as $(f-e)t+f\lfloor (f-e)t/e\rfloor$. Thus **some** integral first cut of this type works if and only if
$$
 \boxed{f\mid M\quad\text{or}\quad(f-e)\lfloor eM/f\rfloor\ge e.} \tag{3}
$$
Divisibility is exactly the case $s=0$. Otherwise use the largest allowed $t$.

In particular if $2e>f$ and $d=f-e\ge2$, put $k=\lceil f/d\rceil$. At $M=k$ one has $1<kd/f<2$ and $\lfloor ek/f\rfloor=k-2$. Hence $d(k-2)<e$, and $f\nmid k$. No such filling works. At $k+1$ the cut $t=k-1$ works, since $d(k-1)>e$ and $f(k-1)\le e(k+1)$ by $(k+1)d\le2f$. Increasing $M$ preserves feasibility with the same cut. At scale three this rules out the entire range $1/2<e/f<2/3$ in this frame. For example $(e,f)=(5,8)$ and $M=3$ give the count $927$. At $t=1$ the remaining region has $v=19,s=7$ and would require $v\ge21$.

The threshold for the six-piece layout was already established by Bonfioli. The argument here allows arbitrary arrangements in the specified directions after the initial cut, with no assumption that the other four pieces or their interfaces are present. An unrestricted tiling could change the first cut or use other directions. In particular this does not exclude 927 or any other count from the [residual family at scale three](GAPS.md).

[Reproducible check](w_notch_check.py) compares the criterion with 855 small exact covering problems and tests the block construction and formula (3) on 115,835 first cuts. The geometric proof above is independent of the check.
