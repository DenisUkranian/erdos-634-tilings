# Signed imbalance with at most two oriented tile shapes

An oriented shape specifies the two short rays, their lengths and the hand; it leaves the translation free. Count shapes separately within each positioned short lift, in its own short chart. All the results concern arbitrary full tilings of the indicated F2 board, including non-edge-to-edge tilings.

**Theorem.** Let an ordinary short lift have signed population G ≠ 0 and have at most two oriented shapes. These must be a triangle and its half-turn. Its two sign populations are each at least c(c−1)/2, and its total population is at least c(c−1)+|G|. In particular:

| Necessary in a full tiling | 3431 | 5063 |
|---|---:|---:|
| Population of a charged ordinary lift with at most two shapes | ≥ 1369 | ≥ 1849 |
| Minority sign population in such a lift | ≥ 666 | ≥ 903 |
| Number of such lifts on the board | ≤ 2 | ≤ 2 |

Thus **every charged ordinary lift below this threshold uses at least three oriented shapes**, whether or not it contains both signs. Every monochromatic ordinary lift also uses at least three. At the population threshold the distribution of each sign's obtuse vertices modulo the short lattice period c is determined up to the normalizations below. Arbitrary subtrees projecting to the same Euclidean class are kept separate.

There is also a whole-board alternative. **Either a charged odd lift uses at least three oriented shapes, or the middle lift B is balanced, uses at least three shapes, and has noncancelling banks on both native cuts.** In the second case there is either one charged odd lift off the exterior path with charge −c, or two lying along a single outward branch with charges −2c followed by +c in standard signs. The result below assigns a population cost to the cyclic separation of their physical gates.

The proof uses physical supporting lines, actual long-side gates and their endpoint residues. A separate [polynomial moment theorem](MOMENTS.md) gives 1260 or 1722 independent linear inventory conditions at an ordinary lift, including ones that retain both signs when all twelve shapes are allowed. Neither original count is decided.

## The local equations

Use the standard vertex-phase frame and put R=ℤ[ρ], ρ=exp(iπ/3). Translate the short class to R, with U_j=ρ^j. A tile with obtuse vertex p, heading j and hand h=±1 has acute vertices p−aU_j and p+bU_(j+h), and sign h(−1)^j. Reduce the three vertices in D=R/cR. Record, in the row of the corresponding unoriented axis, the endpoint differences h([p]−[p−aU_j]) and h([p+bU_(j+h)]−[p]). At an ordinary lift these sum to zero **over the integers** in each axis row at every residue. The [localized endpoint proof](../../../2026-11-27/semiprimes/contact-area/TWO_GATE_POPULATION.md) groups actual whole sides by the lifted marker, subdividing physical contacts only for cancellation. Complementary long sides have equal endpoint residues. The full slant at T also has equal endpoint residues.

There is a second independent constraint at each individual gate. Sum its own CCW long-side displacements in the short chart: the result is zero modulo cR. In the [physical cut identity](../../../2026-11-26/semiprimes/joint-cell-tree/TREE.md) the opposite bank has length-c steps in this chart. The complete slant, if assigned to the cut, has displacement zero modulo cR at either ordinary native endpoint. Equivalently one may use [endpoint incidence within the contact translate](../../../2026-11-26/semiprimes/joint-cell-tree/MOMENTS.md). For fixed hand, the adjacent long lift is determined by the value of a nonzero linear form on either acute endpoint in D. Its kernel is spanned by the nonzero vector A+B, where A=aU_j and B=bU_(j+h). The two hands have distinct kernels since the two roots of the tile norm polynomial modulo c are distinct.

Write g=G/c for ordinary signed blocks. We use |g|<c. To see the bound in the earlier [variation results](../../../2026-11-26/semiprimes/charge-variation/ROOTED.md), the corrected even total is zero with variation ≤38 or 58; the odd total has magnitude one with variation ≤39 or 59. An individual ordinary lift consequently has |g|≤20 or 30. These statements use only absolute magnitudes; the signed equations below all use the standard frame.

## Eliminating other pairs

For a character p ↦ ζ^(w·p) of D, with ζ a primitive c-th root of unity, each shape contributes a three-component column times its obtuse-vertex Fourier coefficient. Its two entries are h(1−ζ^(−w·A)) and h(ζ^(w·B)−1). At w ≠ 0 the column cannot vanish because its two short directions are independent modulo c.

If the two shapes use different unordered pairs of axes, there is an exclusive row for each, with distinct axes. At least one exclusive entry is nonzero for every w ≠ 0; the other column is nonzero and has zero in that row. Thus both Fourier coefficients vanish. Both inventories are constant on D, so each population is a multiple of c². The one-shape case follows from the nonzero-column fact alone.

