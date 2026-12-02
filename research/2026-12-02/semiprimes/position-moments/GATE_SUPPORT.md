# A mixed-sign odd charge is compulsory

In any tiling of either target F2 board there is an odd short lift with **both signs, nonzero signed population and at least seven occupied outgoing gates**. An occupied outgoing gate means that at least one tile at the lift points its long side towards that neighbor. Such an edge can have zero current, and the opposite bank can be empty.

There is at most **one** monochromatic ordinary short lift on the whole board. If present, it uses at least **twelve** occupied outgoing gates. Its population in blocks of c lies in 5 through 20 at 3431 and 4 through 25 at 5063. These conclusions allow arbitrary heights and contact subdivisions.

There is also a quantitative bound without any restriction on the sign inventories. At an ordinary lift of size n the combined population m on **any one gate of each hand** satisfies 1681m ≤ 1001n at 3431 and 1709m ≤ 1001n at 5063. This applies to the two native directions at B. In particular if B has 3c tiles, at least 45 or 54 of its owners, respectively, point outside those two directions. The gates in this last count need not all have unmatched owners.

## Physical equations and the six-gate census

Use the standard short chart from the [positioned endpoint theorem](README.md). For an apex p of template (j,h), set u=p−aU_j and v=p+bU_(j+h), with U_j=ρ^j. Work in the finite residue plane D. Each column has short endpoint rows h([p]−[u]) on axis j and h([v]−[p]) on axis j+h, axes modulo 3. Its third row, at its own physical gate, is h([u]−[v]). The sign of the tile is h(−1)^j.

At an ordinary short lift the weighted sum of columns vanishes. For the two short rows, sum actual CCW boundaries on the physical contact intervals assigned to this marker. Complementary long edges have equal endpoint residues. For the third row take the endpoint boundary of the entire two-bank cut, keeping the gate fixed. The opposite-bank steps again have equal endpoint residues. A separating cut can use the complete slant as exterior term, whose endpoint residues agree in the ordinary native charts. This leaves the near-bank long row zero. All operations use whole sides after cancelling the subdivisions. No source-free equation at the axial core is used.

The gate for hand h has label φ_h(u)=φ_h(v), where φ_h(x,y)=x+ry and r is −a/b or −b/a modulo c for the positive or negative hand. Thus within a hand and at a specified endpoint residue the gate is already determined. [gate_census.py](gate_census.py) proves that every ordinary inventory on at most six occupied gates has zero signed total. Its input range is exhaustive for this support size:

* Conjugation exchanges hands and reverses the overall sign. Place the larger label set on the positive hand. Empty hands are included.
* A translation shifts the two label origins independently because the two forms are independent. Rotation by ρ multiplies positive labels by r and permutes the short axes. Choose a representative of the larger label set modulo its translations and these six rotations. Keep representatives of the smaller set modulo translation alone. The resulting list may have duplicates but covers every pair. Augmentation of smaller representatives by every missing label covers every larger orbit.
* For both hands present, a fixed gate, heading and apex y determine x uniquely, so each enumerated gate contributes all 6c slots. For a single hand, sum all endpoint rows along fibers of φ instead. Each heading has one projected slot per gate. This relaxation suffices for the implication proved below.
* Delete every column having a nonzero endpoint entry in a row of just one sign. Nonnegative multiplicities force its coefficient to vanish. Iterate. If this empties an asserted gate, that support is impossible. Otherwise append the tile sign as an additional coefficient and eliminate each surviving column using integer cross multiplication. Whenever its endpoint part reduces to zero, its sign coefficient must also reduce to zero. The resulting echelon basis certifies that the sign functional vanishes on the entire rational kernel. In particular it vanishes on every actual inventory of that support.

The [census output](GATE_CENSUS.txt) records the prime, support size, number of label configurations tested and number requiring the last rank test. For six gates the checks cover 27327 and 54600 configurations. They make no assertion of realizability for the configurations passing the peeling test.

## Twelve gates of a single sign

Here the local argument only needs nonnegative multiplicities and the signs of the endpoint rows. Rotate, reflect and translate a chosen occupied tile to the positive hand, heading zero, apex zero. All tiles at its lift then have positive sign. The [branch checker](monochrome_gates.cpp) lists all 6c² positive slots explicitly and considers the six signed row entries of each. For any occupied slot, each entry requires at least one other occupied slot with the opposite entry at the same row.

