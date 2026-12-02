# Disjoint singleton gates and the two native profiles

**On either target board at most one ordinary short lift can use both hands with at most three oriented shapes.** This sharpens the previous upper bound of two and applies across all heights. If the native middle lift B is the only charged odd lift and uses the surviving mixed-hand triple, it must use the singleton hand on the slant gate and contain at least **2775 or 3741 tiles**, respectively. The two complete profiles admit integer endpoint inventories at those populations. Their physical realization in a tiling remains open.

## Bounding the number of lifts

Use the labels and the exceptional triple F,H,S of the [three-shape theorem](THREE_HANDS.md). A nonempty singleton gate contains cI tiles of the same sign, with positive integral I. Let r denote the number of these gates on one lift. The following population floors hold for *any* multiplicities:

| N | r=1 | r=2 | r=3 | Any r |
|---|---:|---:|---:|---:|
| 3431 | 2257 | 2146 | 2109 | 1554 |
| 5063 | 3139 | 2924 | 2709 | 2064 |

Here is a certificate for the infinite multiplicity range. Let f,h be the univariate F,H profiles for one singleton block at label zero, from the preceding theorem. For s singleton blocks at labels with normalized weights p_i=I_i/s, the three populations together cost at least cs times

    1 + mean(f)+mean(h) − min_t Σ p_i f(t−i) − min_t Σ p_i h(t−i).

The two minima are separate because we allow free sign totals. Translate one occupied label to zero and include zero weights if necessary to obtain three labels. On the simplex grid of denominator 40 the minima of the displayed expression, over all weights and label choices, are 688/40 and 840/40. For a real weight triple, rounding two entries down and adding the difference to the third transfers at most 2/40 of the mass. Either minimum changes by at most this mass times its profile range. The sums of the two ranges are 120 and 144. Thus the corresponding rigorous lower bounds are 448/40 and 552/40. Already at s=6 these exceed the costs in the first three table columns after multiplication by cs. For s≤5 enumerate the multisets of labels retaining exactly r distinct labels. The [checker](singleton_support.py) uses integer arrays throughout the grid and multiset tests.

Suppose two such lifts exist. Take the minimal tree spanning them and the exterior markers C,T. The degrees of the two lifts in this tree sum to at most four, by the tree degree identity (also if T is one of them). Every occupied singleton gate outside the spanning tree charges a different exterior-free component. Its nonzero signed current forces a nonzero parity sum there. The [branch reserve](../monochromatic-lifts/README.md) costs at least five or seven blocks in each such component, including any balanced descendants.

At 3431 the two lifts and C leave at most 3431−2·1554−64=259 tiles. Neither lift can have r≤3 since 2109+1554+64 exceeds N. There are at least eight singleton gates between them, hence at least four outside directions; even two are unaffordable.

At 5063 at most 5063−2·2064−75=860 tiles remain. A lift with r=1 is already unaffordable. If one has r=2 its floor of 2924 spends all the board with C and the other lift at its minimum. Without an outside gate the other lift must also have r≤2, which exceeds the budget. If one has r=3 its floor of 2709 leaves at most 215 tiles after the other minimum and C. A single outside component costs at least 301, so the other lift would have at most one singleton gate. Finally, if both have r≥4 then at least four outside components cost 1204. These cases prove the assertion.

## Joint cost for prescribed currents

Fix the full singleton impulse I(w) and paired signed current cJ(z) in F's sign, where s=ΣI and k=ΣJ. The normalized residue coordinates are z=x−y and w=x+vy as in the preceding theorem. Their gate kernels differ; in particular v is neither 0 nor −1. The singleton array is S(x,y)=I(w). We give an exact lower-bound certificate that also recovers a nonnegative inventory when the algebraic constraints are compatible.

Write H_t for a marginal on fibers of a linear form t. The entire z profile is determined up to a constant by H_z(t)−H_z(t−1)=cJ(t)−k. The w profile is determined up to a constant by the preceding singleton recurrence: changing k from −s adds the same constant to both of its difference equations. For every other projective form except x and y, the H marginal is constant. Indeed summing the two factored endpoint equations for F along a fiber, the r(y),u(x) terms sum to k−ns and k−ms. Every translated S term has marginal s since the form is independent of w. Both expressions reduce to shifted H marginals plus k. Unless the form annihilates (1,1) these shifts differ, forcing constancy.

