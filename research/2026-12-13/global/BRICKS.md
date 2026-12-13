# Which fillings can improve the theta notch?

Let $1\le e<f$ be coprime integers and write
$$
a=ef,\qquad b=f^2-e^2,\qquad c=f^2,\qquad d=f-e.
$$
Write $\tau$ for the triangle of side lengths $a,b,c$. In [Bonfioli's chart][chart] the squared physical length of a vector $(u,v)$ is
$$
Q(u,v)=b^2u^2-e^2buv+a^2v^2.
$$
Thus the three vectors $U=(1,0), V=(0,1), D=(-1,1)$ have lengths $b,a,c$. Let $n,w,k$ be positive integers with
$$
p=wf\ge en,\qquad H=kb/f\ge en.
$$
Consider the closed region
$$
R=\{0\le u\le p,\quad 0\le v\le H,\quad u+v\ge en\}.
$$
This is the region [rReg2][region] with $w=M+k-s$ and $j=k/f$. Indeed, substitute $(M-u/f+fv/b,k-fv/b)$ for the apex coordinates in its five inequalities, using [the definition of $c_5$][c5]. The last left side becomes $f^2M+(2f^2-e^2)k-f(u+v)$.

## Exact criterion for a class of fillings

Allow any finite dissection with disjoint interiors into pieces of the following two kinds, allowing T-junctions.

* A translate of the triangle with vertices $0,U,V$ or of its half-turn. Integer dilates in these directions can be subdivided into such triangles.
* A parallelogram spanned by positive integer multiples of two sides issuing from one vertex of a congruent copy of $\tau$. Its orientation is arbitrary and reflections are allowed. It has a rectangular array of cells in its own coordinates, each cell formed by two tiles.

This includes the [column pieces][columns] and [red rows][red] of the band construction. The permitted parallelograms can have directions outside the chart.

**Theorem.** The region $R$ admits such a dissection if and only if
$$
\boxed{
 f\mid k
 \quad\text{or}\quad
 \left(e\mid w\ \text{ and }\ ekb-e^2nf\in a\mathbb Z_{\ge0}+b\mathbb Z_{\ge0}+c\mathbb Z_{\ge0}\right).
}
$$

### Necessity

Take the free product of the additive groups $\mathbb R/e\mathbb Z$ and $\mathbb R/f\mathbb Z$. Denote their elements by $X(l)$ and $Y(l)$, where $l$ is reduced in the corresponding quotient. Give each directed segment a label according to its **physical** length $l$.

| Positive direction | Label |
| --- | --- |
| $U$ | $X(l)$ |
| $V$ | $Y(l)$ |
| $D$ | $X(-l)$ |
| Any other line | Identity |

The reverse label is the inverse. Subdividing any segment preserves its ordered product, including at nonintegral points.

For the triangle $0,U,V$ the boundary product is
$$
 X(b)X(-c)Y(-a)=1
$$
because $b-c=-e^2$ and $f\mid a$. The half-turn also has product one.

The boundary word of a parallelogram is a commutator. Only the pairs of lines $U,V$ and $D,V$ could give factors that do not commute. The three angles of $\tau$ are distinct, since $c$ is largest and $a=b$ would make $e/f$ an irrational quadratic root. Consequently the three angles between the corresponding unoriented side lines are distinct as well. Two equal line angles would require equal or supplementary triangle angles.

* For $U,V$, the incident tile sides have lengths $a,b$ in some order. The multiple of $a$ has trivial label in either factor.
* For $D,V$, the incident lengths are $c,a$ in some order. Both are multiples of $f$, so the side along $V$ has trivial label.

Every allowed piece therefore has trivial boundary product. The product around a dissected disk is then trivial. Indeed, subdivide all interfaces at their vertices. The labels define a homomorphism from closed edge walks based at a vertex to the group, with backtracking removed. Killing each face boundary leaves the fundamental group of the disk, which is trivial. This argument preserves the order of the factors.

Add the missing corner $u+v\le en$ of the parallelogram back as a triangle of scale $en$. The completed boundary word, starting at the origin and proceeding along $U$, is
$$
 X(wfb)\,Y(ekb)\,X(-wfb)\,Y(-ekb).
$$
If both initial factors are nonidentity this is a reduced word of length four in a free product. Hence $e\mid wfb$ or $f\mid ekb$. Coprimality gives $e\mid w$ or $f\mid k$.

Independently, the side of $R$ on $u=0$ has length $a(H-en)=ekb-e^2nf$. It is a union of whole tile sides after subdividing the pieces, and has length zero if absent. This proves the necessary arithmetic condition.

### Sufficiency

If $f\mid k$, both $p$ and $H$ are integers. Use the unit chart grid split along the diagonals parallel to $D$, omitting the corner of integer scale $en$.

Otherwise suppose $e\mid w$ and
$$
 ekb-e^2nf=xa+rb+mc,\qquad x,r,m\in\mathbb Z_{\ge0}.
$$
Here is the geometric filling of [Bonfioli's band][band]. Set $\mu=mc/a$, $V_1=en+x+\mu$. Then $H=V_1+rb/a$. Tile the top strip $V_1\le v\le H$ by parallelogram cells of steps $(a/b)U,(b/a)V$. These have the incident lengths interchanged at the same angle. Their counts are $pb/a=wb/e$ and $r$.

Below it, first use a column of width $en$, then columns of width $e$ to fill the remaining width $p-en$. Within a column of width $L$ let $z$ measure horizontal distance in chart units from its left edge.

* The triangle $z+v\le L$ is omitted in the first column and filled by the unit grid in all the others.
* Fill $L\le z+v\le L+\mu$ by a parallelogram array with steps $(a/c)D,(c/a)V$. These too interchange the incident lengths at their common angle. The counts are $Lc/a=Lf/e$ and $m$.
* Above that strip and below $v=L+\mu$ is a half-turned triangle of scale $L$. The remaining rectangle has width $L$ and height $en+x-L$, both integers. Fill both by the unit grid.

Zero-width or zero-height pieces are omitted. These regions have disjoint interiors and exhaust $R$.

## Consequence for the seed scale

Consider precisely the [positive-residue frame][np] of [the generalized notch theorem][gn]. Besides $t=M+k$, $w=t-s$ and the preceding size bounds it requires
$$
n\ge1,\quad e\le dn,\quad fn\le eM,\quad
0<k<s<t,\quad e\le d(s-k),\quad f\nmid eM.
$$
The required tile count in $R$ follows by area, since twice its chart area equals $2wk b-(en)^2$ and the chart area of one tile is $1/2$.

Let $n_0=\lceil e/d\rceil$, and put
$$
M_0=\max\{\lceil fn_0/e\rceil,n_0+\lceil en_0/f\rceil\},\qquad
U_0=M_0+f\lceil en_0/b\rceil.
$$
Write $B(e,f)$ for the minimum scale of the [band recipe](THETA_FRAME.md), equivalently the least $M+k$ satisfying the displayed frame constraints and the second alternative of the theorem.

If $e\mid w$, the side-length identity supplies the entire remaining hypothesis of the band theorem, so $t\ge B(e,f)$. If $f\mid k$, then $k\ge f\lceil en_0/b\rceil$ by $H\ge en$. Also $w\ge\lceil en_0/f\rceil$ and $M=w+(s-k)\ge w+n_0$, hence $M\ge M_0$. Thus $t\ge U_0$.

For $e\ge2$ both bounds are attainable as seeds in the stated class. The band bound follows by the sufficiency argument at its minimizing parameters. For $U_0$, take $n=n_0$, $M=M_0$, $k=f\lceil en_0/b\rceil$, $s=k+n_0$. The inequalities follow immediately. For $d\ge2$, $n_0\le\lceil e/2\rceil<e$ implies $\lceil fn_0/e\rceil<f$ and $n_0+\lceil en_0/f\rceil\le e+1<f$. For $d=1$, $M_0=2e$ is not divisible by $f=e+1$. Hence the residue condition holds. This also follows from [Bonfioli's residue lemma][rho].

Consequently the minimum seed scale among these fillings of this frame, for $e\ge2$, is exactly $\min(B(e,f),U_0)$. For $e=1$ the second alternative applies automatically whenever $R$ is filled, since $e\mid w$ is automatic. Thus the positive-residue frame starts at $B(1,f)=2f+1$. [The separate zero-residue case][one] already gives $2f$.

The [reflected construction for the full parallelogram](CHART.md) explains why the removed corner matters. The obstruction concerns the filling of this one region. It permits arbitrary arrangements of the listed pieces and imposes no grid alignment between them. It does not exclude a tiling using unpaired tiles in other orientations or a different frame.

[chart]: https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/ThetaOddEChart.lean#L29-L31
[region]: https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/ThetaNotch2Ass.lean#L41-L44
[c5]: https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/ThetaNotch2NP.lean#L40-L43
[columns]: https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/ThetaOddECol.lean#L4-L9
[red]: https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/ThetaOddERG.lean#L38-L58
[band]: https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/ThetaOddEBand.lean#L33-L37
[np]: https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/ThetaOddENP.lean#L24-L51
[gn]: https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/ThetaOddEMain.lean#L267-L276
[rho]: https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/ThetaNotch4Rho.lean#L105-L122
[one]: https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/lean/Erdos634/Draft/ThetaNotch4Rho.lean#L124-L163
