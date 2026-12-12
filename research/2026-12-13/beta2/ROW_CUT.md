# A quadratic cost for two orientation levels

Let $0<e<f$ be coprime. Write $a=ef$, $b=f^2-e^2$, $c=f^2$, $P=3f^2-e^2$, $s=Me$. Consider any tiling of the isosceles $T_M$ with base $sP$ and legs $Mf^3$ by this tile. Arbitrary T-junctions and both hands are allowed. Let $\gamma$ be the angle opposite $c$ and $w=-\exp(i\gamma)$, so $w+w^{-1}=e/f$. Orient the base from 0 to $sP$ with the apex above it. The counterclockwise target directions are $1,w^3,w^{-3}$. Orient every tile counterclockwise.

A tile has level $h$ if its $b$ edge has direction $\pm w^h$. Let $n_h$ be the population and $g_h$ the signed population, counting $+w^h$ positively. Heights are well defined because the angles satisfy $\alpha=2\gamma-\pi$ and $\beta=2\pi-3\gamma$, the contact graph is connected and $\gamma/\pi$ is irrational by $2\cos\gamma=-e/f$. Put
$$
G_j=g_{j-1}+g_{j+1},\qquad N=M^2 P.
$$

**Theorem.** For every $j\ne-1,1$, if $G_j\ne0$, then
$$
 n_{j-1}+n_{j+1}\ \ge\ f^2 .
$$
Moreover $n_h\equiv f g_h\pmod{2f}$ at every nonzero height. At $M=2$ at most 23 indices $j\ne-1,1$ can have $G_j\ne0$, independent of $e,f$, since their total cost is at most $2N<24 f^2$. In fact the indices of either parity separately can be bounded using the two partitions into disjoint pairs. The proof also gives explicit costs at $j=\pm1$ and at individual positions of the imbalanced seams.

## 1. Projection and the two banks

Fix $j$ and let $Y$ be the real linear projection onto the first coordinate in the basis $(w^{j-1},w^j)$. Thus $Y(w^{j-1})=1$, $Y(w^j)=0$, $Y(w^{j+1})=-1$. Work in rows $y=Y\bmod f$ in $\mathbb R/f\mathbb Z$.

The two hands at level $h$ have cyclic edge lists, with a common sign for all three entries,

$$
 A:\ (bw^h,cw^{h-2},aw^{h+1}),\qquad
 B:\ (bw^h,aw^{h-1},cw^{h+2}).
$$

Let $R_A,R_B$ be the signed counts of $b$ edges **starting** in row $y$ at level $j-1$, and $U_A,U_B$ the corresponding signed counts **ending** in row $y$ at level $j+1$. The quantities below are computed separately in each row. Let $g$ be the signed $b$ count at level $j$ in the row, and $C$ the signed count of all $c$ edges in direction $\pm w^j$ there. Let $E$ be the length of the exterior side of direction $w^j$ in the row, zero if absent.

First, length balance on all lines of direction $w^j$ in this row gives
$$
 a(R_A+U_B)+bg+c C=E. \tag{1}
$$

Second, let $W$ be the signed projection of the portion of the target boundary with direction exponent at least $j$. Take its **contiguous** boundary path, with any full closed boundary contributing zero. Its projected displacement is a multiple of $f$, assigned to the row of its start. The only nonzero entries are as follows.

| $j$ | $W$ | row |
| ---: | ---: | ---: |
| $-2$ | $-Mf^3$ | $0$ |
| $-1$ | $-Me f^2$ | $0$ |
| $0$ | $Mbf$ | $0$ |
| $1$ | $-Me f^2$ | $sP\bmod f$ |
| $2$ | $-Mf^3$ | $sPe/f\bmod f$ |

Indeed the path for $j=-2,-1,0$ runs from zero over the base to the apex. Its total displacement is $-Mf^3w^{-3}$. The other two rows use only the side from $sP$ to the apex. The entries follow from $w+w^{-1}=e/f$. For $j=2$ use $1=(e/f)w-w^2$ for the starting projection.

