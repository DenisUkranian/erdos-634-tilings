# Monochromatic short lifts on the two F2 boards

**Theorem.** In either target tiling, at most three occupied ordinary positioned short lifts can have all their tiles of one sign. At 3431 at most one such lift can have 74 or 111 tiles, counting the two sizes together. At 5063 the previously excluded size 86 remains excluded. The theorem allows both signs, both parities and arbitrary populations and heights. The two original existence questions remain open.

Let U count the ordinary tiles in blocks of c, R count the occupied ordinary lifts and W be the sum of their absolute signed populations in blocks. Write m for the number of monochromatic ordinary lifts. The individual sign counts are multiples of c, so

    W + 2R ≤ U + 2m ≤ 97 at 3431 and ≤ 122 at 5063.

The axial lift C is excluded from all three totals. Its [physical reserve](../../../2026-11-26/semiprimes/axial-reserve/README.md) gives U ≤ 91 or 116. No conclusion here requires a native two-height tiling. The object being counted is the short lift in the [positioned tree](../../../2026-11-26/semiprimes/joint-cell-tree/TREE.md), before any projection that might merge different lifts.

## Counting disjoint physical components

Work in the standard vertex-phase frame. Take the minimal subtree H containing the two exterior markers C,T and every monochromatic ordinary lift. Call the latter vertices marks, counting T once if it is marked. For m > 0 let l(v) be the degree of a mark in H. Each direction out of v in H contains another specified vertex, so l(v) ≤ m+1. The degree identity for a tree gives Σ l(v) ≤ 2m, since every unmarked leaf is one of the two exterior markers.

A mark of n blocks has cn unmatched tiles. The actual half-turn mate would have opposite sign. All owners on an individual gate have the same hand. The [endpoint capacities](../../../2026-11-26/semiprimes/charge-variation/README.md) bound the number q of its tiles using that gate by floor(43cn/222) or 8n, respectively. Thus each mark uses at least six distinct gates. At least 4m used gates in total lead outside H. Keep the entire far component of each one. These components are disjoint, contain neither an exterior marker nor a mark, and contain short tiles. Indeed on an empty exterior-free side the physical cut identity pairs the other bank into actual whole half-turn mates (on each line the finite signed measure of interval starts equals its translate by c). This argument applies across split contacts. An occupied exterior-free subtree has an occupied root by the same tree theorem.

For an exterior-free cut write e,o for the signed far-side totals in blocks, on the parity of the far root and the opposite parity respectively. The two cut characters in the standard frame give

    P = ce − do,    Q = de − co,    d = a − b,

where P counts the far bank and Q the near bank with signs. In particular q = |Q| at a mark. This derivation permits either height step across each edge. No signed equation from a different frame is needed.

## Independent proof of the two multiplicity bounds

A positive q forces a charged vertex in the far component. Pick a deepest charged vertex. At a leaf it costs at least five or seven blocks by the [terminal bounds](../../../2026-11-26/semiprimes/joint-cell-tree/TREE.md). With one occupied child it costs at least five blocks itself by the [two-gate inequality](../../../2026-11-27/semiprimes/contact-area/TWO_GATE_POPULATION.md), and its child costs two. With at least two occupied children it costs at least three blocks itself since it has both signs, plus at least four in children. Thus each paid component costs at least five or seven blocks. At 5063 every mark costs at least three blocks by the size-86 exclusion. Consequently 31m ≤ 116. At 3431, 22m ≤ 91, so m ≤ 4.

Suppose there are four marks at 3431. If all have at least four blocks, the cost is at least 4·4 + 16·5 = 96. Otherwise one small mark has at least one used gate outside H, since its hull degree is at most five. On that gate 0 < q ≤ 21 < min(c,d), so both far parity sums are nonzero. The two-gate theorem gives a cost of at least ten blocks there. The total is at least 4·2 + 16·5 + 5 = 93. Both cases exceed 91.

