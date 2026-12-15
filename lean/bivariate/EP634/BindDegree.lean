import Mathlib.Algebra.MvPolynomial.Degrees
import Mathlib.Algebra.MvPolynomial.Monad

/-! The total degree of a simultaneous substitution is at most
the product of the two degree bounds. -/
namespace EP634.Code
open MvPolynomial

theorem degree_bind {σ τ : Type} {p : MvPolynomial σ ℤ} {f : σ → MvPolynomial τ ℤ}
    {d m : ℕ} (hf : ∀ i, (f i).totalDegree ≤ d) (hp : p.totalDegree ≤ m) :
    (bind₁ f p).totalDegree ≤ d*m := by
  rw [p.as_sum,map_sum]
  refine totalDegree_finsetSum_le fun e he => ?_
  rw [bind₁_monomial]
  apply (totalDegree_mul _ _).trans
  rw [totalDegree_C,zero_add]
  apply (totalDegree_finset_prod _ _).trans
  calc
    _ ≤ ∑ i ∈ e.support, e i * d := Finset.sum_le_sum fun i _ =>
      (totalDegree_pow _ _).trans (Nat.mul_le_mul_left _ (hf i))
    _ = (e.sum fun _ j => j) * d := (Finset.sum_mul _ _ _).symm
    _ ≤ m * d := Nat.mul_le_mul_right _ ((le_totalDegree he).trans hp)
    _ = _ := Nat.mul_comm _ _

end EP634.Code