If the two shapes use the same axes with the short lengths exchanged, their hands are opposite. Take any nonzero character annihilating the first shape's long vector. Its two column entries sum to zero while the sum for the other shape is nonzero, since its long kernel is different. Thus the two columns are independent here too. Every nontrivial character on the quotient by the first long kernel has this property. Fourier inversion on that cyclic quotient makes the first shape's counts equal at its c gates (the shift from apex to acute endpoint is fixed). It is the only shape of its hand, so its displacement at each gate is a fixed nonzero vector modulo cR times that count. The gate congruence forces the count to be divisible by c. Exchange the hands to get c² divisibility for the other shape as well. In all these cases G is divisible by c², hence is zero by |g|<c.

The only distinct shapes left are antipodal with the same assignments and hand. This exhausts the twelve oriented shapes, since specifying a short ray, an adjacent short direction and its length determines the template.

## The two antipodal shapes

Choose the majority template as the first and put g=|G|/c here. Use the basis (A,B) of D; its determinant is ±ab and is invertible. Let F(x,y), H(x,y) be the nonnegative counts of majority and minority apices at these residues. The two exact axis rows factor to give integer functions r,s with

    F(x,y) = H(x−1,y) + r(y) = H(x,y+1) + s(x).
    Σ r = Σ s = g.

Indeed the first row is (1−T_{−A})(F−T_A H)=0 and the second is (T_B−1)(F−T_{−B}H)=0, with translation acting on the support of a measure. Summing gives the second line. Write H_x,H_y,H_z for the marginals at fixed x,y,z=x−y respectively, and likewise for F. Summing the two identities at fixed x or y gives

    H_x(t)−H_x(t−1) ≡ g,        H_y(t)−H_y(t+1) ≡ g       (mod c).

Since 0<g<c, each marginal traverses every residue modulo c. Its entries are nonnegative integers and their sum is at least 0+1+...+(c−1). This proves the population bound. The proof includes uncancelled long sides and all paired tiles. The number of such lifts is at most two since N<3c² on both boards.

There is a third congruence which uses physical gates. The long gate of F with apex coordinate z is labelled z−1 and that of H is labelled z+1. The vectors are antipodal. Thus F_z(t+1)−H_z(t−1) ≡ 0 modulo c. Summing the first axis identity at fixed z gives F_z(t)=H_z(t−1)+g. It follows that

    H_z(t)−H_z(t−1) ≡ −g       (mod c).

For any linear form w other than x,y,z up to scale, sum the two expressions for F along a fiber of w. The functions r(y),s(x) each contribute g. The two resulting shifts of H_w differ by w(A+B) ≠ 0, so H_w is constant. This step holds also for balanced antipodal pairs.

### Rigidity at c² tiles

At equality n=c² we must have g=1 and |H|=c(c−1)/2. Each of the three distinguished H marginals now consists of the least nonnegative representatives of its residues. Translate to obtain H_x(t)=[t] and H_y(t)=[−t], using [t] in {0,...,c−1}. Write H_z(t)=[−t+γ]. Put k=(c−1)/2. Every other direction has constant marginal k. Inverting the line sums at a point p gives

    c H(x,y) = H_x(x)+H_y(y)+H_z(x−y)−2k.

Indeed summing over the c+1 lines through p counts every other point once and p itself c+1 times. Reduction modulo c fixes γ=−1. Hence the unique normalized tables are

    H(x,y) = 1 if [x]+[−y] ≥ c and 0 otherwise,
    F(x,y) = H(x−1,y) + 1[y=0].

The second formula follows by summing the axis identity over x to recover r(y). [The independent check](orientation_check.py) compares both residue tables point by point with a c-fold homothetic triangle subdivided into triangles of the original size. This test explains why a strict population bound above c² cannot follow from these local equations. Equality of residue tables does not specify the lifts of those points in the physical plane.

### Balanced two-block control

If F and H each have c tiles, their marginals in all directions except x,y,z are identically one. In particular their apices are distinct within either sign. A collision in any uniform projection is impossible, so every line through two of the c apices of one sign has one of three directions. A noncollinear set with this property has size at most four: a point off a line through three points would determine three more directions; with at most two points on any line, the three lines through one point contain at most four points altogether. Thus each sign fills one complete affine line of D. The two lines are parallel because every F marginal is a translate of the corresponding H marginal (use the two axis identities with g=0 for x,y,z). The small balanced patches in both target boards exhibit this behavior. They are local controls.

## The cost of separated signed gates

Label the c gates of the common hand cyclically by t=x−y at their acute endpoints. Empty labels have zero current. Measure current in the sign of F so that its unit contributes +1. The exact current on gate t is

    q(t) = F_z(t+1)−H_z(t−1) = H_z(t)−H_z(t−1)+g.

Let the nonzero-current labels split the circle into successive arcs of lengths L_i, counting each starting label and omitting the next one. Along each arc the minority marginal decreases by g at each step after the first. Nonnegativity gives |H| ≥ g Σ L_i(L_i−1)/2. Thus the **population of the lift is at least g Σ L_i²**. Zero-current gates can carry tiles of both signs; all of them remain in H. In particular one nonzero signed gate costs at least g c² tiles.

