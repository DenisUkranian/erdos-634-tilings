# Erdős Problem 634 — independent Lean 4 verification package

This package formalizes **specific lemmas and conditional reductions** from
the three AI-assisted 13 December 2026 research drafts:

- [Arithmetic test for all triangle dissection counts](../research/2026-12-13/manuscripts/EP634_Criterion.extracted.txt)
- [Primitive bases and a quadratic parametrization](../research/2026-12-13/manuscripts/EP634_Classification.extracted.txt)
- [Scale semigroups and arithmetic parametrization](../research/2026-12-13/manuscripts/EP634_Semigroups.extracted.txt)

Those files are **text extractions** of user-supplied PDFs, which are
not stored as binaries in this PR. Consult the originals for formula layout.
In particular, in Criterion Theorem 1 the correct exponent is
`K = 96 ^ (6*(N+1))`; it is **not** `96 * (6*(N+1))`.

The exact proof-obligation inventory is in
[`CLAIMS.md`](../research/2026-12-13/manuscripts/CLAIMS.md).
All geometric and algorithmic statements not listed as kernel-verified
below remain pending, regardless of the output of the legacy Python audit.

## Modules and their mathematical content

| Module | Formalized scope | Still missing |
|---|---|---|
| [BetaArithmetic](Erdos634Formal/BetaArithmetic.lean) | Equivalence and monotonicity of beta's numerical height inequality; gap and consecutive-parameter bounds | Proof that real geometric beta tilings imply that inequality |
| [GridCertificates](Erdos634Formal/GridCertificates.lean) | Injection of `n²` integer-coordinate right triangles, common squared side lengths, vertices inside target | Disjoint interiors and exact union of the target |
| [CriterionArithmetic](Erdos634Formal/CriterionArithmetic.lean) | All 96 letters fit in the alphabet; unique mixed-radix decoding; exact `K=96^L` and `42(N+1)` identities; floor digit; word complement and fixed-length injectivity | Which words are geometric certificates and which coefficient counts them |
| [ScaleWindows](Erdos634Formal/ScaleWindows.lean) | Finite-prefix/full-tail residue classification; r or r+H generators below 2H; closure if finite prefix passes its closure tests | Additivity of actual tiling scales in all prescribed families |
| [QuadraticArithmetic](Erdos634Formal/QuadraticArithmetic.lean) | Zero/nonzero switch `floor(1/(1+C))`, its relation to residue generators, and quadratic expansion | The intended coefficient `C` being correct for all true tilings |
| [AngleDictionaries](Erdos634Formal/AngleDictionaries.lean) | Forward algebraic direction for all four angle multiplicity dictionaries | Converse and irrationality arguments |
| [ClassificationBridge](Erdos634Formal/ClassificationBridge.lean) | Conditional logical derivation of the exact quadratic classification formula | Geometric coefficient correctness, exhaustive primitive bases and eventual constructions |
| [PrimitiveBases](Erdos634Formal/PrimitiveBases.lean) | Generic square-divisor descent from eligible coefficients to minimal bases | Proof that the 13 geometric coefficient families exhaust all counts |
| [TriangleInequalities](Erdos634Formal/TriangleInequalities.lean) | Exact equivalence of strict triangle inequalities to three positive gap variables and linear side-row transformation (Criterion §2.1) | Rational feasibility algorithm for arbitrary row spaces |
| [PortEuler](Erdos634Formal/PortEuler.lean) | Algebraic Euler cycle identity and equivalence to the angle inventory count (Criterion §1) | Proving the angle inventory and topology from genuine geometric tilings |

| [CriterionSupport](Erdos634Formal/CriterionSupport.lean) | Common-word equivalence for matching complementary exponents, intersection cardinality for two finite accepted-word sets | Soundness/completeness of the P/Q word languages with respect to geometric tilings |
| [PolynomialOverlap](Erdos634Formal/PolynomialOverlap.lean) | Polynomial coefficient equals common-word count; bound `coeff_n(PQ) ≤ n+1` for 0/1 coefficients (latest step pending CI) | Identifying the manuscript dynamic-program polynomials with these exact finite supports |
| [BracketWords](Erdos634Formal/BracketWords.lean) | Base-96 bracket decoder, balanced-parenthesis checker, checks for N=2 18-digit example | General completeness of the nested bracket model |
| [BaseDigits](Erdos634Formal/BaseDigits.lean) | Exact extraction of base-b digits through division by powers, without carry when coefficients fit | Global generating-series construction |
| [ExamplePortTwo](Erdos634Formal/ExamplePortTwo.lean) | Exact involutions and side/corner cycles of the manuscript N=2 word, distinct Euler side/vertex counts | N=2 geometrical interpretation and full general case |
| [ExampleTwoInventories](Erdos634Formal/ExampleTwoInventories.lean) | Explicit N=2 local cap/flat/side/angle inventories (pending latest CI audit) | Universal port soundness/completeness |
| [TwoTileGeometry](Erdos634Formal/TwoTileGeometry.lean) | Explicit covering by two reflected right triangles; squared-distance isometry; intersection on median | General N tiling classification |
| [RankOneCatalogue](Erdos634Formal/RankOneCatalogue.lean) | Finite enumeration of 7 primitive rank-one vectors up to sign/permutation among all bounded triples | Geometric argument imposing the bounded, balanced rows |
| [RankOneSideCharts](Erdos634Formal/RankOneSideCharts.lean) | Positivity/triangle inequalities on 7 parametric charts, selected cosine and Pythagorean identities | Full analytic necessity and converse for arbitrary angle rows |
| [BoundaryFreeCoverage](Erdos634Formal/BoundaryFreeCoverage.lean) | Equality of interior indicators on any dense subset implies exact closed coverage and pairwise open interior disjointness for finite regular-closed regions | Showing valid port certificates yield the identity off the seam set |
| [ActualIndicatorBridge](Erdos634Formal/ActualIndicatorBridge.lean) | Dense-set unit interior-indicator identity, with explicit regularity, interior-identification, congruence and cardinality assumptions, implies the genuine geometric `IsTriangleTileCount N` predicate | Port-to-winding identity and discharge of geometric regularity hypotheses |
| [NumericalSemigroupGeneration](Erdos634Formal/NumericalSemigroupGeneration.lean) | Formal generation of every cofinite finite-prefix scale set by `H` and residue generators, under explicit prefix-additivity assumption | Geometric proof of closure and tails for each tile family |

All conditional inputs are **explicit theorem hypotheses**. None is
introduced as an `axiom`, `sorry` or an `admit` for a missing
geometric implication.

## Formal versus mathematical completeness

A green Lean CI result certifies the proofs of the declarations actually
compiled. It does **not** mean that the manuscript's port criterion,
topological sphere development, all-scales geometric semigroup,
coefficient generating-function equality, or all-integer classification
have been kernel-checked. They remain major proof obligations.

## Build and axiom audit

Use the pinned Lean 4 and Mathlib release in `formal/`:

```sh
lake update
lake exe cache get
lake build
```

The GitHub Actions workflow `.github/workflows/lean.yml` builds the
root `Erdos634Formal` and runs a transitive axiom audit. The allowed
standard axioms are `propext`, `Classical.choice`, and `Quot.sound`.
The repository's older `verify.yml` workflow separately verifies
Python checks and the SHA-256 inventory; it does not check the
research proofs directly.

Every claim about complete resolution of Erdős 634 requires a separately
verified proof of the missing geometric bridges, not just the execution
of the coefficient or Python tests.
