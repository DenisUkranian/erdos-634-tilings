import Mathlib.Tactic
import Mathlib.Algebra.MvPolynomial.Degrees

/-!
The coefficient table for a polynomial supported on a finite box of
exponents is injective, and total degree is bounded by the sum of the
side lengths of the box.
-/
noncomputable section
namespace EP634.Box
open MvPolynomial

variable {κ : Type} [Fintype κ] [DecidableEq κ] {D : ℕ}

def combine (c : (κ → Fin (D+1)) → ℤ) : MvPolynomial κ ℤ :=
  ∑ j, C (c j) * ∏ i, X i ^ (j i).val

theorem combine_eq (c : (κ → Fin (D+1)) → ℤ) :
    combine c = ∑ j, C (c j) * ∏ i, X i ^ (j i).val := rfl

private def expon (j : κ → Fin (D+1)) : κ →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm (fun i => (j i).val)

private theorem combine_monomials (c : (κ → Fin (D+1)) → ℤ) :
    combine c = ∑ j, monomial (expon j) (c j) := by
  rw [combine_eq]
  apply Finset.sum_congr rfl
  intro j _
  rw [monomial_eq, Finsupp.prod_fintype _ _ (fun _ => pow_zero _)]
  rfl

theorem combine_ne_zero (c : (κ → Fin (D+1)) → ℤ) (hc : ∃ j, c j ≠ 0) :
    combine c ≠ 0 := by
  obtain ⟨j,hj⟩ := hc
  rw [ne_zero_iff, combine_monomials]
  refine ⟨expon j, ?_⟩
  rw [coeff_sum, Finset.sum_eq_single j]
  · simpa only [coeff_monomial, if_true] using hj
  · intro k _ hkj
    have hne : expon k ≠ expon j := by
      intro h
      apply hkj
      funext i
      apply Fin.ext
      exact DFunLike.congr_fun h i
    rw [coeff_monomial, if_neg hne]
  · simp

theorem degree_combine (c : (κ → Fin (D+1)) → ℤ) :
    (combine c).totalDegree ≤ Fintype.card κ * D := by
  rw [combine_monomials]
  apply totalDegree_finsetSum_le
  intro j _
  apply (totalDegree_monomial_le _ _).trans
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl)]
  calc
    _ ≤ ∑ _i : κ, D := Finset.sum_le_sum fun i _ => Nat.le_of_lt_succ (j i).isLt
    _ = _ := by simp

end EP634.Box
end
