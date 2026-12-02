# One-hand triples at an outermost remote odd charge

Use the hypotheses and notation of [the odd-center theorem](SHORE_TRANSPORT.md). All cuts below the remote odd lift v have zero far odd total. Their signed currents are d times integral far even charges in blocks. The absolute value of each such block total is less than c and is at most 20 or 30 respectively by the earlier sign-variation bound. Let g be the absolute local charge in blocks, also at most 20 or 30. In the formulas one may change the overall charge sign.

**An antipodal pair plus a third shape of the same hand is impossible even at a general ordinary lift.** The third shape uses one short axis absent from the pair. The endpoint row on that axis makes the third shape's apex array invariant under translation by its short step on that axis. This step changes the gate label by a unit modulo c. Thus every one of the c gates has exactly the same positive number S of third-shape owners. None has a physical antipode among the allowed shapes. Every exterior-free sector on these gates must contain short tiles, since an empty sector pairs all near owners into actual whole half-turn mates. At most two sectors contain exterior markers.

At least one gate has zero signed current. Otherwise the exterior-free sectors cost at least five or seven blocks apiece by the [disjoint charged-branch reserve](../monochromatic-lifts/README.md), exceeding either board. At a zero-current gate the pair's signed count offsets the singleton's signed count. Modulo the short lattice period c, its net long vector is thus, up to a sign, S times the difference of the pair and singleton long steps normalized to the same tile sign. This difference is nonzero in the residue plane. Indeed multiplication by a+bρ (or its conjugate) has one nonzero split component, and the signed heading units in that component are the distinct powers of a primitive cube root, indexed by heading modulo three. The two axes differ. The vector congruence at an ordinary gate forces c to divide S. This costs at least c² tiles locally plus 2c(c−2) in exterior-free sectors, exceeding N in both cases.

## Three headings without antipodes

Normalize the hand to positive. The mixed-sign triples without antipodes are rotations of (0,1,2); the monochromatic triples are rotations of (0,2,4). Every nonempty gate is active, since none of its owners has a mate. The gate towards the exterior must be of the selected hand in the mixed-sign case unless d divides gc. When it is not of this hand, the calculations below still apply: choose any label as the exceptional label, exclude its sector from the bill, and use gc ≡ 0 modulo d in the modular profile. For the cubic test below one must in this case also account for its possible remote current; this is automatic in the following formulation.

Write I_j(t) for the number of tiles with heading j and acute gate label t. Set r=−a/b modulo c, U_j=(x_j,y_j) and δ_j=a(x_j+r y_j). The apex label is t+δ_j. Summing the short endpoint rows along label fibers for the mixed triple shows that the three differences I_j(t−δ_j)−I_j(t) agree. Their signed gate total is q=I_0−I_1+I_2. When the exterior direction is in the other hand, all the selected gates face remote sectors. Choose any one of these as label zero and omit its sector. In both cases the remaining c−1 sectors are exterior-free, and

    q(X) = ±gc + d Σ_{i=1}^{c−1} e_i (X^i−1)

in the cyclic group ring, since the total is ±gc and every q(i) for i≠0 is d times a bounded signed integer. The exterior reserve used below is outside *all* the counted sectors.

### At least three nonzero currents outside label zero

Put f_j=X^(δ_j)−1. The projected rows read f_j I_j=P with the same P for all j. Therefore f_0 f_1 f_2 q=(f_1 f_2−f_0 f_2+f_0 f_1)P. Evaluate in the following cubic quotient rings over prime fields:

| c | coefficient prime | cubic relation |
|---|---:|---|
| 37 | 223 | X³+30X²−53X−1=0 |
| 43 | 823 | X³−45X²−54X−1=0 |

The [integer checker](single_hand_profiles.py) verifies X^c=1, the vanishing of the sum of its first c powers, and the vanishing of the parenthesized factor. Each f_j is a unit: its exponent is nonzero modulo c, and the geometric sum at X^(δ_j) vanishes, so the product of 1−X^(δ_j) with an integer polynomial equals c, a unit. Hence q evaluates to zero. Form the set of all d e (X^i−1) over 1≤i<c and |e|≤20 or 30. No two members add to −gc for any permitted g. The set contains zero and is closed under negation. This proves the claim, including signed charges and repeated labels, without assuming irreducibility of the cubic.