The second balance is
$$
 -c(R_B+U_A)-a g=W. \tag{2}
$$
To verify this take the sum of all directed tile edges with direction exponent at least $j$. Its endpoint measure is the endpoint measure of the indicated exterior path, because directed edges cancel under subdivision on every line. Subtract the full boundaries of all tiles of level at least $j$, which have zero endpoint measure. The residual edges are these.

* At $j-1$, the $A$ edge in direction $j$ projects to zero, and the $B$ edge of exponent $j+1$ contributes $-c$ times its sign at the row of the $b$ start.
* At $j+1$, the subtracted $B$ edge of exponent $j$ projects to zero, and the subtracted $A$ edge of exponent $j-1$ contributes $-c$ times its sign at the row of the $b$ end.
* At $j$, the subtracted $B$ edge of exponent $j-1$ projects to $-a$ times its sign. The subtracted $A$ edge of exponent $j-2$ gives the same contribution since $Y(w^{j-2})=e/f$. Both belong to the row of the $b$ edge.
* At $j-2$ or $j+2$ the only crossing edge is of exponent $j$, and all other levels contribute nothing.

All these projected steps have both endpoints in a single row. After subtracting the target path, the projected endpoint measure vanishes in each row. Testing it against the actual real coordinate $Y$ proves (2). No common vertex lattice or matching of whole sides is assumed.

## 2. A cyclic recurrence of length f

Adding (1) divided by $a$ and (2) divided by $-c$ gives
$$
 R_A+R_B+U_A+U_B=E/a-W/c-(f/e)(g+C). \tag{3}
$$

Modulo $f$, the right side is zero unless $j=\pm1$. In those two cases it is $s$ at the displayed row and zero elsewhere. Indeed one may multiply through by $e$ and use coprimality. At $j=0$, $E/a-W/c=M(P-b)/f=2Mf$ in row zero. At $j=\pm3$ the contribution $E/a$ is $Mf^2/e$.

Partition the rows into orbits under addition of $b$. Each orbit has $f$ elements by $\gcd(b,f)=1$. Number them by $i$ modulo $f$, with $y_{i+1}=y_i+b$. Count the following edges together.

* A $b$ edge at $j-1$ with positive sign goes from $y_i$ to $y_{i+1}$.
* A $b$ edge at $j+1$ with positive sign goes from $y_{i+1}$ to $y_i$.

Their combined number is $P_i$. Write $Q_i$ for the combined number with negative sign on these same pairs of rows, each going in reverse. Then (3) gives
$$
 P_i-Q_{i-1}\equiv0\pmod f \tag{4}
$$
away from $j=\pm1$.

Also $P_i-Q_i=k$ is constant on each such orbit. Indeed take endpoint measures separately in directions $j-1$ and $j+1$ and project modulo $f$. In either direction all $a,c$ edges have zero projected endpoint measure, as do exterior legs. The $b$ arcs must therefore have zero divergence in each direction. This proves constancy.

Consequently $Q_i-Q_{i-1}\equiv-k\pmod f$. For $k\ne0$ set $d=\gcd(f,|k|)$. The nonnegative numbers $\min(P_i,Q_i)$ run through one residue class modulo $d$ in the residues modulo $f$, each residue occurring $d$ times. Their sum is at least $f(f-d)/2$. The orbit alone costs
$$
 \sum_i(P_i+Q_i)\ \ge\ f|k|+f(f-d)\ \ge\ f^2.
$$
Since $G_j$ is $f$ times the sum of the orbit constants, this proves the theorem's inequality. Summing the recurrence gives $\sum_i Q_i\equiv-k f(f-1)/2\bmod f$, hence $\sum_i(P_i+Q_i)\equiv f^2 k\bmod 2f$. This gives $n_{j-1}+n_{j+1}\equiv fG_j\bmod 2f$. Descending from each finite extreme proves the claimed congruence at individual nonzero levels.

