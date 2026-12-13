# A final refinement at scale four

**Theorem.** A tiling of $\Omega_4$ requires $R\le37/11$, equivalently $13v\ge24u$.

Use [the band proof](DOUBLE_FOUR_BAND.md) for $R>7/2$. Suppose $37/11<R\le7/2$. The same notation is used below.

## 1. Reductions retained from the band proof

In the cost table of Section 1, the only changes are in column $p=0$ at $r=4,5$, where the bounds are fourteen and seventeen instead of sixteen and nineteen. For $r\ge8$ even $k>24/(p+1)$ suffices. The last column and the alignment proof are unchanged. All the reflection formulas (7)–(9) remain valid, and the entries in the table for (8) are unchanged since $R>3$.

The bound $|E_i|\le3$ for branches of cost four and zero winding holds as before, using only $R\le4$. The argument that cost-five winding-one subtrees are leaves with $|E_i|\le3$ uses only $R>3$. Hence such a branch has $b_t<0$ by (10).

A winding-two subtree costs at least eight: the only cost-six possibility is $k=4$ with one small label and $r=2$, contradicting $(3R-1)/2>4$ in (8). We do not need the estimates on its $E_i$ at cost eight. A winding-three subtree cannot cost nine by the same three tests in (8), since $(7R-2)/3>7$, $2R-1>5$ and $2R-2>3$.

Therefore we must have a winding-four subtree of cost at most twelve. Choose a smallest such subtree. Just as in the band proof its starting component cannot have $r=0,1$.

## 2. Two sharper inequalities

**Single label.** If $p=1$, $0\le B\le rR$ and $b_t\le B/R$, then
$$
k\ge rR-\frac{(rR+B)^2}{4rR}. \tag{15}
$$
Use $b=B/R$ in (7), increasing $H$ accordingly. Write $m=m_t$, $\zeta=\zeta_t$. The amount subtracted from $r$ in $k/R$ is $b+m(1-2\zeta)-2H$. This is at most $b$ if $m\le0$ or $\zeta=1/2$. Otherwise $2H\ge m+b-2r\zeta$, so the amount is at most
$$
\min\big(b+m(1-2\zeta),\,2(r-m)\zeta\big).
$$
For $m\ge r$ this is nonpositive. For $0<m<r$ the two affine functions meet at $\zeta=(m+b)/(2r)$, giving the upper bound $(m+b)(1-m/r)\le(r+b)^2/(4r)$. This also dominates $b$, proving (15).

**One small and one cost-four label at $r=4$.** Assume $p=2$ and increase the two $b_t$ to $1/R$ and $3/R$. With $Y=2H+8y$ we have $S(y)\le\lfloor Y\rfloor$. When $\lfloor Y\rfloor\ge2$, this can be reduced to $\lfloor Y-3/R\rfloor$ as in (9). When $\lfloor Y\rfloor=1$, it can be reduced to $\lfloor Y-1/R\rfloor$ since a positive $S$ needs at least one label. This saves at least $7/(8R)$ in the integral in (7). Indeed on $0\le Y<4$ the saving has length $(1+3+3)/R$. On any interval of length four starting at $2H\ge0$ it is at least as large, since the saving at a given fractional part is nondecreasing in the integer part. Thus
$$
k\ge (5/2)R-4+7/4>6 . \tag{16}
$$

## 3. The remaining subtree

For $r=2$ the winding-two child costs at least eight. The table forces $k=4$, $p=1$, with a single child of cost eight, and the whole subtree costs twelve. In particular it starts at a root and the other two roots each cost two. In the class $i+2$ missing from the starting component, the global identity $\sum_FQ_F=4x^{-1}$ gives total $E_{i+2}$ equal to zero or $-4$. The other two roots each have $|E_{i+2}|\le1$, so the child contributes at least $-6$. By (10) this gives $b_t\le-2+6/R<0$. Thus (4) gives $k\ge3R/2>4$.

For $r=3$ the budget still forces $p=1,2,3$ and $k=9-2p$, with one winding-one branch of cost five and all others small. For $p=1$ use (15) with $B=0$ to obtain $k\ge9R/4>7$. For $p=2,3$ use (4) to obtain $k\ge2R-(p-1)>9-2p$.

For $r=4$ the same table forces $1\le p\le4$. With all labels small the four bounds in (8) each exceed $12-2p$. In particular the bound at $p=2$ is $(11R-5)/4>8$, which sets the new threshold. Otherwise one branch costs four and there are $h=p-1$ small labels, with $h=0,1,2$ and $k=8-2h$. For $h=0$ use (15) with $B=3$ to obtain $k\ge3R-3/2-9/(16R)>8$. For $h=1$ apply (16). For $h=2$ apply (9) to obtain $k\ge5R/2-2-9/4>4$.

This excludes every case. $\square$
