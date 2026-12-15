import EP634.Height

/-! Arithmetic rules for the coefficient 1-norm. -/
namespace EP634.Box
open MvPolynomial

variable {ι : Type}

theorem weight_add (p q : MvPolynomial ι ℤ) :
    weight (p + q) ≤ weight p + weight q := by
  simpa [Fin.sum_univ_two] using weight_sum Finset.univ (![p,q] : Fin 2 → MvPolynomial ι ℤ)

theorem weight_neg (p : MvPolynomial ι ℤ) : weight (-p) = weight p := by
  simp only [weight, support_neg, coeff_neg, Int.natAbs_neg]

theorem weight_sub (p q : MvPolynomial ι ℤ) :
    weight (p - q) ≤ weight p + weight q := by
  simpa only [weight_neg, sub_eq_add_neg] using weight_add p (-q)

theorem weight_X (i : ι) : weight (X i : MvPolynomial ι ℤ) = 1 := by
  simp [weight, support_X, coeff_X]

theorem weight_zero : weight (0 : MvPolynomial ι ℤ) = 0 := by
  simp [weight]

theorem weight_one : weight (1 : MvPolynomial ι ℤ) = 1 := by
  classical
  rw [one_def]
  unfold weight
  rw [support_monomial]
  simp

theorem weight_C (a : ℤ) : weight (C a : MvPolynomial ι ℤ) = a.natAbs := by
  classical
  by_cases h : a = 0
  · simp [weight_zero,h]
  · change weight (monomial 0 a : MvPolynomial ι ℤ) = _
    unfold weight
    rw [support_monomial]
    simp only [if_neg h, Finset.sum_singleton, coeff_monomial, if_true]

theorem weight_natCast (n : ℕ) : weight (n : MvPolynomial ι ℤ) = n := by
  simpa only [map_natCast, Int.natAbs_natCast] using weight_C (ι := ι) (n : ℤ)

end EP634.Box
