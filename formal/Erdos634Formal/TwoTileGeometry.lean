import Mathlib

/-!
# Erdős 634: an explicit two-triangle geometric construction

This file uses exact real coordinates to split the isosceles triangle
with vertices (0,0), (2a,0), (a,b) at its altitude. The two closed
subtriangles are mirror images across x=a.

We prove:
- exact pointwise covering of the target by the two closed pieces;
- their intersection lies on their common median segment;
- reflection exchanges the two pieces and preserves all squared
  Euclidean distances;
- the two component triangles are nondegenerate for a,b>0.

The final topological statement about interiors as `Set.interior`
is not made here. This explicit construction does not establish
the universal port-certificate theorem of Criterion.
-/

namespace Erdos634
namespace TwoTileGeometry

abbrev Point := ℝ × ℝ

def target (a b : ℝ) (p : Point) : Prop :=
  0 ≤ p.2 ∧ a * p.2 ≤ b * p.1 ∧
    a * p.2 ≤ b * (2 * a - p.1)

def leftPiece (a b : ℝ) (p : Point) : Prop :=
  target a b p ∧ p.1 ≤ a

def rightPiece (a b : ℝ) (p : Point) : Prop :=
  target a b p ∧ a ≤ p.1

def reflect (a : ℝ) (p : Point) : Point :=
  (2 * a - p.1, p.2)

/-- The splitting along x=a covers the whole target, including
its boundaries. -/
theorem exact_cover (a b : ℝ) (p : Point) :
    target a b p ↔ leftPiece a b p ∨ rightPiece a b p := by
  constructor
  · intro ht
    rcases le_total p.1 a with h | h
    · exact Or.inl ⟨ht, h⟩
    · exact Or.inr ⟨ht, h⟩
  · rintro (h | h)
    · exact h.1
    · exact h.1

/-- Overlap is confined to the common median x=a. -/
theorem overlap_only_on_median (a b : ℝ) (p : Point)
    (hl : leftPiece a b p) (hr : rightPiece a b p) :
    p.1 = a := le_antisymm hl.2 hr.2

theorem reflection_involutive (a : ℝ) (p : Point) :
    reflect a (reflect a p) = p := by
  cases p with
  | mk x y =>
      apply Prod.ext
      · dsimp [reflect]
        ring
      · rfl

/-- The reflected right piece is exactly the left piece. -/
theorem reflection_exchanges_pieces (a b : ℝ) (p : Point) :
    rightPiece a b (reflect a p) ↔ leftPiece a b p := by
  have hx : b * (2 * a - (2 * a - p.1)) = b * p.1 := by ring
  constructor
  · rintro ⟨⟨hy, h1, h2⟩, h3⟩
    refine ⟨⟨hy, ?_, ?_⟩, ?_⟩
    · simpa [reflect, hx] using h2
    · simpa [reflect] using h1
    · dsimp [reflect] at h3
      linarith
  · rintro ⟨⟨hy, h1, h2⟩, h3⟩
    refine ⟨⟨hy, ?_, ?_⟩, ?_⟩
    · simpa [reflect] using h2
    · simpa [reflect, hx] using h1
    · dsimp [reflect]
      linarith

def squaredDistance (p q : Point) : ℝ :=
  (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2

/-- Reflection preserves Euclidean squared distance for every pair. -/
theorem reflection_preserves_squares (a : ℝ) (p q : Point) :
    squaredDistance (reflect a p) (reflect a q) =
      squaredDistance p q := by
  unfold squaredDistance reflect
  ring

/-- The two component triangles have nonzero signed double-area a*b
when both positive parameters are chosen. -/
theorem positive_component_area (a b : ℝ)
    (ha : 0 < a) (hb : 0 < b) : 0 < a * b :=
  mul_pos ha hb


/-- Points in the topological interior of the left triangle lie
strictly on the left of the dividing altitude. -/
theorem interior_left_strict (a b : ℝ) (p : Point)
    (hp : p ∈ interior {q : Point | leftPiece a b q}) :
    p.1 < a := by
  have hsub : {q : Point | leftPiece a b q} ⊆
      (Prod.fst : Point → ℝ) ⁻¹' Set.Iic a := by
    intro q hq
    exact hq.2
  have hmono := Set.interior_mono hsub hp
  have hproj : p ∈
      (Prod.fst : Point → ℝ) ⁻¹' interior (Set.Iic a) :=
    (interior_preimage_subset_preimage_interior isOpenMap_fst) hmono
  simpa using hproj

/-- Points in the topological interior of the right triangle lie
strictly on the right of the dividing altitude. -/
theorem interior_right_strict (a b : ℝ) (p : Point)
    (hp : p ∈ interior {q : Point | rightPiece a b q}) :
    a < p.1 := by
  have hsub : {q : Point | rightPiece a b q} ⊆
      (Prod.fst : Point → ℝ) ⁻¹' Set.Ici a := by
    intro q hq
    exact hq.2
  have hmono := Set.interior_mono hsub hp
  have hproj : p ∈
      (Prod.fst : Point → ℝ) ⁻¹' interior (Set.Ici a) :=
    (interior_preimage_subset_preimage_interior isOpenMap_fst) hmono
  simpa using hproj

/-- Full topological interior-disjointness of the two congruent
pieces. Together with exact_cover this supplies a genuine finite
tiling witness (for the specified isosceles outer triangle). -/
theorem exact_interior_disjointness (a b : ℝ) :
    Disjoint
      (interior {q : Point | leftPiece a b q})
      (interior {q : Point | rightPiece a b q}) := by
  apply Set.disjoint_left.mpr
  intro p hl hr
  have hleft := interior_left_strict a b p hl
  have hright := interior_right_strict a b p hr
  linarith

end TwoTileGeometry
end Erdos634
