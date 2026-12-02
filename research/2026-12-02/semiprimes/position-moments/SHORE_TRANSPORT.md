# A charge bound from both shores of the physical contact tree

**Odd-center theorem.** Let v be any odd short lift, n its population and M the number of other tiles whose long marker is v. For arbitrary tilings of the respective F2 boards,

| Board | Center at B | Any odd center |
|---|---|---|
| 3431 | n+(7/2)M ≤ N+8 | n+(7/2)M ≤ N+8+4c/3 |
| 5063 | n+(39/10)M ≤ N+8 | n+(39/10)M ≤ N+8+4c/3 |

**Consequence for oriented shapes.** If B alone carries the odd charge, it must use at least **four** oriented shapes on both boards. This excludes the last three-shape heading previously allowed at 5063. More generally, take any charged odd lift off the exterior path with no charged odd lift farther out in its subtree. If it has at most three shapes, it consists of **two antipodal shapes**, has just one gate of nonzero signed current and costs at least |g|c² tiles for signed charge gc. Consequently every board has either a charged odd lift with at least four shapes or a remote charged odd lift of this antipodal type. Many zero-current gates can still be occupied.

## Charging excess owners to distant tiles

Root the joint-cell tree temporarily at v. Each neighbor u is even. Select its gate to v, which has m owners, and consider the other outgoing gates of u. Let S be the component beyond one such gate, Q its near signed count at u and E,O the standard signed populations in S in tiles. Solving the two physical cut characters in [TREE.md](../../../2026-11-26/semiprimes/joint-cell-tree/TREE.md) with the far root odd gives **Q=dO/c−E**, including for a cut separating the exterior walls. The exterior terms cancel in this equation. The two character equations follow by summing over either cut component with its assigned CCW walls and are independent of the temporary rooting.

Let V be the sum of the near CCW long steps on this gate, in the short chart of u in units of c. Endpoint balance gives V equal to the opposite bank's vector plus the exterior displacement in the same units. Every far step is one of the six units in this chart. If m' tiles point back to u at the far odd root, then 2m' is at most that root's population by the [single-gate bound](SHORE_LINES.md). This last coefficient is used only on the target boards.

The local certificate works with the selected hand normalized to + by conjugation if needed. Conjugation reverses CCW orientation and the global sign convention, preserving the absolute bounds on Q and vector projections. Translate the selected label to zero. Write t for the normalized positive-hand gate label. For certain integer coefficients D,L, axis potentials W, signed weights F and covectors (X,Y), the certified sum at u satisfies

    L m + short endpoint score
        + Σ_t (F_t Q_t + (X_t,Y_t)·V_t) ≤ D n_u.

The sum here is over the normalized positive hand only and its coefficient at zero vanishes. For reproducibility, [shore_transport.py](shore_transport.py) checks each projected apex, heading and hand separately. In this chart a positive-hand CCW long step of heading j, with U_j=(x,y), is (−ax+by,−bx−(a+b)y)/c. The short score is the two endpoint differences of the [ordinary short chart](README.md). Each W is bounded by 2D in absolute value. The summed short score vanishes except at C, where two axial endpoint differences cost at most 8D. The slant endpoints coincide modulo c at T.

For every label, |F|≤D and max(|X|,|Y|,|X−Y|)≤βD, where β≤2(1−d/c) and β≤1. These three evaluations bound the projection on each of the six opposite-bank steps. The amount needed to pay the signed and vector terms at this gate, divided by D, is at most

    |E| + (d/c)|O| + β m' + β ||exterior displacement||_hex .

The first three terms together cost at most the population of S: the far root is odd, and (d/c)+β/2≤1. The components S are pairwise disjoint, even when their physical height ranges overlap. Their populations, the populations of the even neighbors, and n account for the whole board. This is why paying the current and the displacement simultaneously gives a board bound.

For center B every such exterior displacement is zero. At another odd center at most one of these cuts separates C from T. Indeed only C and T are even on the exterior path, and another odd lift cannot neighbor both in a tree. The displacement on a separating cut has Euclidean length c in the chosen units (the slant length is c²). In axial coordinates the hex norm max(|x|,|y|,|x+y|) is at most 2/√3 times Euclidean length, hence less than 4c/3. This proves the table. All cut vectors use whole physical sides after subdividing for cancellation, so T-junctions are included.

## The two-handed triple

The [three-template classification](THREE_HANDS.md) leaves an antipodal pair F,H and a singleton S whose short lengths exchange the pair's axes. Every gate current of this lift is divisible by c. At B under the sole-charge hypothesis, the [native profile theorem](JOINT_GATES.md) gives S=c, F−H=−2c in the sign of F, and population at least 2775 or 3741. Both hands are necessary there by the native cut equations.

At a remote lift as in the theorem, any outward cut has O=0 and near current dE/c because the near lift is odd. Here E/c is integral with absolute value less than c by the corrected even variation bound. Since c divides the current and is coprime to d, E=0. Thus every outward gate has zero current. All singleton tiles point along the unique gate towards the exterior and the pair has zero signed difference at every gate. In the triple's own signs the profile has S=sc and F−H=0. The singleton has one occupied label and the [joint profile equations](JOINT_GATES.md) are homogeneous in s for this input. The assignment lower bound scales linearly: K,L and the entrywise maximum defining the assignment matrix all scale by s. The unit prices are 2257 and 3139, so s≥2 exceeds the budget even before pricing the shores.

For s=1 each transverse residue class on either short axis contains one singleton apex. With k=(F−H)/c, the paired differences in each of the c classes have mean k. The signed lengths on the two families are aD_i−b and a−bD_i, respectively, up to overall sign. Their absolute sums divided by c are lower bounds on distinct incoming owners by [physical support cancellation](SHORE_LINES.md). No exterior side has an odd marker. Interpolate absolute value between the two allowable consecutive differences straddling k (modulo c the differences are b/a and a/b on the respective axes). The two-hand triple would therefore require:

| Board | Center | Minimum n | Minimum M | Minimum whole-board population |
|---|---|---:|---:|---:|
| 3431 | B | 2775 | 584 | 4811 |
| 3431 | remote | 2257 | 600 | 4300 |
| 5063 | B | 3741 | 504 | 5699 |
| 5063 | remote | 3139 | 528 | 5133 |

Each exceeds its target. See the [one-hand proof](ONE_HAND_CURRENTS.md) for the other triples. With at most two shapes the previous [antipodal and gate-spacing theorem](README.md) gives the claimed |g|c² bound since only the inward gate can carry current. If there is a remote odd charge, a deepest one exists. Otherwise B carries the entire odd charge −c.

## Replay and control

Run from this directory with assertions enabled:

```sh
(python3 shore_transport.py && python3 empty_fibers.py && python3 single_hand_profiles.py && python3 shore_transport_control.py) | diff - SHORE_TRANSPORT.txt
```

The [coordinate audit](shore_transport_control.py) rebuilds both full 143 tilings, selects gates by their physical joint-cell lifts, and computes short scores in both reflected and unreflected charts. Separately it verifies the even-to-odd current equation and the complete vector difference using the original directed segment endpoints and the actual walls on each side. It checks 17 and 23 even-to-odd cuts, respectively. The c=7 gate certificate has zero vector weights and does not use a target-specific far-root capacity.

Both original cases remain open. The theorem permits an odd charge with four or more shapes and it permits the antipodal alternative away from the native path.