The recursive certificate uses a set S of chosen gate labels and a disjoint forbidden set. A clause for a slot means that if the slot occurs, at least one of the optional gate labels in the clause occurs. The empty clause rules out that slot. A forbidden slot has empty clause. A slot at an optional gate has its gate as a singleton clause. For a chosen slot, use one of its rows and take the union of valid clauses for **all** opposite slots on that row. If some opposite slot lacks a clause at this depth, discard that row. Induction on depth proves every returned clause. An undecided seed aborts the verifier. For a nonempty seed clause branch on the first member that is present, forbidding all earlier members. With eleven gates already chosen, a clause containing only optional gates is a contradiction. This argument covers extra slots on already chosen gates without treating any chosen gate as a single tile. The exact tree visits 5534069 and 5718637 nodes. The compiler needs 128-bit unsigned integers and assertions enabled.

For two monochromatic marks take their spanning tree with the exterior markers. The two marks have combined degree at most four there, by the tree degree sum. At least twenty of their occupied gates therefore lead into disjoint exterior-free components. Each such gate has nonzero signed current, so each component costs at least five or seven ordinary blocks by the [charged branch reserve](../monochromatic-lifts/README.md), including any further monochromatic lift it might contain. The components alone exceed the budgets of 91 or 116 blocks. Thus at most one mark can occur. Since the odd charges sum to −c, if all charged odd lifts were monochromatic there would be exactly one, with exactly c tiles. The earlier ordinary minimum of two blocks rules this out.

For a single mark at least ten occupied gates lead outside the two exterior directions. [singleton_reserve.py](singleton_reserve.py) uses the established integer branch floors on each. At fixed mark size n blocks it allows two free gates (possibly empty) and requires at least ten paid gates. It assigns all cn tiles, with the previously proved single-gate cap and displacement test. The recurrence first adds ten positive paid sizes, then permits any number of additional paid sizes. The prior branch recursion includes balanced descendants. It applies here since all other lifts are now known to have both signs when occupied; for an unenumerated size above 24 use the lower bound 25. The [output](SINGLETON_RESERVE.txt) excludes sizes 2,3,4 at 3431 and 3,26 through 30 at 5063 within the previous sign-variation ranges. It is a lower-bound calculation.

## Two opposite-hand gates

For an independent population bound put the two selected labels at zero simultaneously. [opposite_quota.py](opposite_quota.py) uses the integer potentials in [opposite_weights.json](opposite_weights.json). Rotate each axis and point together to axis zero, identifying the two half-turn representatives as in the code. For every apex and template the check evaluates the potential on its two short rows. Write s for that sum. For (L,K)=(1681,1001) or (1709,1001) every slot satisfies

    s + L·1[selected] ≤ K.

The integer maxima off and on the selected gates are (1001,−681) and (1001,−709), respectively. Summing and using the physical endpoint equations proves the quota. For c=7 the same certificate construction gives (L,K)=(1200,1000). The [coordinate control](gate_census_control.py) reconstructs the two complete 143 tilings, independently forms the short and gate rows from the directed edges, compares residue labels with physical neighbors, and sums the potentials for each of the 49 possible pairs of labels.

## Consequence for the corrected even charge

Suppose B is the only odd lift with nonzero signed population. For each sector from B write e for its even signed population in blocks, adding d=a−b to the tile total before division by c on the axial sector only. The corrected sector charges sum to zero. In the standard native frame the two currents from B are −2c+d e_C and c+d e_T. Their absolute values sum to at most the number of B owners on those two gates. Therefore

    d(e_C−e_T) ≥ 3c − floor(K n_B/L).

In particular, if e_C=e_T=0, B costs **at least seven blocks on either board**: its population is an odd multiple of c and even 5c gives floor(5cK/L)<3c. This involves only the two specified sector totals and allows balanced or charged descendants elsewhere.

If the entire odd population consists of 3c tiles, there must be a mixed-sign charged odd lift by the preceding theorem. Separate sign divisibility makes its minimum 3c. Thus it is the only occupied odd lift and has charge −c. It must be B: if B were empty, its slant-sector current would vanish. With O the far odd total equal to 0 or −c, the native identity 0=dE_T/c−O+c would force d to divide c² or 2c², impossible on either board. The displayed inequality now gives e_C−e_T at least 2 at 3431 and at least 3 at 5063. At least five occupied gates of B lie outside the two native directions. This deduction concerns signed sector totals, not a lower bound of five nonzero remote currents.

## Replay

From this directory with assertions enabled:

```sh
python3 gate_census.py | diff - GATE_CENSUS.txt
g++ -O3 -std=c++17 monochrome_gates.cpp -o /tmp/erdos634-mono
/tmp/erdos634-mono | diff - MONOCHROME_GATES.txt
python3 singleton_reserve.py | diff - SINGLETON_RESERVE.txt
(python3 opposite_quota.py && python3 gate_census_control.py) | diff - OPPOSITE_QUOTA.txt
```

Both F2 boards remain open. A mixed-sign odd charge can occupy more than six gates, and positive populations at many gates do not by themselves force nonzero signed currents there.
