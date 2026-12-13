# Extending the scale-four exclusion

**Theorem.** If $\Omega_4$ can be tiled, then $R\le7/2$, or equivalently $5v\ge9u$.

Use the notation, component identities, reflection calculation and single-label estimate from [the scale-three](DOUBLE_THREE.md) and [scale-four](DOUBLE_FOUR.md) proofs. Only the range
$$
7/2<R\le4
$$
remains to consider. The component arguments needed below do not assume $R>4$.

## 1. Alignment

The total cost is sixteen, with at least three root branches. Every subtree costs at least two and at most twelve, so $p\le5$. Replace the table in Section 1 of the scale-four proof by the one using the smallest positive integer of the required parity strictly above $7r/(2(p+1))$.

| $r$ | $p=0$ | $1$ | $2$ | $3$ | $4$ | $5$ | minimum of $k+2p$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| 1 | 5 | 3 | 3 | 1 | 1 | 1 | 5 |
| 2 | 8 | 4 | 4 | 2 | 2 | 2 | 6 |
| 3 | 11 | 7 | 5 | 3 | 3 | 3 | 9 |
| 4 | 16 | 8 | 6 | 4 | 4 | 4 | 10 |
| 5 | 19 | 9 | 7 | 5 | 5 | 3 | 11 |
| 6 | 22 | 12 | 8 | 6 | 6 | 4 | 12 |
| 7 | 25 | 13 | 9 | 7 | 5 | 5 | 13 |

For $r\ge8$ the bound $k>28/(p+1)$ suffices. The last column again applies to total winding by the same inequality $B(r)+B(s)-2\ge B(r+s)$ for $r,s>0$, keeping thirteen as the cap. Thus even total winding greater than four requires one branch of winding six and cost twelve. The only way to attain this is $r=6$, $p=2,3$ and every active branch of cost two. Indeed the other splits of six already have lower bounds $11+5-2$, $10+6-2$ and $9+9-2$.

Each cost-two active branch has $Q_D=\pm x^h(1+x)$ as in Section 3 of the scale-four proof, so $\sum_j|\delta_{j,t}|\le L$. Even before alignment one can reverse indices by the sign of each current in the proof of (5), obtaining $\sum X_i=6$, $k\ge(R/6)\sum X_i^2$, with each active $X_i\le1$. Consequently $k\ge(R/6)((6-p)^2+p)>12-2p$ for $p=2,3$. This is impossible. From now on the total winding is four and all currents are aligned.

## 2. Refining the reflection bound

For each active label put $\zeta_t=\min(t/L,1-t/L)$. Let $m_t=a_t$ for $t>L/2$ and $m_t=-a_t$ otherwise. This is the integer contributing to the first jump in the reflection calculation. For $0<y<1/2$ write
$$
S(y)=\sum_{\zeta_t\le y} m_t.
$$
In this notation that calculation gives
$$
\frac{k}{R}=r-\sum_t b_t+2H-2\int_0^{1/2} S(y)\,dy,\qquad
S(y)+\sum_{\zeta_t\le y} b_t\le 2H+2ry,\qquad H\ge0. \tag{7}
$$
Sums here are over active labels. These relations still hold if we replace the $b_t$ by any larger values and increase $H$ by half the total increase. This convention is used only in lower bounds.

Call an active label *small* when its branch costs two. Then $|a_t|\le1$ and $|b_t|\le1/R$ by the jump calculation for a cost-two leaf.

**All labels small.** If all $p$ active labels are small and $1\le p\le r$, replace every $b_t$ by $1/R$ in (7). Then $S(y)\ge n$ for an integer $1\le n\le p$ requires $2H+2ry\ge n(1+1/R)$, since at least $n$ labels must have been used. Integrate the resulting upper bounds on the indicators of these events to obtain
$$
k\ge rR-p+2RH-\frac Rr\sum_{n=1}^p [r+2H-n(1+1/R)]_+
  \ge rR-p-\frac Rr\sum_{n=1}^p [r-n(1+1/R)]_+ . \tag{8}
$$
Here $[z]_+=\max(0,z)$, and the last inequality uses $p\le r$. The values needed are

