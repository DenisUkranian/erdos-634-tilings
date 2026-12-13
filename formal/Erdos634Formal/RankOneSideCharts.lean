import Erdos634Formal.TriangleInequalities

/-!
# Erdős 634 Criterion, section 2.2: the seven rank-one side charts

We verify that each listed rational-polynomial chart produces STRICTLY
NONDEGENERATE triangle side lengths throughout its claimed open range.
The final three propositions also verify the exact Pythagorean and
60/120-degree cosine-law polynomial equations.

These are implications about REAL side lengths; the additional passage
from each angular equation to each parametrization, and the converse
classification of all angular relations, still require formalization.
-/

namespace Erdos634
namespace RankOneSideCharts

open TriangleInequalities

/-- Table row (-2,-2,1), 120-degree target angle, 1/2 < t < 1. -/
theorem row_120_is_triangle (t : ℝ) (hl : (1/2 : ℝ) < t) (hu : t < 1) :
    StrictTriangle (1-t^2) (2*t-1) (1+t^2-t) := by
  have hlt : 0 < 1-t := by linarith
  have hgt : 0 < 2*t-1 := by linarith
  have hplus : 0 < 1+t := by linarith
  have ha : 0 < (1-t)*(1+t) := mul_pos hlt hplus
  have hsum : 0 < (2*t-1)*(1-t) := mul_pos hgt hlt
  have hlast : 0 < (2*t-1)*(t+1) := mul_pos hgt (by linarith)
  have hc : 0 < 1+t^2-t := by nlinarith [sq_nonneg (t-(1/2:ℝ))]
  unfold StrictTriangle
  constructor
  · nlinarith [ha]
  constructor
  · linarith
  constructor
  · exact hc
  constructor
  · nlinarith [hsum]
  constructor
  · nlinarith
  · nlinarith [hlast]

/-- Table row (-2,-1,1), with 0 < t < 1. -/
theorem row_three_two_is_triangle (t : ℝ) (hl : 0 < t) (hu : t < 1) :
    StrictTriangle t (1-t^2) 1 := by
  have hlt : 0 < 1-t := by linarith
  have hplus : 0 < 1+t := by linarith
  have ha : 0 < (1-t)*(1+t) := mul_pos hlt hplus
  have hab : 0 < t*(1-t) := mul_pos hl hlt
  have hbc : 0 < (1-t)*(t+2) := mul_pos hlt (by linarith)
  unfold StrictTriangle
  constructor
  · exact hl
  constructor
  · nlinarith [ha]
  constructor
  · norm_num
  constructor
  · nlinarith [hab]
  constructor
  · nlinarith
  · nlinarith [hbc]

/-- Table row (-2,-1,2), with 0 < t < 1. -/
theorem row_quarter_is_triangle (t : ℝ) (hl : 0 < t) (hu : t < 1) :
    StrictTriangle (1-t^2) (2*t-t^3) 1 := by
  have hlt : 0 < 1-t := by linarith
  have hplus : 0 < 1+t := by linarith
  have ha : 0 < (1-t)*(1+t) := mul_pos hlt hplus
  have h2 : 0 < 2-t^2 := by nlinarith [ha]
  have hb : 0 < t*(2-t^2) := mul_pos hl h2
  have hab : 0 < (t*(1-t))*(2+t) :=
    mul_pos (mul_pos hl hlt) (by linarith)
  have hac : 0 < (1-t)*(2-t^2) := mul_pos hlt h2
  have hs : 0 < t^2 := sq_pos_of_pos hl
  unfold StrictTriangle
  constructor
  · nlinarith [ha]
  constructor
  · nlinarith [hb]
  constructor
  · norm_num
  constructor
  · nlinarith [hab]
  constructor
  · nlinarith [hac]
  · nlinarith [hb, hs]

/-- Table row (-2,0,1), double-angle, 1 < t < 2. -/
theorem row_double_angle_is_triangle (t : ℝ) (hl : 1 < t) (hu : t < 2) :
    StrictTriangle 1 (t^2-1) t := by
  have h1 : 0 < t-1 := by linarith
  have h2 : 0 < t+1 := by linarith
  have hprod : 0 < (t-1)*(t+1) := mul_pos h1 h2
  have hab : 0 < t*(t-1) := mul_pos (by linarith) h1
  have hac : 0 < (2-t)*(t+1) := mul_pos (by linarith) h2
  have hbc : 0 < (t-1)*(t+2) := mul_pos h1 (by linarith)
  unfold StrictTriangle
  constructor
  · norm_num
  constructor
  · nlinarith [hprod]
  constructor
  · linarith
  constructor
  · nlinarith [hab]
  constructor
  · nlinarith [hac]
  · nlinarith [hbc]

