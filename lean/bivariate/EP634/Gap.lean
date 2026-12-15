import Mathlib.Tactic

/-!
# Leading terms on a rectangular band
-/
namespace EP634.Opt

open Polynomial

def gapWeight (p : Polynomial ℤ) (R : ℕ) : ℕ :=
  ∑ i ∈ Finset.range (p.natDegree + 1), (p.coeff i).natAbs * R^i

def gapB (P : Polynomial (Polynomial ℤ)) : ℕ :=
  2 + ∑ i ∈ Finset.range P.leadingCoeff.natDegree, (P.leadingCoeff.coeff i).natAbs

theorem gapB_ge (P : Polynomial (Polynomial ℤ)) : 2 ≤ gapB P := Nat.le_add_right _ _

private theorem gap_dominance (f : ℕ → ℝ) (n : ℕ) (x : ℝ) (hf : 1 ≤ |f n|)
    (hx : 1 + ∑ i ∈ Finset.range n, |f i| ≤ x) :
    1 ≤ |∑ i ∈ Finset.range (n+1), f i * x^i| := by
  cases n with
  | zero => simpa using hf
  | succ m =>
    have hx1 : 1 ≤ x :=
      le_trans (le_add_of_nonneg_right (Finset.sum_nonneg (fun _ _ => abs_nonneg _))) hx
    have hx0 : 0 ≤ x := by linarith
    have hxm : 1 ≤ x ^ m := one_le_pow₀ hx1
    have hlo : |∑ i ∈ Finset.range (m+1), f i * x^i| ≤
        (∑ i ∈ Finset.range (m+1), |f i|) * x^m := by
      refine le_trans (Finset.abs_sum_le_sum_abs _ _) ?_
      rw [Finset.sum_mul]
      apply Finset.sum_le_sum
      intro i hi
      rw [abs_mul, abs_pow, abs_of_nonneg hx0]
      exact mul_le_mul_of_nonneg_left
        (pow_le_pow_right₀ hx1 (Nat.le_of_lt_succ (Finset.mem_range.mp hi))) (abs_nonneg _)
    have hhi : x^(m+1) ≤ |f (m+1) * x^(m+1)| := by
      rw [abs_mul, abs_pow, abs_of_nonneg hx0]
      exact le_mul_of_one_le_left (pow_nonneg hx0 _) hf
    have hgap : (1 + ∑ i ∈ Finset.range (m+1), |f i|) * x^m ≤ x^(m+1) := by
      rw [pow_succ']
      exact mul_le_mul_of_nonneg_right hx (pow_nonneg hx0 _)
    have aux (a b : ℝ) : |b| ≤ |a+b| + |a| := by
      have h := abs_add_le (a+b) (-a)
      rwa [add_neg_cancel_comm, abs_neg] at h
    rw [Finset.sum_range_succ]
    have hlast := aux (∑ i ∈ Finset.range (m+1), f i * x^i) (f (m+1)*x^(m+1))
    linarith only [hlo,hhi,hgap,hlast,hxm]

theorem gapWeight_bound (p : Polynomial ℤ) (R : ℕ) (z : ℝ) (h0 : 0 ≤ z) (hu : z ≤ R) :
    |Polynomial.eval₂RingHom (Int.castRingHom ℝ) z p| ≤ (gapWeight p R : ℝ) := by
  change |Polynomial.eval₂ (Int.castRingHom ℝ) z p| ≤ _
  rw [Polynomial.eval₂_eq_sum_range, gapWeight, Nat.cast_sum]
  apply le_trans (Finset.abs_sum_le_sum_abs _ _)
  apply Finset.sum_le_sum
  intro i _
  change |(p.coeff i : ℝ) * z^i| ≤ _
  rw [abs_mul, abs_pow, abs_of_nonneg h0, Nat.cast_mul, Nat.cast_pow,
    Int.cast_natAbs, Int.cast_abs]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h0 hu i) (abs_nonneg _)

theorem gap_leading_bound {P : Polynomial (Polynomial ℤ)} (hp : P ≠ 0)
    {z : ℝ} (hz : (gapB P : ℝ) ≤ z) :
    1 ≤ |Polynomial.eval₂RingHom (Int.castRingHom ℝ) z P.leadingCoeff| := by
  change 1 ≤ |Polynomial.eval₂ (Int.castRingHom ℝ) z P.leadingCoeff|
  rw [Polynomial.eval₂_eq_sum_range]
  apply gap_dominance (fun i => (P.leadingCoeff.coeff i : ℝ))
  · rw [Polynomial.coeff_natDegree]
    exact_mod_cast Int.one_le_abs (Polynomial.leadingCoeff_ne_zero.mpr
      (Polynomial.leadingCoeff_ne_zero.mpr hp))
  · apply le_trans _ hz
    rw [gapB, Nat.cast_add, Nat.cast_sum]
    simp only [Int.cast_natAbs, Int.cast_abs, Nat.cast_ofNat]
    linarith

theorem gap_abs_ge_for {P : Polynomial (Polynomial ℤ)} (hp : P ≠ 0)
    {s z : ℝ} {R : ℕ}
    (hs : ((1 + ∑ i ∈ Finset.range P.natDegree, gapWeight (P.coeff i) R : ℕ) : ℝ) ≤ s)
    (hz : (gapB P : ℝ) ≤ z) (hu : z ≤ R) :
    1 ≤ |(P.map (Polynomial.eval₂RingHom (Int.castRingHom ℝ) z)).eval s| := by
  rw [Polynomial.eval_map, Polynomial.eval₂_eq_sum_range]
  apply gap_dominance (fun i => Polynomial.eval₂RingHom (Int.castRingHom ℝ) z (P.coeff i))
  · rw [Polynomial.coeff_natDegree]
    exact gap_leading_bound hp hz
  · apply le_trans _ hs
    rw [Nat.cast_add, Nat.cast_one, Nat.cast_sum]
    apply add_le_add_left
    apply Finset.sum_le_sum
    intro i _
    apply gapWeight_bound
    · exact le_trans (Nat.cast_nonneg _) hz
    · exact hu

end EP634.Opt
