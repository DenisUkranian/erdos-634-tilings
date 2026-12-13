# Lean 4 formalization (not a complete solution)

This is an independently built Lean package for **Erdős Problem 634**.
The source modules are [BetaArithmetic.lean](Erdos634Formal/BetaArithmetic.lean) and [GridCertificates.lean](Erdos634Formal/GridCertificates.lean).

## What the Lean kernel checks

The lemmas are exact arithmetic consequences of the beta height condition

```
HeightNecessary e f m := f^2 ≤ m * (f^2 - e^2).
```

In particular:

* The condition is equivalent to `m*e^2 ≤ (m-1)*f^2`.
* A positive `e` makes the condition impossible at `m=1`.
* At `m=2` it forces `2*e^2 ≤ f^2`.
* For `0<e<f` it forces `f < 2*m*(f-e)`.
* For consecutive parameters `e=f-1` it forces `f<2*m`;
  hence at scale two, `f≥4` is excluded by the condition.
* The nominal beta count has the algebraic divisibility and
  scaling properties given in the file.
* The two kinds of triangular grid cells satisfy the counting identity.
* An explicit collection of `n²` lattice triangles is indexed without duplicates; every cell has squared edge lengths `1, 1, 2` and all its vertices lie inside the large triangular region. **The formalization does not yet prove that the cell union covers the target or that interiors are pairwise disjoint.**

## Mathematical scope (essential)

These are **conditional arithmetic theorems**. The Lean development does
**not** prove that every real geometric tiling implies `HeightNecessary`.
The implication is currently argued in the manuscript
[HEIGHT_BOUND](../research/2026-12-13/beta2/HEIGHT_BOUND.md) and is
not kernel-checked. Nor is the all-families reduction to thirteen
shapes formalized. The existence or nonexistence of any specific
unresolved count is **not** established here.

A green CI badge means only that these specifically named Lean
declarations compile (and that no unauthorized axioms are used when
the axiom audit runs). It is not proof that Erdős 634 is solved.

## Reproduce

With Lean installed, from `formal/` run:

```sh
lake update
lake exe cache get
lake build
```

The toolchain and Mathlib dependency are pinned to the same release.