## 3. The central pairs

At $j=1$ number the orbit containing zero with $y_0=0$. At $j=-1$ use $y_0=-s b\bmod f$. For both choices the projected target base contributes the $s$ arcs indexed $0,1,\ldots,s-1$ modulo $f$ in the orientation of the corresponding positive $b$ edges. In fact its projected signed displacement is $\pm sP\equiv\pm s b\bmod f$. In (3) the extra term occurs at index $s\bmod f$.

Let $I_i$ be the number of occurrences of $i$ in the list of these $s$ indices. Add up over all orbits, choosing any origin in the other orbits. With $k=(G_j-s)/f$ the resulting equations are
$$
 P_i-Q_i=k+I_i,\qquad
 Q_i-Q_{i-1}\equiv s\,1_{i\equiv s}-k-I_i\pmod f.
$$
For each of the $f$ choices for $Q_{-1}$ modulo $f$, propagate the second equation. Take $Q_i$ to be the smallest number with the specified residue at least $\max(0,-k-I_i)$, put $P_i=Q_i+k+I_i$, and sum $P_i+Q_i$. The minimum over the choices is a necessary lower bound for $n_{j-1}+n_{j+1}$. This is a relaxation and no existence claim is implied.

## 4. The number of imbalanced directions

To see the connection with straight seams, in direction $w^j$ subtract the reference counts $(0,s,2s)$ on the base and $(0,0,Mf)$ on either leg from the directed counts of $(a,b,c)$ edges, taking zero reference off the exterior. The resulting triple on each complete line has form
$$
(fH-(f-e)K,\ fK,\ -eH-(f-e)K),
$$
by the length equation. Sum $H,K$ over the lines at exponent $j$, using the directions $w^j$ throughout. Summing (3) gives
$$
 G_j=f(H_j-K_j)-Mf\,1_{j=0}+s\,1_{|j|=1}.
$$
In particular every exponent other than $0,\pm1$ at which $H_j\ne K_j$ costs at least $f^2$ tiles in its pair. This is a bound on aggregate signed imbalances. It does not limit the number of seams with cancelling contributions or bound all occupied heights by a constant.

## 5. Two independent first moments on actual lines

Keep the complete-line convention of Section 4, now writing $m_\ell=H_\ell-K_\ell$ on each line of direction $w^j$ and $Y_j(\ell)$ for its constant coordinate in Section 1. Define
$$
 L_i=\sum_{j\equiv i\bmod 2}\sum_{\ell} K_\ell Y_j(\ell),\qquad
 D_i=\sum_{j\equiv i\bmod 2}\sum_{\ell} m_\ell Y_j(\ell).
$$
Let $N_i$ count all tiles at levels of parity $i$. We have the exact equations
$$
\boxed{\quad b(N_0+s^2)=2eL_0-2fD_1,\qquad b(s^2-N_0)=2eL_1-2fD_0.\quad} \tag{5}
$$
They involve physical positions. In particular at $M=2$ at least **two distinct internal lines** must have either a nonzero $K_\ell$ at even exponent or a nonzero $m_\ell$ at odd exponent.

**Proof of (5).** Use real, unreduced $Y_j$ coordinates. In (1) replace each signed count by the signed first moment of the relevant edge point under $Y_j$. For $R$ use the start of the $b$ edge, for $U$ use its end. For $g,C,E$ use the constant line coordinate. Call the resulting quantities $R_A',U_B',g',C',E'$. This is the same identity by linewise length balance.

