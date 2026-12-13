# A second moment and a two-coordinate potential

Use the refined component labels of [DOUBLE_FOUR_EDGE](DOUBLE_FOUR_EDGE.md), with $d=v-u$, $L=u+v$, $b=dL$, $a_0=u-d>0$ and $R=L/d$. The results here require neither alignment of currents nor a specific target scale. The attachment of a component always has refined coordinate zero. Use a separate cyclic factor $C_b$ for each component. At exponent $i+3n$ of the $a,c$ sides, with $i$ the component class and $\mu=-v/u\bmod b$, take increments $-\epsilon u\mu^n,-\epsilon v\mu^n$ for direction $\epsilon w^{i+3n}$ and zero for $b$ edges. We have $\mu^2=1$ and $u\mu=-v$, so these increments close on a tile. Whole-bank equality implies equality of increments, since after discarding the $b$ edges and dividing lengths by $u$ the side weights are $u,v$ modulo $b$. The phase $t$ is the local coordinate divided by $u$ modulo $L$. The endpoint-measure and tree arguments are as in [DOUBLE_THREE](DOUBLE_THREE.md). A small label means an active label whose whole descendant branch costs two units.

## 1. One small branch and its two jumps

A small branch has quotient $\pm x^h(1+x)$ and its four consecutive $Z$ coefficients are $\pm(-u,d,d,-u)$. Its jumps $\delta_{j,t}=P_t-Q_t$ vanish at every lower exponent if $h$ is in the class of the parent. Otherwise they have magnitudes $v,u$ with the same sign at two indices differing by three. This follows from (1) of [DOUBLE_THREE](DOUBLE_THREE.md), applied to individual refined labels.