/-- Table row (-1,-1,1), right triangle, 0 < t < 1. -/
theorem row_right_angle_is_triangle (t : ℝ) (hl : 0 < t) (hu : t < 1) :
    StrictTriangle (2*t) (1-t^2) (1+t^2) := by
  have hlt : 0 < 1-t := by linarith
  have hplus : 0 < 1+t := by linarith
  have ha : 0 < (1-t)*(1+t) := mul_pos hlt hplus
  have hab : 0 < t*(1-t) := mul_pos hl hlt
  have hs : 0 ≤ t^2 := sq_nonneg t
  unfold StrictTriangle
  constructor
  · linarith
  constructor
  · nlinarith [ha]
  constructor
  · nlinarith [hs]
  constructor
  · nlinarith [hab]
  constructor
  · nlinarith [hs]
  · linarith

/-- Table row (-1,0,1), isosceles side ratios, 0 < t < 2. -/
theorem row_isosceles_iff_triangle (t : ℝ) :
    StrictTriangle 1 t 1 ↔ 0 < t ∧ t < 2 := by
  unfold StrictTriangle
  constructor
  · rintro ⟨_, ht, _, _, _, hlast⟩
    exact ⟨ht, by linarith⟩
  · rintro ⟨hl, hu⟩
    refine ⟨by norm_num, hl, by norm_num, ?_, ?_, ?_⟩ <;> linarith

/-- Table row (-1,-1,2), 60-degree target angle, -1/2 < t < 1. -/
theorem row_60_is_triangle (t : ℝ) (hl : (-1/2 : ℝ) < t) (hu : t < 1) :
    StrictTriangle (1-t^2) (2*t+1) (1+t^2+t) := by
  have h1 : 0 < 1-t := by linarith
  have h2 : 0 < 1+t := by linarith
  have h3 : 0 < 2*t+1 := by linarith
  have ha : 0 < (1-t)*(1+t) := mul_pos h1 h2
  have hab : 0 < (2*t+1)*(1-t) := mul_pos h3 h1
  have hbc : 0 < (2*t+1)*(t+1) := mul_pos h3 (by linarith)
  have hc : 0 < 1+t^2+t := by nlinarith [sq_nonneg (t+(1/2:ℝ))]
  unfold StrictTriangle
  constructor
  · nlinarith [ha]
  constructor
  · linarith
  constructor
  · exact hc
  constructor
  · nlinarith [hab]
  constructor
  · nlinarith
  · nlinarith [hbc]

/-- 120-degree chart satisfies the exact cosine law for cos= -1/2. -/
theorem row_120_cosine_identity (t : ℝ) :
    (1+t^2-t)^2 =
       (1-t^2)^2 + (2*t-1)^2 + (1-t^2)*(2*t-1) := by
  ring

/-- 60-degree chart satisfies the exact cosine law for cos= 1/2. -/
theorem row_60_cosine_identity (t : ℝ) :
    (1+t^2+t)^2 =
      (1-t^2)^2 + (2*t+1)^2 - (1-t^2)*(2*t+1) := by
  ring

/-- The right-angle chart satisfies Pythagoras identically. -/
theorem row_right_pythagorean_identity (t : ℝ) :
    (2*t)^2 + (1-t^2)^2 = (1+t^2)^2 := by
  ring


/-! ## Converse statements: the seven chart ranges are *exact*. -/

/-- The 120-degree polynomial chart is nondegenerate precisely on
the interval (1/2,1). -/
theorem row_120_iff_triangle (t : ℝ) :
    StrictTriangle (1-t^2) (2*t-1) (1+t^2-t) ↔
      (1/2:ℝ) < t ∧ t < 1 := by
  constructor
  · intro h
    rcases h with ⟨ha, hb, hc, hab, hba, hca⟩
    have hgt : (1/2:ℝ) < t := by linarith
    refine ⟨hgt, ?_⟩
    by_contra hn
    have htle : 1 ≤ t := le_of_not_gt hn
    have hp : 0 ≤ (2*t-1)*(t-1) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith [hp]
  · rintro ⟨hl, hu⟩
    exact row_120_is_triangle t hl hu

