import Mathlib

/-!
# Erdős 634: arithmetic consequences of the beta height obstruction

The geometric theorem stated in
`research/2026-12-13/beta2/HEIGHT_BOUND.md` says that a beta tiling
with parameters `0 < e < f` at scale `m ≥ 2` necessarily satisfies
`m * (f^2 - e^2) ≥ f^2`.

This file formalizes *only the arithmetic consequences* of that bound.
It does not assume or prove the existence or nonexistence of geometric
tilings, nor the completeness of the thirteen tile families. In
particular, no theorem below is a Lean formalization of the full
Erdős 634 classification.
-/

namespace Erdos634
namespace Beta

/-- The numerical height inequality, separated from the unformalized
geometric implication from an actual tiling. -/
def HeightNecessary (e f m : ℤ) : Prop :=
  f ^ 2 ≤ m * (f ^ 2 - e ^ 2)

/-- Exact reformulation of the height condition with no subtraction
inside the square. -/
theorem height_iff_scaled (e f m : ℤ) :
    HeightNecessary e f m ↔ m * e ^ 2 ≤ (m - 1) * f ^ 2 := by
  unfold HeightNecessary
  constructor <;> intro h <;> nlinarith

/-- Positive e rules out the height inequality at scale one. -/
theorem no_scale_one (e f : ℤ) (he : 0 < e) :
    ¬ HeightNecessary e f 1 := by
  intro h
  have he_sq : 0 < e * e := mul_pos he he
  unfold HeightNecessary at h
  nlinarith only [h, he_sq]

/-- The scale-two height inequality forces 2e² ≤ f². -/
theorem scale_two_square_bound (e f : ℤ)
    (h : HeightNecessary e f 2) :
    2 * e ^ 2 ≤ f ^ 2 := by
  unfold HeightNecessary at h
  nlinarith only [h]

/-- Increasing the scale preserves the necessary numerical bound
provided 0 ≤ e < f. This is not an existence theorem for tilings. -/
theorem height_monotone (e f m n : ℤ)
    (he : 0 ≤ e) (hef : e < f) (hmn : m ≤ n)
    (h : HeightNecessary e f m) :
    HeightNecessary e f n := by
  have hgap : 0 < f - e := by omega
  have hsum : 0 < f + e := by omega
  have hprod : 0 < (f - e) * (f + e) := mul_pos hgap hsum
  have hdiff : 0 ≤ f ^ 2 - e ^ 2 := by
    nlinarith only [hprod]
  have hmul :
      m * (f ^ 2 - e ^ 2) ≤ n * (f ^ 2 - e ^ 2) :=
    mul_le_mul_of_nonneg_right hmn hdiff
  unfold HeightNecessary at *
  linarith only [h, hmul]

/-- A uniform necessary lower bound on scale in terms of the gap f-e:
the height inequality implies f < 2m(f-e). -/
theorem gap_scale_bound (e f m : ℤ)
    (he : 0 < e) (hef : e < f)
    (h : HeightNecessary e f m) :
    f < 2 * m * (f - e) := by
  by_contra hn
  have hle : 2 * m * (f - e) ≤ f := le_of_not_gt hn
  have hfpos : 0 < f := lt_trans he hef
  have hsum : 0 ≤ f + e := by omega
  have hmul :
      (2 * m * (f - e)) * (f + e) ≤ f * (f + e) :=
    mul_le_mul_of_nonneg_right hle hsum
  have hgap : 0 < f - e := by omega
  have hstrict : f * (f + e) < 2 * f ^ 2 := by
    nlinarith only [mul_pos hfpos hgap]
  unfold HeightNecessary at h
  nlinarith only [h, hmul, hstrict]

/-- For consecutive parameters e=f-1, an admissible height inequality
requires the strict bound f < 2m, for every positive integral scale. -/
theorem consecutive_scale_bound (f m : ℤ)
    (hf : 0 < f) (hm : 0 < m)
    (h : HeightNecessary (f - 1) f m) :
    f < 2 * m := by
  by_contra hn
  have hgap : 0 ≤ f - 2 * m := by omega
  have hprod : 0 ≤ f * (f - 2 * m) :=
    mul_nonneg (le_of_lt hf) hgap
  unfold HeightNecessary at h
  nlinarith only [h, hprod, hm]

/-- In particular, no consecutive beta parameter f ≥ 4 passes the
height test at scale two. -/
theorem consecutive_scale_two_excluded (f : ℤ) (hf : 4 ≤ f) :
    ¬ HeightNecessary (f - 1) f 2 := by
  intro h
  have hsmall : f < 4 :=
    consecutive_scale_bound f 2 (by omega) (by norm_num) h
  omega

/-- Nominal number of beta tiles in the usual isosceles target.
No geometric existence is asserted by this definition. -/
def NominalCount (e f m : ℤ) : ℤ :=
  m ^ 2 * (3 * f ^ 2 - e ^ 2)

/-- Each nominal beta count is divisible by its squared scale. -/
theorem scale_square_dvd_count (e f m : ℤ) :
    m ^ 2 ∣ NominalCount e f m := by
  exact ⟨3 * f ^ 2 - e ^ 2, rfl⟩

/-- Subdividing a nominal count by a factor k changes the count by k².
The corresponding geometric construction is not asserted here. -/
theorem count_scale_identity (e f m k : ℤ) :
    NominalCount e f (k * m) = k ^ 2 * NominalCount e f m := by
  unfold NominalCount
  ring

/-- Exact elementary counting identity for the upward/downward
triangular cells in a square-grid subdivision. This is a count
identity only; the geometric covering is not proved in this file. -/
theorem two_triangle_grid_counts (n : ℤ) :
    n * (n + 1) + n * (n - 1) = 2 * n ^ 2 := by
  ring

end Beta
end Erdos634
