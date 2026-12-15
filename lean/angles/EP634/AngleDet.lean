import Mathlib.Tactic

/-!
# Two linear relations among the angles of a triangle

A nonzero integer cross product gives positive integer angle numerators.
The denominator is bounded by the product of the coordinate ranges of
the two rows. This follows by centering the second row and computing the
total variation of the three entries in the first.
-/

namespace EP634.AngleDet

def cross (p q : Fin 3 → ℤ) : Fin 3 → ℤ :=
  ![p 1*q 2 - p 2*q 1, p 2*q 0 - p 0*q 2, p 0*q 1 - p 1*q 0]

def denominator (p q : Fin 3 → ℤ) : ℕ := (∑ i, cross p q i).natAbs

variable {p q : Fin 3 → ℤ} {x : Fin 3 → ℝ}

theorem dependent (hp : p ≠ 0) (h : cross p q = 0) :
    ∃ r : ℝ, ∀ i, (q i : ℝ) = r * p i := by
  obtain ⟨j,hj⟩ := Function.ne_iff.mp hp
  have hc : ∀ i k, q i * p k = q k * p i := by
    have h0 : p 1*q 2 - p 2*q 1 = 0 := congrFun h 0
    have h1 : p 2*q 0 - p 0*q 2 = 0 := congrFun h 1
    have h2 : p 0*q 1 - p 1*q 0 = 0 := congrFun h 2
    intro i k
    fin_cases i <;> fin_cases k <;> dsimp <;> linarith
  have hz : (p j : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hj
  refine ⟨q j / (p j : ℝ),fun i => ?_⟩
  rw [div_mul_eq_mul_div,eq_div_iff hz]
  exact_mod_cast hc i j

theorem cramer (hs : x 0 + x 1 + x 2 = Real.pi)
    (hp : ∑ i, (p i : ℝ) * x i = 0) (hq : ∑ i, (q i : ℝ) * x i = 0) :
    ∀ i, x i * ((∑ j, cross p q j : ℤ) : ℝ) = (cross p q i : ℝ) * Real.pi := by
  rw [Fin.sum_univ_three] at hp hq
  intro i
  rw [← hs,Fin.sum_univ_three]
  fin_cases i <;> simp [cross]
  · linear_combination ((q 1 : ℝ) - q 2)*hp + ((p 2 : ℝ) - p 1)*hq
  · linear_combination ((q 2 : ℝ) - q 0)*hp + ((p 0 : ℝ) - p 2)*hq
  · linear_combination ((q 0 : ℝ) - q 1)*hp + ((p 1 : ℝ) - p 0)*hq

theorem independent (hx : ∀ i, 0 < x i) (hs : x 0 + x 1 + x 2 = Real.pi)
    (hp : ∑ i, (p i : ℝ) * x i = 0) (hq : ∑ i, (q i : ℝ) * x i = 0)
    (h : cross p q ≠ 0) :
    0 < denominator p q ∧ ∃ z : Fin 3 → ℕ, (∀ i, 0 < z i) ∧
      ∑ i, z i = denominator p q ∧
      ∀ i, x i * (denominator p q : ℝ) = (z i : ℝ) * Real.pi := by
  have hc := cramer hs hp hq
  have hd : 0 < denominator p q := by
    apply Int.natAbs_pos.mpr
    intro hz
    apply h
    funext i
    have hm := hc i
    rw [hz, Int.cast_zero, mul_zero] at hm
    exact Int.cast_eq_zero.mp ((mul_eq_zero.mp hm.symm).resolve_right Real.pi_ne_zero)
  let z : Fin 3 → ℕ := fun i => (cross p q i).natAbs
  have he (i) : x i * (denominator p q : ℝ) = (z i : ℝ) * Real.pi := by
    have ht := congrArg (fun y : ℝ => |y|) (hc i)
    dsimp only at ht
    rw [abs_mul,abs_mul,abs_of_pos (hx i),abs_of_pos Real.pi_pos] at ht
    simpa only [denominator,z,Int.cast_natAbs,Int.cast_abs] using ht
  refine ⟨hd,z,?_,?_,he⟩
  · intro i
    have ht : 0 < (z i : ℝ) * Real.pi := by
      rw [← he]
      exact mul_pos (hx _) (by exact_mod_cast hd)
    exact_mod_cast (mul_pos_iff_of_pos_right Real.pi_pos).mp ht
  · apply Nat.cast_injective (R:=ℝ)
    apply mul_right_cancel₀ Real.pi_ne_zero
    rw [Fin.sum_univ_three,Nat.cast_add,Nat.cast_add,add_mul,add_mul,
      ← he,← he,← he,← add_mul,← add_mul,hs,mul_comm]

private theorem variation {l u : ℤ} (hp : ∀ i, l ≤ p i ∧ p i ≤ u) :
    |p 2-p 1| + |p 0-p 2| + |p 1-p 0| ≤ 2*(u-l) := by
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  simp only [abs_eq_max_neg]
  omega

theorem denominator_rect {l u a b : ℤ} (hp : ∀ i, l ≤ p i ∧ p i ≤ u)
    (hq : ∀ i, a ≤ q i ∧ q i ≤ b) :
    denominator p q ≤ ((u-l)*(b-a)).natAbs := by
  have hn : 0 ≤ b-a := sub_nonneg.mpr ((hq 0).1.trans (hq 0).2)
  have hm : 0 ≤ u-l := sub_nonneg.mpr ((hp 0).1.trans (hp 0).2)
  have bound (r : ℤ) (i : Fin 3) : |r * (2*q i - (a+b))| ≤ |r| *(b-a) := by
    rw [abs_mul]
    have h := hq i
    exact mul_le_mul_of_nonneg_left (abs_le.mpr (by omega)) (abs_nonneg r)
  have he : 2 * (∑ i, cross p q i) =
      (p 2-p 1)*(2*q 0-(a+b)) + (p 0-p 2)*(2*q 1-(a+b)) + (p 1-p 0)*(2*q 2-(a+b)) := by
    simp [Fin.sum_univ_three,cross]
    ring
  have hb : |2 * (∑ i, cross p q i)| ≤ 2 * ((u-l)*(b-a)) := by
    rw [he]
    refine (abs_add_le _ _).trans ?_
    refine (add_le_add ((abs_add_le _ _).trans (add_le_add (bound _ 0) (bound _ 1)))
      (bound _ 2)).trans ?_
    rw [← add_mul,← add_mul,← mul_assoc]
    exact mul_le_mul_of_nonneg_right (variation hp) hn
  rw [abs_mul,abs_of_pos (by decide : (0:ℤ)<2)] at hb
  apply (Int.ofNat_le).mp
  rw [denominator,Int.natCast_natAbs,Int.natCast_natAbs,abs_of_nonneg (mul_nonneg hm hn)]
  exact le_of_mul_le_mul_left hb (by decide : (0:ℤ)<2)

theorem denominator_le (hp : ∀ i, -2 ≤ p i ∧ p i ≤ 3)
    (hq : ∀ i, -2 ≤ q i ∧ q i ≤ 22) :
    denominator p q ≤ 120 := denominator_rect hp hq

theorem bounded (hx : ∀ i, 0 < x i) (hs : x 0 + x 1 + x 2 = Real.pi)
    (hp : ∑ i, (p i : ℝ) * x i = 0) (hq : ∑ i, (q i : ℝ) * x i = 0)
    (h : cross p q ≠ 0)
    (bp : ∀ i, -2 ≤ p i ∧ p i ≤ 3) (bq : ∀ i, -2 ≤ q i ∧ q i ≤ 22) :
    ∃ d : ℕ, 0 < d ∧ d ≤ 120 ∧ ∃ z : Fin 3 → ℕ, (∀ i, 0 < z i) ∧
      ∑ i, z i = d ∧ ∀ i, x i * (d : ℝ) = (z i : ℝ) * Real.pi := by
  obtain ⟨hd,hz⟩ := independent hx hs hp hq h
  exact ⟨_,hd,denominator_le bp bq,hz⟩

def diff (p : Fin 3 → ℤ) : Fin 3 → ℤ :=
  ![p 2 - p 1, p 0 - p 2, p 1 - p 0]

theorem diff_dot (p q : Fin 3 → ℤ) (s : ℤ) :
    ∑ i, cross p q i = ∑ i, diff p i * (q i + s) := by
  simp [Fin.sum_univ_three,cross,diff]
  ring

/-- Bound the determinant by the weight of a nonnegative translate of the second row. -/
theorem denominator_weight {w : Fin 3 → ℤ} {s k : ℤ} {D : ℕ}
    (hk : 0 < k) (hq : ∀ i, 0 ≤ q i + s)
    (hs : ∑ i, w i * (q i + s) ≤ k)
    (hc : ∀ i, k * |diff p i| ≤ D * w i) :
    denominator p q ≤ D := by
  apply Int.ofNat_le.mp
  rw [denominator,Int.natCast_natAbs,diff_dot p q s]
  apply le_of_mul_le_mul_left _ hk
  calc
    _ ≤ k * ∑ i, |diff p i * (q i + s)| :=
      mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) hk.le
    _ ≤ (D : ℤ) * ∑ i, w i * (q i + s) := by
      rw [Finset.mul_sum,Finset.mul_sum]
      apply Finset.sum_le_sum
      intro i _
      rw [abs_mul, abs_of_nonneg (hq i), ← mul_assoc, ← mul_assoc]
      exact mul_le_mul_of_nonneg_right (hc i) (hq i)
    _ ≤ D * k := mul_le_mul_of_nonneg_left hs (Int.natCast_nonneg _)
    _ = k * D := mul_comm _ _

theorem denominator_small {w : Fin 3 → ℤ} (hw : ∀ i, 0 < w i)
    (hq : ∀ i, -2 ≤ q i)
    (hsum : (∑ i, w i * q i) < 0 ∨ ((∀ i, -1 ≤ q i) ∧ (∑ i, w i * q i) ≤ 0))
    (hcoeff : ∀ i, (2 * (∑ j, w j) - 1) * |diff p i| ≤ 33 * w i) :
    denominator p q ≤ 33 := by
  have hw' : 0 < ∑ j, w j := Finset.sum_pos (fun i _ => hw i) Finset.univ_nonempty
  have hk : 0 < 2 * (∑ j, w j) - 1 := by omega
  rcases hsum with h|⟨hq',h⟩
  · apply denominator_weight (w:=w) (s:=2) hk (fun i => by have := hq i; omega)
    · simp only [mul_add,Finset.sum_add_distrib,← Finset.sum_mul]
      omega
    · simpa using hcoeff
  · apply denominator_weight (w:=w) (s:=1) hk (fun i => by have := hq' i; omega)
    · simp only [mul_add,mul_one,Finset.sum_add_distrib]
      omega
    · simpa using hcoeff

end EP634.AngleDet
