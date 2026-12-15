import EP634.Reduced
import EP634.WeightOps

/-!
# Dimension-independent coefficient bound for the stationary system

The sum of the weights of all first derivatives counts each input
monomial at most its total degree times. This controls the sum of the
squared displacements in the energy coordinate of the graph.
-/
namespace EP634.Box
open MvPolynomial EP634.Exec EP634.Opt

variable {ι : Type}

private theorem lift_weight (p : MvPolynomial ι ℤ) : weight (liftX p) ≤ weight p := by
  unfold liftX
  conv_lhs => rw [p.as_sum, map_sum]
  apply (weight_sum _ _).trans
  unfold weight
  apply Finset.sum_le_sum
  intro d _
  rw [bind₁_monomial]
  apply (weight_mul _ _).trans
  rw [weight_C]
  apply le_trans (Nat.mul_le_mul_left _ (weight_prod _ _))
  apply le_trans (Nat.mul_le_mul_left _ (Finset.prod_le_prod' (fun i _ => weight_pow _ _)))
  simp only [weight_X,one_pow,Finset.prod_const_one,mul_one,le_refl]

private theorem mono_weight (d : ι →₀ ℕ) (a : ℤ) : weight (monomial d a) = a.natAbs := by
  classical
  by_cases h : a = 0
  · simp [weight,h]
  · simp [weight,support_monomial,h]

variable [Fintype ι]

theorem gradient_weight (p : MvPolynomial ι ℤ) :
    ∑ i, weight (pderiv i p) ≤ p.totalDegree * weight p := by
  calc
    _ ≤ ∑ i, ∑ d ∈ p.support, (p.coeff d).natAbs * d i := by
      apply Finset.sum_le_sum
      intro i _
      conv_lhs => rw [p.as_sum,map_sum]
      apply (weight_sum _ _).trans
      simp only [pderiv_monomial,mono_weight,Int.natAbs_mul,Int.natAbs_natCast,le_refl]
    _ ≤ _ := by
      rw [Finset.sum_comm,Nat.mul_comm,weight,Finset.sum_mul]
      refine Finset.sum_le_sum fun d hd => ?_
      rw [← Finset.mul_sum]
      have h := le_totalDegree hd
      rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at h
      exact Nat.mul_le_mul_left _ h

private theorem square_sum_weight (f : ι → ℕ) : ∑ i, (f i)^2 ≤ (∑ i, f i)^2 := by
  rw [sq,Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [sq]
  exact Nat.mul_le_mul_left _ (Finset.single_le_sum (f := f)
    (fun _ _ => Nat.zero_le _) (Finset.mem_univ i))

omit [Fintype ι] in
private theorem displacement_weight (p : MvPolynomial ι ℤ) (i : ι) :
    weight (X none * liftX (pderiv i p)) ≤ weight (pderiv i p) := by
  apply (weight_mul _ _).trans
  rw [weight_X,one_mul]
  exact lift_weight _

theorem system_weight [DecidableEq ι] (q : MvPolynomial ι ℤ) :
    maxWeight (system q) ≤ 2 + 2 * (weight q)^2 + (2 * q.totalDegree * (weight q)^2)^2 := by
  have hg : ∑ i, weight (pderiv i (q^2)) ≤ 2 * q.totalDegree * (weight q)^2 :=
    (gradient_weight _).trans (Nat.mul_le_mul (totalDegree_pow _ _) (weight_pow _ _))
  have hss : ∑ i, weight (pderiv i (q^2))^2 ≤ (2 * q.totalDegree * (weight q)^2)^2 :=
    (square_sum_weight _).trans (Nat.pow_le_pow_left hg _)
  rw [system,graphE_eq,powE_eq,maxWeight]
  apply le_trans (b := 1 + (1 + 2 * (weight q)^2 + (2 * q.totalDegree * (weight q)^2)^2))
  · apply Nat.add_le_add_left
    apply Finset.sup_le
    rintro (_ | (_ | i)) _
    · rw [graph]
      apply (weight_add _ _).trans
      apply Nat.add_le_add
      · apply (weight_mul _ _).trans
        rw [weight_X,one_mul]
        apply (weight_mul _ _).trans
        rw [weight_C]
        exact (Nat.mul_le_mul_left 2 ((lift_weight _).trans
          (weight_pow q _))).trans (Nat.le_add_left _ _)
      · apply (weight_sum _ _).trans
        refine le_trans (Finset.sum_le_sum fun i _ => ?_) hss
        rw [centre,sub_add_cancel_left]
        exact (weight_pow _ _).trans (Nat.pow_le_pow_left (by
          rw [weight_neg]
          exact displacement_weight _ _) _)
    · rw [graph,weight_X]
      omega
    · rw [graph,centre]
      apply (weight_add _ _).trans
      rw [weight_X]
      have hi : weight (pderiv i (q^2))^2 ≤ (2 * q.totalDegree * (weight q)^2)^2 :=
        (Finset.single_le_sum (f := fun j => weight (pderiv j (q^2))^2)
          (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)).trans hss
      have hle := (displacement_weight (q^2) i).trans ((Nat.le_self_pow (by decide : 2 ≠ 0)
        (weight (pderiv i (q^2)))).trans hi)
      omega
  · omega

end EP634.Box