| $r$ | $p=1$ | $2$ | $3$ | $4$ |
|---:|---:|---:|---:|---:|
| 2 | $(3R-1)/2$ | | | |
| 3 | $(7R-2)/3$ | $2R-1$ | $2R-2$ | |
| 4 | $(13R-3)/4$ | $(11R-5)/4$ | $(5R-3)/2$ | $(5R-5)/2$ |

**One additional label.** Suppose $h$ labels are small and a single further label has $b_t\le 3/R$. Replace the $b$ values by these upper bounds. Then $S(y)\le\lfloor 2H+2ry\rfloor$. Where this floor is at least $h+1$, the upper bound can be reduced to $\lfloor 2H+2ry-3/R\rfloor$: either the additional label has been used, or $S(y)\le h$ and the reduced bound is still at least $h$. For $r\ge h+1$ this saves at least $(r-h-1)3/(2rR)$ in the integral. Indeed $2H+2ry$ runs over an interval of length $r$ starting at a nonnegative number, and the two floors differ on a set of length $3/R$ per unit interval. Discarding the portion below $h+1$ can lose at most $(h+1)3/R$ of this length. Hence
$$
k\ge \frac{r+1}{2}R-h-\frac{3(h+1)}r . \tag{9}
$$

## 3. Bounding the effect of a subtree

For a union $D$ of whole subtrees put $Q_D=\sum_j q_j x^j$, and define three signed sums
$$
E_i(D)=\sum_{j\equiv i\bmod3}(-1)^j q_j.
$$
All indices in this section are taken modulo three. The sum of the $E_i$ is minus the winding $W(D)$. For a branch $D$ on a label $t$ of a parent of class $i$, equation (1) of the scale-three proof gives
$$
b_t=-W(D)-E_{i+2}(D)/R. \tag{10}
$$
Indeed, sum the consecutive differences for $\delta_{j,t}$ with alternating signs.

Suppose $D$ starts with component $F$ of class $i$, cost $k$ and winding $r$. In the next two formulas the sums over $t$ concern the branches **below** $F$. Then
$$
\begin{aligned}
|E_i(D)-E_{i+1}(D)|&\le D_0,\\
D_0&=\frac1d\sum_j(P_0+Q_0)= k+R\sum_t m_t(1-2\zeta_t).
\end{aligned}\tag{11}
$$
To verify the first inequality, sum $(A_{j,0}+B_{j,0})/d$ over $j$ with alternating signs. For $F$ itself use $A_j+B_j=d(2s_j+J_{F,j})$. For a branch on $t\ne0$, subtract $A_{j,t}+B_{j,t}$ using (1), so its contributions are the sums of $[x^{j+2}]Z_{D(F,t)}+[x^{j+1}]Z_{D(F,t)}$ divided by $d$. Expansion of $Z=- (ux^2-vx+u)Q$ gives exactly the terms in (11). Finally
$$
n_j=L(P_0+Q_0)+\sum_{t=1}^{L-1}(L-2t)\delta_{j,t}
$$
by the recurrence in the original indexing. Sum over $j$ to obtain the formula for $D_0$. In particular $D_0\le k+R\sum|a_t|$, strictly when some $a_t\ne0$. The starting component itself contributes zero to $E_{i+2}$. Hence
$$
\max(|E_i(D)|,|E_{i+1}(D)|)\le \tfrac12(D_0+W(D)+|E_{i+2}(D)|). \tag{12}
$$

Here are the needed bounds. In descriptions of whole branches, a branch through one label may contain more than one child subtree.

**Cost four and zero winding.** Each $|E_i|\le3$. For a leaf of cost four one even has the bound two, since $Q=(1+x)\sum_j s_j x^j$ with $\sum|s_j|\le2$ by the leaf estimate. The same bound of two holds for two separate leaves of cost two. Otherwise a cost-two component has one child of cost two. Each $|E_i|$ of the child is at most one, and $|a_t|\le1$ if active. Thus (11) and (12) give $D_0<6$ and $\max |E_i(D)|<(6+1)/2$, giving the integer bound three.

