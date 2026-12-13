# Scale four with small active branches

This note extends the estimates of [DOUBLE_FOUR_BAND](DOUBLE_FOUR_BAND.md). Use the refined component labels of [DOUBLE_FOUR_EDGE](DOUBLE_FOUR_EDGE.md), with $a_0=u-d>0$ and $R=L/d>3$. An active label is counted in the refined group of order $b$, even if its projection is zero. The following triples $(r,p,k)$ are impossible when all currents are aligned and all active branches cost two:
$$
(3,1,7),\qquad(4,1,10),\qquad(4,2,8),\qquad(4,3,6).
$$
For $(4,2,8)$ we use that the full target is $\Omega_4$, so the component is a root and its two other root branches each have cost two.

## 1. Exact projected cost

Use the notation of [the moment and potential lemma](DOUBLE_MOMENT.md), first in the original indexing and then with the odd exponents reversed as in [the reflection bound](DOUBLE_FOUR.md). Write $a_0=u-d>0$. The case $(4,3,6)$ is already impossible by (8) of DOUBLE_FOUR_BAND, since $(5R-3)/2>6$. In the three remaining cases no small label can project to phase zero or have both jumps zero. Otherwise the number of effective labels drops by one, and (2) for zero effective labels or (8) for a single effective label at $r=4$ gives the contradiction. Here $(13R-3)/4>9$.

At each small label there is one positive and one negative jump in the reindexed counts. Denote their sizes by $z_\nu$ and $-(L-z_\nu)$, so $z_\nu$ equals $u$ or $v$. They occur at phases $L-s_\nu$ and $s_\nu$ respectively in the reindexed orientation, $1\le s_\nu<L$. Put $h=\sum_j\widetilde Q_0$, the sum of the reindexed backward counts from phase zero. The exact recurrence gives
$$
k d=rL-2\sum_\nu z_\nu+2\sum_\nu s_\nu+2h. \tag{22}
$$
Indeed the contribution of the two jumps to the raw count is $-2(L-s_\nu)z_\nu+2s_\nu(L-z_\nu)$. This computation also works when different refined labels project to the same phase.

## 2. One small label

Here $r=3,4$ and $k=3r-2$. If $z_1=u$, (22) gives $s_1+h=-(r-1)a_0$, impossible. Thus $z_1=v$ and
$$
s_1+h=d-(r-1)a_0<d .
$$
Write $s=s_1$. In the normalization of DOUBLE_MOMENT the favorable index $j$ has reindexed jump $v$ and its companion $j'$ has jump $-u$ in its own reindexed phase. The current at $j$ must be nonzero: otherwise the recurrence would require $\widetilde Q_0\ge v$ at this index since $s<d<L/2$. Hence the nonnegative reindexed current $J^*$ at $j'$ is at most $r-1$. In (17) we have $q\le h$ and therefore
$$
0\le q+a_0J^*\le d-s .
$$
Since $x+q+a_0J^*\equiv0\bmod d$, none of $x=1,\ldots,s-1$ is possible. Thus the label is covered. Applying the potential test at all indices, (19) and Section 4 of DOUBLE_MOMENT yield
$$
k d\ge rL-2v+2s+2u(d-s)/d
      \ge rL-2u.
$$
This would require $k\ge(r-1)R+1>3r-2$.

## 3. Two small labels

Here $r=4$, $p=2$, $k=8$. Order the distances $s_1\le s_2$. Equation (22) gives
$$
s_1+s_2+h\le2d-2a_0,
$$
with an additional saving of $d$ for each $z_\nu=u$. In particular $s_1+s_2<L$. The backward recurrence at $L-s_1$, summed over the reindexed counts, requires $4s_1+h\ge z_1$: no negative jump is in this suffix. If one $z_\nu=u$, both distances are less than $d$, and the longer suffix requires $4s_2+h\ge z_1+z_2$. Both $z_\nu=u$ are impossible already in (22). With just one such jump we obtain
$$
s_1+s_2+h\ge(u+L)/4>d,
$$
again impossible. Hence both $z_\nu=v$. Also $s_2<L/2$, since otherwise $s_1+h\le2d-2a_0-L/2<v/4$. Neither suffix now contains any negative jump.

Both favorable jumps must occur at the same lower exponent $j$. Indeed if they occur at distinct indices with reindexed currents $r_1,r_2$, then $r_i s_i+\widetilde Q_0^{(i)}\ge v$ for $i=1,2$. Neither current can vanish since $h<v$, and $r_1+r_2\le4$. Hence $s_1+s_2+h\ge v(1/r_1+1/r_2)\ge v>2d$, impossible. If the shared index has current $r'<4$, then $r's_1+h\ge v$ and $r's_2+h\ge2v$. For $2\le r'\le3$ this gives $s_1+s_2+h\ge3v/r'\ge v$. For $r'\le1$ the second inequality alone is impossible. Thus the full current four occurs at $j$, with all other currents zero.

