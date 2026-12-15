import EP634.SquarePermute
import Mathlib.Order.Interval.Set.Infinite

/-! The entire set of base-to-leg ratios of admissible isosceles tiles.
The value 1, corresponding to the equilateral case, is allowed. -/
noncomputable section
open scoped Classical
namespace EP634.Structure
open Code Heron

def isoRatios (n : ℕ) : Set ℝ :=
  {t | ∃ x b, ValidShape n x b ∧ x 0 = x 1 ∧ x 2 / x 0 = t}

def isoFinite (n : ℕ) : Finset ℝ :=
  (isoList n).image fun z => z.1 2 / z.1 0

theorem isoFinite_bound (n : ℕ) : (isoFinite n).card ≤ 4*(n+8).choose 6 :=
  Finset.card_image_le.trans ((Finset.card_filter_le _ _).trans (isoCandidates_bound n))

theorem isoRatios_other {n : ℕ} (hn : ¬(0 < n ∧ ∃ k : ℕ, n = k^2)) :
    isoRatios n = ↑(isoFinite n) := by
  ext t
  constructor
  · rintro ⟨x,b,h,hx,rfl⟩
    apply Finset.mem_image.mpr
    refine ⟨(x,b),(isoList_iff n x b).mpr ⟨h,hx,?_⟩,rfl⟩
    rintro ⟨k,_,hk,_⟩
    exact hn ⟨h.1,k,hk⟩
  · intro h
    obtain ⟨⟨x,b⟩,h',rfl⟩ := Finset.mem_image.mp h
    obtain ⟨hv,hx,_⟩ := (isoList_iff n x b).mp h'
    exact ⟨x,b,hv,hx,rfl⟩

theorem isoRatios_square {k : ℕ} (hk : 0 < k) : isoRatios (k^2) = Set.Ioo 0 2 := by
  ext t
  constructor
  · rintro ⟨x,b,h,he,rfl⟩
    have hH := (constraint h).1
    have hp := h.2.1
    refine ⟨div_pos (hp 2) (hp 0), (div_lt_iff₀ (hp 0)).mpr ?_⟩
    have hfact : H x = (x 0 + x 0 + x 2)*(x 2)^2*(2*x 0 - x 2) := by
      unfold H
      rw [← he]
      ring
    have hpos : 0 < (x 0 + x 0 + x 2)*(x 2)^2 :=
      mul_pos (add_pos (add_pos (hp 0) (hp 0)) (hp 2)) (pow_pos (hp 2) _)
    exact sub_pos.mp (pos_of_mul_pos_right (show 0 < _ from by rw [← hfact,hH]; norm_num) hpos.le)
  · rintro ⟨ht,ht'⟩
    let d : ℝ := t^2*(4-t^2)
    have hd : 0 < d := mul_pos (by positivity) (by nlinarith)
    let a := Real.sqrt (Real.sqrt (16/d))
    have ha : 0 < a := by unfold a; positivity
    have ha4 : a^4 = 16/d := by
      rw [show a^4 = (a^2)^2 by ring]
      unfold a
      rw [Real.sq_sqrt (by positivity),Real.sq_sqrt (by positivity)]
    let x : Shape := ![a,a,a*t]
    have hx (i : Fin 3) : 0 < x i := by
      fin_cases i
      · exact ha
      · exact ha
      · exact mul_pos ha ht
    have hH : H x = 16 := by
      calc
        _ = a^4*d := by simp [x,H,d]; ring
        _ = 16 := by rw [ha4,div_mul_cancel₀ _ hd.ne']
    exact ⟨x,_,square_shapes hk hx hH,rfl,mul_div_cancel_left₀ t ha.ne'⟩

theorem isosceles_infinite_iff (n : ℕ) :
    (isoRatios n).Infinite ↔ 0 < n ∧ ∃ k : ℕ, n = k^2 := by
  constructor
  · intro hi
    by_contra hn
    rw [isoRatios_other hn] at hi
    exact hi (isoFinite n).finite_toSet
  · rintro ⟨hn,k,rfl⟩
    have hk : 0 < k := Nat.pos_of_ne_zero (fun he => by simp [he] at hn)
    rw [isoRatios_square hk]
    exact Set.Ioo_infinite (by norm_num)

end EP634.Structure
end