Summing the c+1 line totals through each point counts every other residue once and that point c+1 times. Consequently, writing V(x,y)=H_z(x−y)+H_w(x+vy) using *any* choices of the two constants, the mixed difference

    K(x,y) = (V(x,y)−V(x,0)−V(0,y)+V(0,0))/c

is the same mixed difference of the actual H array without the divisor. It must be integral and H=R(x)+C(y)+K(x,y) for integer row and column terms. Write D(y)=Σ_x K(x,y). Summing the first factored equation at fixed y and using F_y(y)=H_y(y+1)+k from the second gives

    F(x,y) = R(x−1)+C(y+1)+L(x,y),
    L(x,y) = K(x−1,y)+Σ_{i=1}^n S(x−i,y)+(D(y+1)−D(y)+k−ns)/c.

Here n is the residue b/a in 1,...,c−1. The two nonnegativity conditions require

    R(x)+C(y) ≥ M(x,y) = max(−K(x,y), −L(x+1,y−1)).

Every permutation π gives ΣR+ΣC ≥ Σ_x M(x,π(x)), and total population equals 2c(ΣR+ΣC)+ΣK+ΣL+cs. The [checker](joint_price.py) finds a permutation and verifies the bound by integer summation. Independently it recovers integral row and column terms attaining that value and substitutes the resulting arrays into both unfactored endpoint rows at every point and into every signed gate. These two directions certify the reported minima in the finite residue model without trusting the optimizer. Translation can place a single label of each hand at zero simultaneously because their forms are independent.

## When B alone carries odd charge

Assume B uses the mixed-hand triple and every other odd short lift has zero charge. In standard signs G_B=−c. All B-owned currents are divisible by c because each hand has a singleton or antipodal bank. In the [standard native cut equations](README.md) this forces the corrected even sum to vanish in each sector, by coprimality and the even variation bound. The three groups of B currents, towards C, towards T and on each other gate, are respectively −2c, +c and zero. The ordinary lifts elsewhere may have nonzero even charge.

If the singleton were on the axial gate it would have two blocks. Changing to its sign for the algebra calculation gives (s,k)=(2,−1); the joint price is 4551 or 6321, above the whole board. Hence the singleton is on the slant gate with (s,k)=(1,−2); the joint price is 2775 or 3741. This case exhibits why infeasibility of the local residue equations cannot be assumed. The certifying arrays carry no claim about collision-free physical positions or a filling of either complementary region.

The same native currents also constrain the other shores. In the actual standard height-one chart in units of c, let D=ρ(a+bρ) be the slant displacement. If j is the heading of the paired template of positive sign, then its hand is −1 and j is 1,3 or 5. The positive singleton has heading j−1 and hand +1. The two directed B bank vectors are −2(a+b conjugate(ρ))ρ^j and −(a+bρ)ρ^(j−1), by taking the CCW long sides with the signed multiplicities above. To get the opposite vectors add D at C and subtract D at T, from the endpoint-balanced native cuts. Apply the [hexagonal displacement bound](../../../2026-11-26/semiprimes/gate-displacement/README.md) on each opposite lift and round using its population residue.

| N | j | Minimum at C | Minimum at T | Maximum tiles outside the three stated minima for C,B,T |
|---|---:|---:|---:|---:|
| 3431 | 1 | 101 | 148 | 407 |
| 3431 | 3 | 212 | 148 | 296 |
| 3431 | 5 | 249 | 0 | 407 |
| 5063 | 1 | 161 | 172 | 989 |
| 5063 | 3 | 247 | 172 | 903 |
| 5063 | 5 | 290 | 0 | 1032 |

[The coordinate control](native_vectors.py) reconstructs both complete 143 tilings and checks the signs of the two native displacement differences directly against actual CCW whole long sides. The population constants depend on the target boards. Both original counts remain open, including possibilities with additional oriented shapes.

Run from this directory:

```sh
python3 singleton_support.py | diff - SINGLETON_SUPPORT.txt
python3 joint_price.py | diff - JOINT_PRICE.txt
python3 native_vectors.py | diff - NATIVE_VECTORS.txt
```
