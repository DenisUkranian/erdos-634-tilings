import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.BigOperators

/-!
Finite interpolation in two indeterminates. The inner cubic keys have
degree at most three. Sampling in either order is sufficient.
-/
namespace EP634.Proj
open Polynomial
variable {ι : Type} [Fintype ι]

private theorem by_samples {R : Type} [CommRing R] [IsDomain R] {n : ℕ}
    {p q : Polynomial R} (hp : p.natDegree ≤ n) (hq : q.natDegree ≤ n)
    (s : Fin (n+1) → R) (hs : Function.Injective s)
    (h : ∀ i, p.eval (s i) = q.eval (s i)) : p = q := by
  apply sub_eq_zero.mp
  apply eq_zero_of_natDegree_lt_card_of_eval_eq_zero (p-q) hs
  · intro i
    rw [eval_sub,h,sub_self]
  · rw [Fintype.card_fin]
    exact Nat.lt_succ_of_le ((natDegree_sub_le _ _).trans (max_le hp hq))

private theorem deg_z (f : ι → Polynomial ℝ) :
    natDegree (∏ i, (X - C (f i))) ≤ Fintype.card ι := by
  apply le_trans (natDegree_prod_le _ _)
  simp [natDegree_X_sub_C]

private theorem deg_s (f : ι → Polynomial ℝ) (hf : ∀ i, (f i).natDegree ≤ 3) (z : ℝ) :
    natDegree (∏ i, (C z - f i)) ≤ 3 * Fintype.card ι := by
  apply le_trans (natDegree_prod_le _ _)
  have h (i : ι) : natDegree (C z - f i) ≤ 3 :=
    (natDegree_sub_le _ _).trans (max_le (by simp) (hf i))
  refine le_trans (Finset.sum_le_sum (fun i _ => h i)) ?_
  simp [Nat.mul_comm]

theorem interpolate (f g : ι → Polynomial ℝ)
    (hf : ∀ i, (f i).natDegree ≤ 3) (hg : ∀ i, (g i).natDegree ≤ 3) :
    (∀ (s : Fin (3 * Fintype.card ι + 1)) (z : Fin (Fintype.card ι + 1)),
      (∏ i, ((z.val : ℝ) - (f i).eval (s.val : ℝ))) =
        ∏ i, ((z.val : ℝ) - (g i).eval (s.val : ℝ))) ↔
    (∏ i, (X - C (f i))) = (∏ i, (X - C (g i))) := by
  constructor
  · intro h
    apply by_samples (deg_z f) (deg_z g) (fun z => C (z.val : ℝ))
      (C_injective.comp (Nat.cast_injective.comp Fin.val_injective))
    intro z
    simp only [eval_prod,eval_sub,eval_X,eval_C]
    apply by_samples (deg_s f hf _) (deg_s g hg _) (fun s => (s.val : ℝ))
      (Nat.cast_injective.comp Fin.val_injective)
    intro s
    simpa only [eval_prod,eval_sub,eval_C] using h s z
  · intro h s z
    have he := congrArg (fun p : Polynomial (Polynomial ℝ) =>
      (p.eval (C (z.val : ℝ))).eval (s.val : ℝ)) h
    simpa only [eval_prod,eval_sub,eval_X,eval_C] using he
end EP634.Proj