Next test the projected endpoint identity of (2) against $Y_j^2/2$, writing $W'$ for the difference of the values of that function at the end and start of the exterior path. Each step contributes its signed displacement times its midpoint coordinate. At level $j-1$ the projected $B$ step of sign $\sigma$ ends at the coordinate of the $b$ start, approaching it from $\sigma c$ above that coordinate. At $j+1$ the $A$ step goes from the $b$ end to a point $\sigma c$ above it, before the subtraction. At level $j$ both hands contribute a subtracted step of displacement $\sigma a$ starting at the $b$ level. Thus, with $n_h^A,n_h^B$ denoting the two unsigned populations,
$$
 -c(R_B'+U_A')-a g'
 -\frac{c^2}{2}(n_{j-1}^B+n_{j+1}^A)-\frac{a^2}{2}n_j=W'.
$$
Write $S_j'=R_A'+R_B'+U_A'+U_B'$. The moment version of (3) becomes
$$
 f\sum_{\ell}m_\ell Y_j(\ell)
 =S_j'+\frac{c}{2}(n_{j-1}^B+n_{j+1}^A)+\frac{e^2}{2}n_j-D'_j,
$$
where $D'_j=E'/a-W'/c-(f/e)(g'_{\rm ref}+C'_{\rm ref})$ uses only exterior reference moments. The path table gives
$$
 \sum_{j\ {\rm odd}}D'_j=s^2(P-c),\qquad
 \sum_{j\ {\rm even}}D'_j=s^2P-M^2c^2-M^2b^2/2.
$$
Indeed the two odd nonzero contributions are $-s^2c/2$ and $s^2P-s^2c/2$ at $-1,1$. The even contributions at $-2,0,2$ are $-M^2c^2/2,-M^2b^2/2,s^2P-M^2c^2/2$.

For any level $h$, $Y_{h+1}+Y_{h-1}=(e/f)Y_h$ and $Y_{h-1}(w^h)=-1$. Thus a tile with $b$ edge from $p$ to $q$ contributes $\sigma(e/f)Y_h(p)-b$ to $S_{h+1}'+S_{h-1}'$. The base reference has $Y_0=0$ and the legs have zero reference $b$ count. Consequently $\sum_{j\equiv i\bmod 2} S_j'=eL_{1-i}-bN_{1-i}$. Substituting these formulas and $N_0+N_1=M^2P$ gives (5).

**The line count at $M=2$.** Write $K_j,m_j$ for sums over a direction. Since $g_h=f K_h+s\,1_{h=0}$, Section 4 gives
$$
 m_j=K_{j-1}+K_{j+1}\qquad (j\text{ odd}).
$$
Suppose there is at most one internal line of the indicated types. If it has odd exponent, or there is none, the only possible even $K$ occurs at the base. A nonzero base $K$ requires nonzero $m$ at both $1$ and $-1$, hence two internal lines. Otherwise there is no contribution to the first equation of (5), a contradiction.

If the single line has even exponent, all $m_j$ at odd exponents vanish except possibly $j=\pm3$. Starting at the finite extremes gives $K_j=0$ for even $|j|\ge4$, and $K_2=K_{-2}=-K_0$. The single line must therefore be parallel to the base and cancel its exterior discrepancy, so $K_0=0$. All the odd $m_j$ vanish. The base has $Y_0=0$, the internal line has $0<Y_0<Mbf$, and its coefficient is $-k_0$ where $k_0$ is the exterior base coefficient. The first equation of (5) requires $k_0<0$. The base has $s+fk_0\ge0$ edges of length $b$, with $s=2e<2f$. Hence $k_0=-1$ and $s=f+r$ with $0\le r<f$. Consequently
$$
 N_0<4ef-s^2=f^2-r^2.
$$

But $m_1=0$ gives $G_1=s$, so the central recurrence of Section 3 has $k=0$. The residues of $Q_{i-1}$ for $1\le i\le f$ are $t-d_i$ modulo $f$, with $d_i=2i$ for $i\le r$ and $d_i=i$ otherwise. If $r=0$ the jump is zero modulo $f$ and this formula still holds. Their least nonnegative representatives have sum at least
$$
 f(f-1)/2-r(r+1)/2 .