### When the companions differ

Suppose the companion indices are distinct. Then (17) can be used separately at each companion, with $J^*=0$. For a label with $s_\nu<d$ which is not covered, the missing range $1\le x\le s_\nu-1$ implies
$$
q_\nu\ge d-s_\nu+1.
$$
Keep the exact count at that companion, including $2Lq_\nu$. Do the same at any companion with $s_\nu\ge d$. For the shared index $j$ and the companions of covered labels use (20). At a covered label the gain from (19) is at least $2Lu(d-s_\nu)/d$. Every uncovered label with $s_\nu<d$ lies outside the square. So does every label with $d<s_\nu<L/2$. At $s_\nu=d$ the potential correction is also nonnegative. Thus the unpaired arrows at the shared index for these remaining labels entail no loss.

In the exact count (22) with $2h$ omitted, we can therefore add at least $2(d-s_\nu)$ for each label, strictly more whenever $s_\nu<d$. At least one such distance occurs since $s_1+s_2<2d$. It follows that
$$
8d>4L-4v+4d=4u+4d>8d,
$$
a contradiction.

### When the companions coincide

The two child quotients must now be identical. Indeed if the companion is $j+3$ both are supported at $j+1,j+2$, and if the companion is $j-3$ both are supported at $j-1,j$. In either case the common sign is fixed by the sign of the favorable jump at $j$ before reindexing.

We first record a sign constraint for a root leaf of cost two with nonzero quotient $\sigma x^h(1+x)$. Write the counterclockwise direction of its exterior side as $\lambda w^e$ with $\lambda=\pm1$. Then $\sigma=-\lambda$.

To prove the constraint, the leaf estimate shows that every tile in this component is at index $h$. At its attachment the signed hand counts $A_{h,0}=B_{h,0}=\sigma d$ exhaust all $2d$ tiles there: the projected counts are constant with sum $2d$ at every phase, and the signed counts at nonattachment labels vanish. Hence every tile whose $b$ endpoints are at the attachment has sign $\sigma$.

Consider a nonempty maximal run of $a,c$ edges on its exterior side, which exists by the exterior $c$ argument. The two end vertices of the run have the identity label. This holds at a corner, and at an adjacent $b$ side the label is shared with another component since the $b$ exponent has different class from its owner's $a,c$ exponents. A root leaf shares only the identity label with other components.

Each edge of the run has exactly one endpoint not marked $\beta$, carrying either $\alpha$ or $\gamma$. At a nonidentity vertex of the run at most one of the edges can have that endpoint. Indeed at such an endpoint the incident $b$ side of the tile has both endpoints at this nonidentity label. Its block cannot have any $a,c$ owner, as that would share the label in a different class. Thus it pairs with a whole opposite $b$ side of the leaf. The opposite tile has the same hand since only one hand of this component can have that $b$ exponent. It supplies the complementary angle, so the two tiles contribute $\alpha+\gamma=3\alpha$. If two run edges supplied such endpoints, their pairs would be distinct: in a single such pair the two incident non-$b$ sides at that vertex have different exponents. Two pairs cannot lie in the straight sector, since a sum of tile angles equal to $\pi$ has coefficient three in $\alpha$ after writing $\gamma=2\alpha$ and counting one $\beta$. This last statement uses irrationality of $\alpha/\pi$.

There are more edges in the run than internal vertices. Some non-$\beta$ endpoint must consequently have identity label. Its tile has sign $\sigma$ by the attachment count, but its exterior $a$ or $c$ direction has sign $-\sigma$ by the edge lists. This proves the constraint.

Let $i$ be the class of the winding-four component $F$. Its quotient has no terms in class $i+2$. Each nonzero quotient from a component of another class contributes one coefficient $\pm1$ in that class. The two identical children are of another class. If $i=1$ or $2$, the target $4x^{-1}$ vanishes in class $i+2$. Thus both other roots must have nonzero quotients, with the same sign opposite the children's sign. But one owns the base and one a leg, whose exterior signs are opposite. This contradicts the sign constraint.

If $i=0$, the target in class two is $4x^{-1}$. All four small components must contribute $+x^{-1}$ there. In particular the root of class one has quotient $x^{-2}(1+x)$ and the root of class two has $x^{-1}(1+x)$. The two children each have one of these forms. Thus $Q_F$ has strictly negative coefficients at $-2$ and $0$, and zero coefficients at $-3$ and $1$. Since
$$
J_{F,h}=[x^{h+1}]Q_F-[x^h]Q_F\qquad (h\equiv0\bmod3),
$$
both currents at $-3$ and $0$ are nonzero. This contradicts concentration at a single index and proves the assertion. $\square$