Suppose there are at least two small marks at 3431. If m=3, two selected small marks have combined hull degree at most five. At least seven of their gates lead to mixed components costing ten blocks each. All three marks together use at least twelve gates outside H. The cost of the far components alone is at least 7·10 + 5·5 = 95.

It remains to treat exactly two marks, both small. There are at least eight used gates outside H, each costing ten blocks. Nine such gates already exceed the budget after adding the marks. There must therefore be exactly eight. Both marks use exactly six gates, with four inside directions in total. Each far component has size at most 91 − 4 − 7·10 = 17 blocks.

Here is a small arithmetic check independent of the recurrence below. Each such component has both parity charges nonzero, and every vertex has both signs. If it has t occupied vertices and size s, then s ≥ |e| + |o| + 2t. In particular |e|+|o| ≤ 13. For 0 < |26e−37o| ≤ 21 the two charges have the same sign. Substituting the positive magnitudes gives the following full list of (q,|e|,|o|):

    (3,7,5), (4,3,2), (7,4,3), (8,6,4),
    (11,1,1), (15,2,1), (18,5,4), (19,5,3).

For either q above 15 there are at most four occupied vertices, hence at most one has two or more occupied children. At least one parity has only vertices to which the strict two-gate bound applies when charged. If this parity carries charge magnitude b', its population is strictly greater than 10b'/3. The other parity of charge magnitude a' requires at least a'+2 blocks. In both orders of (5,3) and of (5,4) the combined cost exceeds 17. Thus every outside gate has q ≤ 15, and a gate of a two-block mark has q ≤ 11 by the list and its cap of 14.

A three-block mark among these two has at most three inside directions. Its six gates can therefore carry at most 3·21 + 3·15 = 108 of its 111 tiles. If both marks have two blocks, their eight outside gates and four inside directions carry at most 8·11 + 4·14 = 144 of their 148 tiles. This proves the theorem without the numerical optimizer.

## A charge bound that also applies when every lift has both signs

At a charged ordinary lift let g=|G|/c and let x be its minority population in blocks. Put p=cx+floor(αcg), with α=43/222 or 8/43. By the [two-sign gate capacity](../../../2026-11-26/semiprimes/charge-variation/README.md), p bounds the population of the majority sign on any one physical gate. Therefore at least k=ceil(cg/p) gates have strictly positive signed current when aligned with the local majority sign. Oppositely signed gates can only increase the required number.

Choose **any** set J of charged ordinary lifts. Take its spanning subtree with C and T. There are at least max(0,Σ(k−2)) aligned positive gates into pairwise disjoint exterior-free components outside it. Each costs A blocks, with A=5 or 7. For this use of the branch bound a component might itself contain an unselected monochromatic lift. Such a lift uses at least six gates. At most one leads toward the exterior, and the other five require disjoint occupied descendants of at least two blocks each. This already pays more than A. In the remaining components the deepest-charged-vertex proof above applies unchanged. Hence

    U ≥ Σ_{v in J} (g_v + 2x_v) + A max(0, Σ_{v in J} (k_v−2)).

This is simultaneous in the two height parities. For example let h count the nonmonochromatic lifts satisfying cg > 2p. Each has k≥3 and g≥4: at x≥1 the values g=1,2,3 fail this strict inequality on both boards. Each costs at least six blocks. Choosing these lifts together with the m monochromatic lifts proves

    22m + 11h ≤ 91 at 3431,       31m + 13h ≤ 116 at 5063.

In particular h ≤ 8 on either board even if m=0. This estimate charges the populations outside the subtree to physical gates with a signed current. It does not assume that an arbitrary terminal has zero charge.

## Bounds retaining the physical bank displacement

The [integer replay](replay.py) also prices the gates as a function of q and counts how many blocks remain after reserving one block per occupied ordinary lift. It uses the following independent vector constraint. In the short chart of an ordinary lift the sum of its oriented whole long sides at one gate is in cR, with R the triangular lattice. Take vector sums in the physical cut identity. The opposite bank has length-c steps in the short chart. For a native cut, take the component away from C. The full slant has displacement c² times a unit at height 2; in the height-1 chart it belongs to cR since cz belongs to R, and likewise at height 2. The only ordinary native endpoints are B and T. Off the native path the exterior term is zero. No such congruence at C is assumed.

