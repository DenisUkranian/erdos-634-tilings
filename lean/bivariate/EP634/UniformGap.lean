import EP634.Gap

namespace EP634.Opt

theorem uniform_gap {P : Polynomial (Polynomial ℤ)} {w H : ℕ}
    (hd : P.natDegree ≤ w) (he : ∀ i, (P.coeff i).natDegree ≤ w)
    (hc : ∀ i j, ((P.coeff i).coeff j).natAbs ≤ H) (R : ℕ) :
    gapB P ≤ 2 + w * H ∧
    1 + ∑ i ∈ Finset.range P.natDegree, gapWeight (P.coeff i) R ≤
      1 + w * ((w+1) * H * (R+1)^w) := by
  constructor
  · unfold gapB
    rw [← Polynomial.coeff_natDegree]
    apply Nat.add_le_add_left
    refine le_trans (Finset.sum_le_sum fun j _ => hc _ j) ?_
    simp only [Finset.sum_const,Finset.card_range,smul_eq_mul]
    exact Nat.mul_le_mul_right H (he _)
  · apply Nat.add_le_add_left
    have hrow (i : ℕ) : gapWeight (P.coeff i) R ≤ (w+1) * H * (R+1)^w := by
      unfold gapWeight
      have h (j : ℕ) (hj : j ∈ Finset.range ((P.coeff i).natDegree + 1)) :
          ((P.coeff i).coeff j).natAbs * R^j ≤ H * (R+1)^w := by
        apply Nat.mul_le_mul (hc i j)
        exact le_trans (Nat.pow_le_pow_left (Nat.le_succ R) j)
          (Nat.pow_le_pow_right (by omega) ((Nat.le_of_lt_succ (Finset.mem_range.mp hj)).trans (he _)))
      refine le_trans (Finset.sum_le_sum h) ?_
      simp only [Finset.sum_const,Finset.card_range,smul_eq_mul,mul_assoc]
      exact Nat.mul_le_mul_right _ (Nat.succ_le_succ (he _))
    refine le_trans (Finset.sum_le_sum fun i _ => hrow i) ?_
    simp only [Finset.sum_const,Finset.card_range,smul_eq_mul]
    exact Nat.mul_le_mul_right _ hd

end EP634.Opt