### Few empty gate labels

For completeness the Fourier step is a finite exact calculation. Apply the three short-axis endpoint rows to the three apex inventories at each frequency w of the residue plane. All three coefficients vanish when the column determinant is nonzero. [empty_fibers.py](empty_fibers.py) uses the integer cyclic determinant routine from the three-shape theorem. For the mixed triple the only exceptional projective normals are the gate form and the three short-axis normals. For the monochromatic triple there is one additional exceptional normal.

Write p=(t,0)+s(−r,1). For each nonzero longitudinal Fourier frequency in s there are at most k=3 or k=4 exceptional characters contributing to any one apex array along the successive t fibers. For longitudinal frequency one, normalize each off-gate normal w=(x,y) by dividing by y−rx. Its transverse frequency is then x/(y−rx). Other longitudinal frequencies multiply all these frequencies by a common nonzero scalar. If k gate labels are empty, each template's apex array vanishes on k translated fibers (the shift by δ_j is fixed). The resulting k-by-k Fourier minor is invertible: the checker expands the determinant over permutations and reduces its exponents modulo c. Its coefficients are not all equal, which suffices by the prime cyclotomic polynomial. Translation permits starting at label zero, and Galois conjugation covers every nonzero longitudinal frequency. Thus each inventory would be constant along every gate fiber. Every I_j(t) would be divisible by c.

On a remote gate this would imply q=d e divisible by c, hence e=0 by the variation bound. For the mixed triple this contradicts the cubic test. For a monochromatic triple this forces every remote gate to be empty, contrary to the [twelve occupied gates](GATE_SUPPORT.md). Thus the mixed triple has at most two empty labels and the monochromatic one at most three. In the latter case at least c−4 gates lead to disjoint charged exterior-free components, already exceeding the budget. This excludes the monochromatic triple.

### Population cost for the mixed triple

Modulo d the signed current array is supported at zero. The checker solves the cyclic difference equations and signed rows for a source of size c there, normalizing I_0(0)=I_1(0)=0. It verifies full column rank and consistency separately modulo 2 and d/2 (prime on both targets). The two residues reconstruct an array R modulo d. Every genuine profile reduces to ±gR plus a constant triple (f,h,h−f). Indeed such shifts preserve the signed row, and can impose the two normalizations. Enumerate all d² shifts and reduce entries to least nonnegative representatives. At a label let P be the sum of the two positive representatives and H the negative representative.

A neutral remote gate then costs at least 2 max(P,H) local tiles and 2c remote tiles if P+H>0. A nonzero-current remote gate costs at least P+H locally and Ac remotely (A=5 or 7). The latter cost exceeds the former for every tested label. Sum the neutral prices at the nonzero labels (indices 1 through c−1), add the three smallest upgrades forced by the cubic test, and include P+H locally at zero. A separate bound for the same local and remote populations is c(g+2)+2c(c−3)+3c(A−2), since v has both signs, at most two labels are empty, and at least three of the occupied remote sectors carry nonzero current.

Add the axial reserve of 64 or 75 tiles. The exterior sector also pays at least c max(2,g−1) in odd tiles. Indeed the remaining signed odd total there has magnitude at least (g−1)c. If there is another charged odd lift it is outside all the counted descendant sectors. Otherwise B is occupied: if B were empty its zero slant current would force d to divide c² or 2c² by the native cut formula, since the only charged odd lift has charge −c. The axial reserve and these odd tiles are disjoint.

The minimum certified board floors over all signs, shifts and charge magnitudes are **3912** at 3431 and **5149** at 5063. [The replay output](SHORE_TRANSPORT.txt) includes the lower bound for each magnitude. No placement catalogue or solver termination condition enters this proof.