At a monochromatic near bank rotate both charts so its long-edge character is positive. Its orientations now have even index. Conjugate the vector equation, if needed, so its hand factor is z = (a+bρ)/c, with ρ² = ρ−1. Conjugation preserves parity of the index. In its long chart, in units of c, the vector is (i−j,j−k) with nonnegative i+j+k=q (counts in directions 0,2,4). Its image in the short chart after multiplication by z must have integer coordinates X,Y. This condition applies even on a hull gate that separates the exterior markers.

On an exterior-free gate the far bank has the same vector (X,Y) in its own long chart. Its normalized directed character is χ = sign(Q)P, since the original long character is minus the tile sign on both banks. The signed differences of its antipodal direction counts, in directions 0,1,2, are X+t,Y−t,t where 3t = χ−X+Y. Thus t must be integral and its owner count is at least |X+t|+|Y−t|+|t|. The [displacement bound](../../../2026-11-26/semiprimes/gate-displacement/README.md) also requires 2 max(|X|,|Y|,|X+Y|) ≤ c times the far root's population in blocks. For q ≥ 3c the replay safely drops these vector restrictions.

### Finite arithmetic and infinite branches

For each exterior-free branch size s ≤ 48 enumerate a root population n ≥ 2 and an ordered forest of occupied children of total size s−n. The root charge g has |g| ≤ n−2 and g ≡ n mod 2. Impose the terminal bound at degree zero and the strict two-gate inequality at degree at most one when charged. For child states (e_i,o_i), set e=g+Σo_i and o=Σe_i. The absolute near currents of all children use at least D=Σ|de_i−co_i| distinct tiles at this root. Retain (e,o) only if D+|ce−do| ≤ cn. In the forest calculation it suffices to keep the smallest D at fixed child count and parity sums. This covers every actual branch by induction on size. Children with zero charge remain eligible.

Only for pricing the edge **at a mark** also require D plus the least possible far-bank owner count from the vector calculation to be at most cn. For each q that passes, take the minimum s over passing states. For the second price take the minimum ceil((s+|e|+|o|)/2), a lower bound on s minus the number of occupied vertices there. This follows from s ≥ |e|+|o|+2t. A branch beyond the cutoff costs at least 49 in the first measure and 25 in the second. For the second measure the minimum must include this fallback even when a short-branch price is known.

For a mark of size n and hull degree l, distribute its cn tiles across at most l inside gates and arbitrarily many outside gates. Allow unused hull directions. Apply the per-gate cap and integrality test to both groups, and charge the outside gates their individual prices. Add n or n−1 for the mark. Minimize first at fixed l and size class, then sum over m marks subject to Σl ≤ 2m. Discarding the remaining hull populations gives a lower bound in both measures. Each remaining ordinary lift has nonnegative cost after the one-block reserve. Sizes n up to the total ordinary budget suffice.

For example, with three marks at 5063, if none has 129 tiles then U ≥ 110 and U−R ≥ 69, so R ≤ 47. At 3431 three marks, one small, require U ≥ 80 and U−R ≥ 49. The [full tables](REPLAY.json) index rows by the number of marks and columns starting at zero by the number of small marks.

### Exact controls and remaining case

From this directory run

```sh
python3 replay.py | diff - REPLAY.json
python3 control143.py | diff - CONTROL143.txt
```

The [coordinate check](control143.py) independently reads the two complete 143 certificates, verifies the whole triangular coverage, reconstructs physical cuts through T-junctions, and checks both bank charts and the directed-character recovery against the actual CCW sides. There are 10 and 11 nonempty ordinary banks respectively. The ordinary sign inventories are (49,56) and (42,49). The target-specific constants are not applied to this different tile.

A board can satisfy the multiplicity theorem with every occupied ordinary lift containing both signs. The argument does not force even one monochromatic lift. In particular it does not close the remaining F2 cases or certify an answer for either original count.
