import EP634.Dependence
import Mathlib.Combinatorics.Nullstellensatz

namespace EP634.Box
open MvPolynomial EP634.Opt
variable {ι : Type} [Fintype ι]

theorem bounded_specialize_of_le (P : MvPolynomial (Option (Option ι)) ℤ) (hp : P ≠ 0)
    {D : ℕ} (hD : P.totalDegree ≤ D) :
    ∃ u : ι → Fin (D + 1), specialize (fun i => ((u i).val : ℤ)) P ≠ 0 := by
  by_contra! hz
  apply hp
  let V := Finset.Icc (0 : ℤ) (D : ℤ)
  apply MvPolynomial.eq_zero_of_eval_zero_at_prod_finset P (fun _ => V)
  · intro i
    have hcard : V.card = D+1 := by simp [V,Int.card_Icc]
    rw [hcard]
    exact Nat.lt_succ_of_le ((degreeOf_le_totalDegree P i).trans hD)
  intro x hx
  simp only [V,Finset.mem_Icc] at hx
  let u : ι → Fin (D+1) := fun i => ⟨(x (some (some i))).toNat, by have := hx (some (some i)); omega⟩
  have he := eval_specialize (fun i => ((u i).val : ℤ)) P (x (some none)) (x none)
  have hpoint : evalPoint (fun i => ((u i).val : ℤ)) (x (some none)) (x none) = x := by
    funext i
    rcases i with _ | (_ | i)
    · rfl
    · rfl
    · simp [evalPoint,u,Int.toNat_of_nonneg (hx (some (some i))).1]
  rw [hz,Polynomial.map_zero,Polynomial.eval_zero,hpoint] at he
  exact he.symm
end EP634.Box
