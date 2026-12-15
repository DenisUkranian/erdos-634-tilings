import EP634.Reduced
import EP634.BindDegree
import EP634.WeightOps

/-!
# Degree and mesh bounds for the polynomial optimization problem

The derivative and the injection into the enlarged variable set do not
increase total degree. Bounding each evaluation monomial by its degree
also avoids a product of independent degree bounds over the variables.
-/
namespace EP634.Box
open EP634.Opt EP634.Exec MvPolynomial
variable {ι : Type} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
private theorem deriv_degree (p : MvPolynomial ι ℤ) (i : ι) :
    (pderiv i p).totalDegree ≤ p.totalDegree := by
  conv_lhs => rw [p.as_sum,map_sum]
  refine totalDegree_finsetSum_le fun e he => ?_
  rw [pderiv_monomial]
  apply (totalDegree_monomial_le _ _).trans
  apply le_trans _ (le_totalDegree he)
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl),Finsupp.sum_fintype _ _ (fun _ => rfl)]
  apply Finset.sum_le_sum
  intro j _
  rw [Finsupp.tsub_apply]
  exact Nat.sub_le _ _

omit [Fintype ι] [DecidableEq ι] in
private theorem lift_degree (p : MvPolynomial ι ℤ) :
    (liftX p).totalDegree ≤ p.totalDegree := by
  unfold liftX
  simpa only [one_mul] using EP634.Code.degree_bind
    (f := fun i : ι => X (some i)) (d := 1)
    (fun i => (totalDegree_X _).le) (le_refl p.totalDegree)

omit [DecidableEq ι] in
private theorem centre_degree (p : MvPolynomial ι ℤ) (i : ι) :
    (centre p i).totalDegree ≤ 1 + p.totalDegree := by
  unfold centre
  apply (totalDegree_add _ _).trans
  refine max_le ?_ ((totalDegree_mul _ _).trans ?_)
  · rw [totalDegree_X]
    exact Nat.le_add_right _ _
  · rw [totalDegree_X]
    exact Nat.add_le_add_left ((lift_degree _).trans (deriv_degree p i)) _

omit [DecidableEq ι] in
private theorem graph_degree (p : MvPolynomial ι ℤ) :
    degree (graph p) ≤ 2*(1 + p.totalDegree) := by
  unfold degree
  apply Finset.sup_le
  rintro (_|(_|i)) _
  · rw [graph]
    apply (totalDegree_add _ _).trans
    refine max_le ?_ (totalDegree_finsetSum_le fun i _ => ?_)
    · apply (totalDegree_mul _ _).trans
      rw [totalDegree_X]
      have h := totalDegree_mul (C (2 : ℤ)) (liftX p)
      rw [totalDegree_C,zero_add] at h
      have := h.trans (lift_degree p)
      omega
    · apply (totalDegree_pow _ _).trans
      apply Nat.mul_le_mul_left
      apply (totalDegree_sub _ _).trans
      rw [totalDegree_X]
      exact max_le (Nat.le_add_right _ _) (centre_degree p i)
  · rw [graph,totalDegree_X]
    omega
  · rw [graph]
    exact (centre_degree p i).trans (by omega)

theorem system_degree (q : MvPolynomial ι ℤ) :
    degree (system q) ≤ 4 * (q.totalDegree + 1) := by
  rw [system,graphE_eq,powE_eq]
  apply (graph_degree _).trans
  have := totalDegree_pow q 2
  omega

omit [DecidableEq ι] in
theorem mesh_le_weight (p : MvPolynomial ι ℤ) (U : ℕ) :
    Opt.mesh p U ≤ weight p * (U+1)^p.totalDegree + 1 := by
  unfold Opt.mesh weight
  apply Nat.add_le_add_right
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro e he
  apply Nat.mul_le_mul_left
  rw [Finset.prod_pow_eq_pow_sum]
  have h := le_totalDegree he
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at h
  exact Nat.pow_le_pow_right (Nat.succ_pos _) h

theorem mesh_le (q : MvPolynomial ι ℤ) (S U : ℕ) :
    Opt.mesh (scaled q S) U ≤ 2 * S * weight q ^ 2 * (U+1)^(2*q.totalDegree) + 1 := by
  apply (mesh_le_weight _ _).trans
  simp only [scaled,times_eq,con_eq,powE_eq]
  apply Nat.add_le_add_right
  refine Nat.mul_le_mul ?_ (Nat.pow_le_pow_right (Nat.succ_pos _) ?_)
  · apply (weight_mul _ _).trans
    rw [weight_C,Int.natAbs_natCast,Nat.mul_comm 2 S,Nat.mul_assoc]
    apply Nat.mul_le_mul_left
    apply (weight_mul _ _).trans
    rw [weight_C]
    exact Nat.mul_le_mul_left _ (weight_pow _ _)
  · apply (totalDegree_mul _ _).trans
    rw [totalDegree_C,zero_add]
    apply (totalDegree_mul _ _).trans
    rw [totalDegree_C,zero_add]
    exact totalDegree_pow _ _

end EP634.Box