For g=2 with two currents +c,+c, let L be the larger gap. Start the longer arc at its exceptional label, choosing the smallest nonnegative profile. Its last entry is zero: the endpoint of the shorter arc is higher by 2L−c. The longer arc has entries 2(L−1),...,0; the shorter starts at c−2 and decreases by two. Their sum is c(L−1). Any other admissible profile adds the same nonnegative integer everywhere. The lift therefore costs at least **2cL tiles**.

## Consequences at the native boundary

Write C,B,T for the axial, middle and slant markers. We prove the alternative in the introduction by assuming that every charged odd lift has at most two shapes. Such lifts cost at least c², so there are at most two and at least one (the whole-board odd signed population is −c). No restriction is imposed on the orientations or signs at even lifts.

If the B-owned bank of BT cancels as an oriented chain, the [physical cancellation theorem](../../../2026-11-26/semiprimes/charge-variation/CANONICAL_SEAM.md) fixes the slant-side population to c² and requires a+b unmatched opposite-bank owners, all at T. Its odd signed population is +c in the standard frame. Indeed, write E,O for the signed even and odd counts on that side. Its boundary character is −c² and the far root is even; the standard cut formula gives Q=dE/c−O+c, with d=a−b. Here Q=0, c divides E and O and |E/c|<c by the even variation bound. Hence E=0 and O=c. A charged odd lift is present, and it has at most c²−(a+b) tiles, contrary to its minimum. In particular B is occupied.

If the B-owned bank of BC cancels, the slant side again has c² tiles and odd signed total +c. On the omitted C-sector the axial exterior character is 2c²−d², so the standard formula gives Q=d(E+d)/c−O−2c. Its vanishing and the corrected even bound give E=−d, O=−2c. Any charged odd lift in the slant region must occupy the entire region, hence is B since B is occupied. The rest has a unique charged odd lift v of charge −2c; it lies off the exterior path in the C-sector.

Root the branches away from the exterior path. At any sparse charged odd v and any outward gate, write E,O for the far signed counts. This cut has no wall term and even far root, so Q=dE/c−O. The antipodal gate vector implies c divides Q. Since c divides O, gcd(c,d)=1 and |E/c|<c, we get E=0 and Q=−O. In the C-sector just described v has no other charged odd descendant. Every outward Q vanishes. The one-signed-gate bound now forces **at least 2c²** tiles at v in addition to the c² at B, exceeding N. This excludes cancellation on BC as well.

Consequently both native B-owned banks are noncancelling and contain unmatched owners. B uses both hands and cannot be a sparse charged lift. It is balanced. If just two shapes occurred at B, they would have opposite hands. The first two cases of the rank argument give at least c² copies of each. Adding the charged odd lift elsewhere would exceed N. Thus B uses at least three shapes.

All charged odd lifts now lie off the exterior path. An outermost such lift has only one signed gate by Q=−O on its outward cuts. If there are two in incomparable branches, both are outermost; since their nonzero integer charges sum to −1 in blocks, their absolute magnitudes sum to at least three. Their populations exceed the board budget by the one-gate bound. For two comparable lifts, the deeper lift cannot have magnitude ≥2, since the other already costs c². The two normalized charges are therefore −2 followed by +1. At the first of them the direction to the second has Q=−c, and its parent gate carries the remaining −c. These are its only nonzero signed gates.

In this last case the larger cyclic gap between the two gates is **at most 24 at 3431 and 34 at 5063**. The opposite ordinary even root in the direction of the deeper lift needs at least three blocks: the outer bank's c net parallel long steps have displacement of hexagonal norm a+b in the opposite bank's long-mesh units. The two banks have the same vector on an exterior-free cut. The [gate displacement inequality](../../../2026-11-26/semiprimes/gate-displacement/README.md) requires at least 2(a+b)>2c tiles there. This root, B, C and the deeper odd lift are distinct and outside the outer lift. They need at least 3c, 2c, the [axial reserve](../../../2026-11-26/semiprimes/axial-reserve/README.md) of 64 or 75, and c² tiles, respectively. Subtract these from N before applying 2cL. This counts actual populations, including any balanced intermediates.

## Reproduction

From this directory run

```sh
python3 orientation_check.py | diff - ORIENTATIONS.txt
python3 control.py | diff - CONTROLS.txt
```

The first check takes exact cyclic-polynomial minors at every projective frequency for all 66 pairs of oriented shapes. The second reconstructs the physical lifts and the torus endpoint equations on both complete 143 tilings and checks the polynomial identities by an independent integral calculation. The original 3431 and 5063 counts remain open; distributions with more oriented shapes at the charged lifts are allowed.
