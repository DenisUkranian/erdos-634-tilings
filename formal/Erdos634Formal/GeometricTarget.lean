import Mathlib

/-!
# Erdős Problem 634: the exact geometric statement to be classified

The formal definitions here match the meaning of
FormalConjectures/ErdosProblems/634.lean (google-deepmind/formal-conjectures):
a nondegenerate Euclidean target triangle, a finite set of congruent
nondegenerate tile triangles, pairwise disjoint tile interiors, and
exact closed-interior coverage. No tilings are invented by definition.

There is deliberately NO theorem in this file claiming
"arithmetic coefficient > 0 ↔ IsTriangleTileCount N".
The full bridge to the P/Q port certificate is a separate open obligation.
The generic geometric target is used so future work need not confuse
the conditional arithmetic formulas with the actual original problem.
-/

namespace Erdos634
namespace GeometricTarget

/-- Nondegenerate Euclidean triangle in two real dimensions. -/
abbrev Triangle := Affine.Triangle ℝ (EuclideanSpace ℝ (Fin 2))

/-- Interiors of the two tile triangles must not overlap. -/
def InteriorDisjoint (t₁ t₂ : Triangle) : Prop :=
  t₁.interior ∩ t₂.interior = ∅

/-- Congruence up to permutations of the three edges. -/
def Congruent (t₁ t₂ : Triangle) : Prop :=
  ({dist (t₁.points 0) (t₁.points 1),
    dist (t₁.points 1) (t₁.points 2),
    dist (t₁.points 2) (t₁.points 0)} : Multiset ℝ) =
  ({dist (t₂.points 0) (t₂.points 1),
    dist (t₂.points 1) (t₂.points 2),
    dist (t₂.points 2) (t₂.points 0)} : Multiset ℝ)

/-- No gaps: the tile closed interiors cover exactly the target. -/
def Covers (target : Triangle) (tiles : Finset Triangle) : Prop :=
  (⋃ t ∈ tiles, t.closedInterior) = target.closedInterior

/-- The actual Erdős 634 set of admissible positive tile counts.
This is NOT the weaker property of having an abstract port word. -/
def IsTriangleTileCount (N : ℕ) : Prop :=
  ∃ target : Triangle, ∃ tiles : Finset Triangle,
    tiles.card = N ∧
    (∀ t₁ t₂ : tiles, t₁ ≠ t₂ → InteriorDisjoint t₁ t₂) ∧
    (∀ t₁ t₂ : tiles, Congruent t₁ t₂) ∧
    Covers target tiles

/-- The geometric target agrees, definitionally, with the explicit
closed-triangle tiling formulation: the four conjuncts can be opened
without any extra assumptions. -/
theorem tile_count_iff_explicit (N : ℕ) :
    IsTriangleTileCount N ↔
      ∃ target : Triangle, ∃ tiles : Finset Triangle,
        tiles.card = N ∧
        (∀ t₁ t₂ : tiles, t₁ ≠ t₂ → InteriorDisjoint t₁ t₂) ∧
        (∀ t₁ t₂ : tiles, Congruent t₁ t₂) ∧
        (⋃ t ∈ tiles, t.closedInterior) = target.closedInterior := by
  rfl

/-- The classification objective is an equality of SETS of natural
numbers; it cannot follow from a green CI badge for numerical lemmas. -/
def ActualSpectrum : Set ℕ := {N | IsTriangleTileCount N}

end GeometricTarget
end Erdos634