At an active label with nonzero jumps write $j$ for the index with jump $\epsilon v$, $j'$ for the index with jump $\epsilon u$, $\epsilon=\pm1$. If the component class is $i$, put $j=i+3n$. Set $\mu=-v/u\bmod b$ so $\mu^2=1$. Normalize the **whole** refined coordinate of the component by multiplying by
$$
\epsilon\mu^{-n}\quad(j'=j+3),\qquad
\epsilon\mu^{1-n}\quad(j'=j-3).
$$
This makes the phase the original projected phase multiplied by $\epsilon$, since $\mu\equiv1\bmod L$. Call the normalized location of the active label $z$. Up to opposite pairs, at this label the lower arcs in the normalized coordinate are

| index | step $+u$ | step $-v$ |
|---|---:|---:|
| $j$ | $d$ | $u$ |
| $j'$ | $u$ | $0$ |

Indeed when $j'=j+3$ the signed hand counts at $j,j'$ are $\epsilon(d,-u)$ and $\epsilon(0,-u)$. For $j'=j-3$ they are $\epsilon(u,-d)$ and $\epsilon(u,0)$. The extra factor $\mu$ exchanges the two forward steps $u,-v$.

Assume the normalized phase is $L-s$ with $1\le s<L$. Write
$$
z=Lx-us\pmod b,\qquad 0\le x<d.
$$

**Second moment.** Suppose this is the only nonattachment label with nonzero signed hand counts at $j'$. Reindex that exponent's phase by multiplying the original phase by $-\epsilon$, swapping $P,Q$ for a reversal. Put $J^*=-\epsilon J_{F,j'}$ and let $q$ denote $Q_0$ after this reindexing. Then
$$
n_{j'}=L^2J^*+2Lq+2su,\qquad x+q+uJ^*\equiv0\pmod d. \tag{17}
$$
This does not require alignment. The count follows by the exact recurrence, since the reindexed jump at $s$ is $-u$. For the congruence use zero endpoint measure of the arcs at $j'$ in the refined coordinate, tested against the square. The sum of twice the starting coordinate times the step is $2zu^2$ modulo $b$ because the attachment has coordinate zero and all remaining steps cancel in opposite pairs. Each squared step is $u^2$ modulo $b$. Thus $n_{j'}+2z=0\bmod b$. For odd $b$, substituting the formulas and using $L=2u+d$ gives (17).

For even $b$, both $u,v$ are odd. The square of a residue modulo $b$ is well defined modulo $2b$. Each step of magnitude $v$ has square $u^2+b$. At index $j'$ the number of such steps has parity $J^*$: it counts one hand, whose signed sum is $d s_{j'}+vJ_{F,j'}$ or $d s_{j'}-uJ_{F,j'}$, and $d$ is even. Hence $n_{j'}+2z+bJ^*=0\bmod 2b$ after division by $u^2$. Substitution again gives (17).

## 2. A potential on the refined labels

For a normalized coordinate $z$ let $t=z/u\bmod L$ with $0\le t<L$. Consider the square
$$
z=-uX-vY\pmod b,\qquad 0\le X,Y\le d,\quad X,Y\in\mathbb Z .
$$
Inside it $t=Y-X\bmod L$. The difference $Y-X$ is uniquely determined because $2d<L$. Having fixed that difference the coordinates are determined modulo simultaneous translation by $d$, so the only ambiguity is the origin $(0,0)=(d,d)$ in labels. Define
$$
g(z)=\frac{2L}{d}\min(X,Y)\big(d-\max(X,Y)\big)
$$
on the square, and zero elsewhere. Put $f(z)=t(L-t)+g(z)$. Multiplication by $\mu$ preserves $f$: it sends $(X,Y)$ to $(d-Y,d-X)$. Negating a label also preserves $f$, by $(X,Y)\mapsto(d-X,d-Y)$. Thus all the normalizations in Section 1 use the same test function.

For either step magnitude $e=u,v$ we have
$$
f(z+e)+f(z-e)-2f(z)\ge-2. \tag{18}
$$
At a point outside the square or on its boundary, $g$ is nonnegative and vanishes there. At an interior point its second difference in either coordinate is zero except on the diagonal $X=Y$, where it is $-2L$. The projected term has second difference $-2$ except at phase zero, where it is $2L-2$. This proves (18).

At a small branch in the normalization of Section 1, call its label **covered** if $1\le s<d$ and $z$ lies in the square. In terms of $x$ from (17) the missing values are just
$$
1\le x\le s-1.
$$
Indeed for phase $L-s$ the square requires $X=Y+s$ and $x\equiv-Y\bmod d$. At a covered label the increase of $g$ along the listed unpaired arrows is
$$
\frac{2L}{d}\big(vY+u(d-X)\big)\ \ge\ \frac{2L}{d}u(d-s). \tag{19}
$$
The two forward steps decrease $X$ and increase $Y$ respectively, and both moves stay in the square since $X>Y$.

## 3. A universal counting inequality

Use any common normalization throughout a component, with coordinates related to the original ones by a sign and a power of $\mu$. Write $A_{j,z},B_{j,z}$ for the original signed hand counts at a refined label $z$ in this normalization. At each index and label remove opposite pairs of the same hand, leaving $|A_{j,z}|+|B_{j,z}|$ arrows with their actual normalized steps $e\in\{u,-u,v,-v\}$. Call the resulting multiset $\mathcal U_{j,z}$. For **any** set $S$ of lower exponents the following inequality holds:
$$
\boxed{
\sum_{j\in S}n_j\ \ge\
L\sum_{j\in S}(|A_{j,0}|+|B_{j,0}|)
+\sum_{j\in S}\sum_{z\ne0}\ \sum_{e\in\mathcal U_{j,z}}
\big(1+f(z+e)-f(z)\big).
} \tag{20}
$$
Here zero means the attachment itself, not the entire zero phase. In fact the first term can use the full raw number of arcs starting at the attachment. For the proof sum $1+f(z+e)-f(z)$ over all lower arcs at the selected exponents. This equals their count by zero endpoint measure at each exponent. Every opposite pair contributes nonnegatively by (18). Every arrow out of the attachment contributes exactly $L$, since $f(0)=0$ and $f(\pm u)=f(\pm v)=L-1$.

In particular suppose there is just one nonattachment label with nonzero signed hand counts, having the two jumps of Section 1. In its normalization take $S$ to contain both affected indices, and let $U_0=\sum_{j\in S}(|A_{j,0}|+|B_{j,0}|)$. At phase $L-s$ each unpaired arrow has projected contribution $2s-L$, since all are forward and the projected part of $f$ is $t(L-t)$. Thus at a covered label,
$$
\sum_{j\in S} n_j\ \ge\
L U_0+L(2s-L)+\frac{2L}{d}u(d-s). \tag{21}
$$
The same formula holds at $s=d$ with the last term zero. Indeed $Y-X=-d$ is then possible only at $(d,0)$, where $g=0$, and at all other labels on that phase $g$ also vanishes.

## 4. Combining the test with projected current counts

For each selected exponent choose either cyclic orientation, reversing indices and swapping $P,Q$ together if desired. In this notation a step of sign $\rho=\pm1$ starting in phase $t$ contributes $(L-2t)\rho$ to one plus the change of the projected term, with an extra $2L$ for a backward step from phase zero. If no active label projects to zero, (20) gives the exact projected recurrence lower bound with the extra $2LQ_0$ dropped, and with the changes in $g$ of the unpaired arrows added. Indeed all unpaired arrows away from the attachment are then in nonzero phases. At the attachment the first term in (20) dominates $L(P_0-Q_0)$, since any other labels in phase zero have vanishing signed counts. Invariance of $f$ makes the local normalization in Section 1 legitimate separately at each active label.

Equivalently, the projected expression with $2LQ_0$ dropped is
$$
L^2J-2\sum_{t=1}^{L-1}t(P_t-Q_t),
$$
where $J$ is the current in the chosen orientation. At an uncovered label outside the square $g$ vanishes and each unpaired increment of $g$ is nonnegative. Exponents outside $S$ can retain their exact projected counts, including $2LQ_0$, independently of (20).
