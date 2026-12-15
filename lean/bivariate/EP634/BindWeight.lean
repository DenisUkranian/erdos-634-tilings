import EP634.WeightOps

/-! A coefficient norm bound for simultaneous polynomial substitution. -/
namespace EP634.Box
open MvPolynomial

theorem weight_bind {σ τ : Type} {p : MvPolynomial σ ℤ} {f : σ → MvPolynomial τ ℤ}
    {B d : ℕ} (hB : 0 < B) (hf : ∀ i, weight (f i) ≤ B) (hp : p.totalDegree ≤ d) :
    weight (bind₁ f p) ≤ weight p * B^d := by
  conv_lhs => rw [p.as_sum,map_sum]
  apply (weight_sum _ _).trans
  rw [weight, Finset.sum_mul]
  refine Finset.sum_le_sum fun e he => ?_
  rw [bind₁_monomial]
  apply (weight_mul _ _).trans
  rw [weight_C]
  apply Nat.mul_le_mul_left
  apply (weight_prod _ _).trans
  calc
    _ ≤ ∏ i ∈ e.support, B ^ (e i) :=
      Finset.prod_le_prod' fun i _ => (weight_pow _ _).trans (Nat.pow_le_pow_left (hf i) _)
    _ = B ^ (e.sum fun _ j => j) := by rw [Finset.prod_pow_eq_pow_sum]; rfl
    _ ≤ B ^ d := Nat.pow_le_pow_right hB ((le_totalDegree he).trans hp)

end EP634.Box
