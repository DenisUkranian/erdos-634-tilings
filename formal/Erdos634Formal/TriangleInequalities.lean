import Mathlib

/-!
# Erdős 634, Criterion §2.1: eliminating triangle inequalities

The manuscript replaces positive side lengths satisfying the strict
triangle inequalities by three positive parameters
`a = y₂ + y₃`, `b = y₁ + y₃`, `c = y₁ + y₂`.

We prove this equivalence over the reals and the associated exact
linear transformation. No assumption about existence of a dissection
enters these proofs.
-/

namespace Erdos634
namespace TriangleInequalities

/-- Positive real side lengths of a nondegenerate triangle. -/
def StrictTriangle (a b c : ℝ) : Prop :=
  0 < a ∧ 0 < b ∧ 0 < c ∧ a < b + c ∧ b < a + c ∧ c < a + b

/-- The exact change of variables in Criterion §2.1. -/
theorem strictTriangle_iff_positive_gaps (a b c : ℝ) :
    StrictTriangle a b c ↔
      ∃ y₁ y₂ y₃ : ℝ,
        0 < y₁ ∧ 0 < y₂ ∧ 0 < y₃ ∧
        a = y₂ + y₃ ∧ b = y₁ + y₃ ∧ c = y₁ + y₂ := by
  constructor
  · intro h
    rcases h with ⟨ha, hb, hc, hab, hac, hbc⟩
    refine ⟨(b + c - a) / 2, (a + c - b) / 2,
      (a + b - c) / 2, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨y₁, y₂, y₃, h₁, h₂, h₃, ha, hb, hc⟩
    dsimp [StrictTriangle]
    constructor
    · rw [ha]; linarith
    constructor
    · rw [hb]; linarith
    constructor
    · rw [hc]; linarith
    constructor
    · rw [ha, hb, hc]; linarith
    constructor
    · rw [ha, hb, hc]; linarith
    · rw [ha, hb, hc]; linarith

/-- Side equations become linear equations in the positive gap variables.
The transformation is valid for arbitrary real coefficients, hence in
particular for the rational rows in the manuscript. -/
theorem side_row_equation
    (u₁ u₂ u₃ y₁ y₂ y₃ : ℝ) :
    u₁ * (y₂ + y₃) + u₂ * (y₁ + y₃) + u₃ * (y₁ + y₂) =
      (u₂ + u₃) * y₁ + (u₁ + u₃) * y₂ + (u₁ + u₂) * y₃ := by
  ring

/-- If two sets of sides have identical gap parameters, they are equal. -/
theorem positive_gap_parameters_unique
    (a b c y₁ y₂ y₃ : ℝ)
    (h₁ : a = y₂ + y₃) (h₂ : b = y₁ + y₃) (h₃ : c = y₁ + y₂) :
    y₁ = (b + c - a) / 2 ∧
    y₂ = (a + c - b) / 2 ∧
    y₃ = (a + b - c) / 2 := by
  constructor
  · rw [h₁, h₂, h₃]; ring
  constructor
  · rw [h₁, h₂, h₃]; ring
  · rw [h₁, h₂, h₃]; ring

end TriangleInequalities
end Erdos634