/-- The second chart's interval is also necessary. -/
theorem row_three_two_iff_triangle (t : ℝ) :
    StrictTriangle t (1-t^2) 1 ↔ 0 < t ∧ t < 1 := by
  constructor
  · intro h
    rcases h with ⟨ha, hb, hc, hab, hba, hca⟩
    refine ⟨ha, ?_⟩
    by_contra hn
    have hge : 1 ≤ t := le_of_not_gt hn
    have hp : 0 ≤ (t-1)*(t+1) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith [hp]
  · rintro ⟨hl, hu⟩
    exact row_three_two_is_triangle t hl hu

/-- The cubic chart also has exactly the claimed triangle range. -/
theorem row_quarter_iff_triangle (t : ℝ) :
    StrictTriangle (1-t^2) (2*t-t^3) 1 ↔ 0 < t ∧ t < 1 := by
  constructor
  · intro h
    rcases h with ⟨ha, hb, hc, hab, hba, hca⟩
    have h2 : 0 < 2-t^2 := by linarith
    have hpos : 0 < t := by
      by_contra hn
      have hnonpos : t ≤ 0 := le_of_not_gt hn
      have hp : t*(2-t^2) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg hnonpos h2.le
      nlinarith [hp]
    refine ⟨hpos, ?_⟩
    by_contra hn
    have hge : 1 ≤ t := le_of_not_gt hn
    have hp : 0 ≤ (t-1)*(t+1) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith [hp]
  · rintro ⟨hl, hu⟩
    exact row_quarter_is_triangle t hl hu

/-- The double-angle chart's interval is exact. -/
theorem row_double_angle_iff_triangle (t : ℝ) :
    StrictTriangle 1 (t^2-1) t ↔ 1 < t ∧ t < 2 := by
  constructor
  · intro h
    rcases h with ⟨ha, hb, hc, hab, hba, hca⟩
    have h1 : 1 < t := by
      by_contra hn
      have hle : t ≤ 1 := le_of_not_gt hn
      have hp : 0 ≤ (1-t)*(t+1) :=
        mul_nonneg (by linarith) (by linarith)
      nlinarith [hp]
    refine ⟨h1, ?_⟩
    by_contra hn
    have hge : 2 ≤ t := le_of_not_gt hn
    have hp : 0 ≤ (t-2)*(t+1) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith [hp]
  · rintro ⟨hl, hu⟩
    exact row_double_angle_is_triangle t hl hu

/-- Pythagorean chart's interval is exact. -/
theorem row_right_angle_iff_triangle (t : ℝ) :
    StrictTriangle (2*t) (1-t^2) (1+t^2) ↔
      0 < t ∧ t < 1 := by
  constructor
  · intro h
    rcases h with ⟨ha, hb, hc, hab, hba, hca⟩
    have hp0 : 0 < t := by linarith
    refine ⟨hp0, ?_⟩
    by_contra hn
    have hge : 1 ≤ t := le_of_not_gt hn
    have hp : 0 ≤ (t-1)*(t+1) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith [hp]
  · rintro ⟨hl, hu⟩
    exact row_right_angle_is_triangle t hl hu

/-- The 60-degree polynomial chart is nondegenerate precisely on
(-1/2,1). -/
theorem row_60_iff_triangle (t : ℝ) :
    StrictTriangle (1-t^2) (2*t+1) (1+t^2+t) ↔
      (-1/2:ℝ) < t ∧ t < 1 := by
  constructor
  · intro h
    rcases h with ⟨ha, hb, hc, hab, hba, hca⟩
    have hgt : (-1/2:ℝ) < t := by linarith
    refine ⟨hgt, ?_⟩
    by_contra hn
    have hge : 1 ≤ t := le_of_not_gt hn
    have hp : 0 ≤ (2*t+1)*(t-1) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith [hp]
  · rintro ⟨hl, hu⟩
    exact row_60_is_triangle t hl hu

end RankOneSideCharts
end Erdos634
