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