**Cost five and winding one.** Such a subtree is a leaf. Otherwise the table forces a cost-three start with $r=1$ and a single small active label. After reversing all indices and swapping $P,Q$ if necessary, let the sole nonzero current be $+1$ at $j$. At the active label $t$ the two possible nonzero jumps have the same sign and magnitudes $u,v$. In the exact recurrence formula for an index of current $J$ and jump $\delta$,
$$
n=L^2J+2LQ_0-2t\delta,\qquad Q_t=Q_0+(L-t)J-\delta,
$$
a nonpositive jump at $j$ already gives $n_j\ge L^2$. With a positive jump $z$ at $j$ the other jump $L-z$ is at an index $j'$ of zero current. Then
$$
n_j+n_{j'}\ge L^2-2tz+2L\max(0,z-L+t)+2(L-t)(L-z)\ge L^2.
$$
Both conclusions contradict $k=3$. Thus the subtree is a leaf. As in Section 3 of the scale-four proof, $Q=Jx^h(s+(s+1)x)$ with $-3\le s\le2$: the index of the nonzero current uses at least $L^2>3b$ tiles and every other nonzero $s_j$ would require $2b$ more. In particular $|E_i|\le3$ and its $b_t$ at a parent is negative.

**Winding two.** Such a subtree costs at least eight. Indeed the only possibility at cost six has $r=2$, $k=4$ and one small active label. This contradicts (8). At cost eight every $|E_i|\le2R$. A zero start leaves too little. For a start of winding one the only split is $k=3$ with a cost-five winding-one child on the sole active label, contradicting (4) since $b_t<0$. Thus $r=2$. If $p=3$ then $k=2$ and (4) gives $k\ge3R/2-3>2$. For $p=2$ use (12) with $k=4$, $D_0\le4+2R$ and $|E_{i+2}|\le2$, giving $|E_i|,|E_{i+1}|\le4+R$. Integrality gives at most $2R$ throughout $7/2<R\le4$. If $p=1$ and the active branch costs two, use $k\le6$ and $|E_{i+2}|\le1$ to obtain $(9+R)/2\le2R$. If $p=1$ and the branch costs four, then $k=4$. Here $D_0\le4+R$. Indeed $m_t\ge2$ and $\zeta_t<1/2$ would force $k/R\ge2+2(m_t-2)\zeta_t\ge2$ by (7), since $2H\ge m_t+b_t-4\zeta_t$. Otherwise (11) gives the bound. Then (12) and $|E_{i+2}|\le3$ give $(9+R)/2\le2R$. If $p=0$, (12) gives the bound five.

## 4. Excluding every split

A winding-three subtree of cost nine is impossible. With the improved lower bound eight for winding two, its starting component must have $r=3$. The table then forces $p=1,2,3$, $k=9-2p$ and only small active labels. Each case contradicts (8).

Since winding two costs at least eight, the only remaining root configuration has one subtree of winding four and cost at most twelve. Choose a smallest such subtree. A zero start would either have a smaller such subtree or need at least fourteen units for the child subtrees. For $r=1$ the only possible split requires a winding-three child costing nine. For $r=2$ a child with winding two costs at least eight, forcing $k=4$ and $p=1$ by the table. Its $b_t$ is nonpositive by (10) and the cost-eight bound, whereas (4) gives $k\ge3R/2>4$.

For $r=3$ a child with winding one costs at least five. The table forces $p=1,2,3$, $k=9-2p$, and exactly one active branch costing five, the rest small. Its $b_t$ is negative, so (4) gives $k\ge2R-(p-1)>8-p\ge9-2p$.

For $r=4$ the table leaves $1\le p\le4$. If all active labels are small, (8) gives $k>12-2p$ in each case. Otherwise the only option is $p=1,2,3$ with one branch of cost four, $h=p-1$ small labels and $k=8-2h$. The exceptional branch has $b_t\le3/R$ by (10) and Section 3. By (9),
$$
k\ge (5/2)R-h-3(h+1)/4>8-7h/4\ge8-2h .
$$
Thus no root configuration survives. $\square$