$$
Indeed the list $t-i$ alone has sum of representatives $f(f-1)/2$. Subtracting another $i$ on the first $r$ terms lowers this sum by at most $1+\cdots+r$. Thus $N_0\ge n_0+n_2\ge s+f(f-1)-r(r+1)=f^2-r^2$, a contradiction.

## 6. A lower bound on the entire even population

In every scale-two tiling,
$$
\boxed{\quad N_0 \ge 4e(f-e)+2f\max(0,\,2e-f-\lfloor f/2\rfloor),\qquad N_0\equiv-4e^2\pmod{2f}.\quad} \tag{6}
$$
In particular this forces a quadratic population even when $f-e$ is fixed and $f$ grows.

To see this, let $S_i$ be the sum of $g_h$ over levels of parity $i$. Summing signed lengths over the even and odd direction exponents gives
$$
 (b+c)S_0+aS_1=sP,\qquad (b+c)S_1+aS_0=2Mf^3 .
$$
The unique solution is $S_0=s$, $S_1=Mf$. Thus summing the pairs for $j\equiv1\bmod4$ partitions all even levels and gives total charge $s$. Sum the cyclic equations of Sections 2 and 3 in this partition, aligning the central orbit as before and using arbitrary origins on all other orbits. This is exactly the central recurrence with $k=0$ and total population $N_0$.

If $s<f$, the residues of $Q_{i-1}$ for $1\le i\le f$ are $t-i$ for $i\le s$ and $t$ otherwise. Here $0\le t<f$. Their least nonnegative representatives have sum $ft-s(s+1)/2+f\max(0,s-t)$, minimized at $t=0$. Thus $N_0=s+2\sum_i Q_i$ is at least $s(2f-s)$ and is congruent to that bound modulo $2f$.

If $s=f+r$, $0\le r<f$, use the residues $t-d_i$ from Section 5. Write $[x]_f$ for the least nonnegative residue. We have
$$
 \sum_{i=1}^f([t-d_i]_f-[-d_i]_f)
 = f\left(t-\#\{i:1\le [d_i]_f\le t\}\right)\ge0 .
$$
Indeed when $t\ge r$ the unchanged entries contribute at most $t-r$ indices, and the changed entries contribute at most $r$. When $t<r$ only doubled entries can contribute. For odd $f$ their residues are distinct. For even $f$ only even residues occur, at most twice each. In either case at most $t$ contribute. At $t=0$ the sum of representatives is
$$
 f(f-1)/2-r(r+1)/2+f\max(0,r-\lfloor f/2\rfloor).
$$
This proves (6) since $s(2f-s)=f^2-r^2$ in this range.

In the other parity, $N_1\ge f^2$ since some $G_j$ with even $j$ is nonzero. At least two distinct internal lines must have either a nonzero $K_\ell$ at odd exponent or a nonzero $m_\ell$ at even exponent. Indeed some internal $m_\ell$ at even exponent is required. Otherwise, at even $|j|\ge2$ we would have $K_{j-1}+K_{j+1}=0$, forcing all odd $K_j=0$ by finite support, contrary to $S_1=Mf$. If there is no internal $K_\ell$ at an odd exponent, at least one leg has nonzero $K$, say at $3$ by reflection. Then both $m_2$ and $m_4$ are nonzero, as required. This pair of lines may overlap the pair found in Section 5.

## Replay

Run `python3 -B row_cut.py` from this directory. The [checker](row_cut.py) uses the earlier [exact construction](../../w-beta-caps/generate.py) and [macroregion verifier](../../w-beta-caps/verify.py). It checks the line and cut identities, the cyclic conditions, the quadratic bound and both moment equations on nine tilings, comprising 8,830 tiles and 686 projected rows. These are checks of necessary conditions on positive controls. They supply no unrestricted negative decision.
