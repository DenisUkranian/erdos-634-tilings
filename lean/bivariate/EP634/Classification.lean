import EP634.Projection
import EP634.ExecCubic
import EP634.CubicDegree
import EP634.Uniform
import EP634.IntegerGrid

/-!
# An integer criterion for congruent triangle dissections
The score counts integer grid points passing a strict polynomial inequality.
Neither the geometric witnesses nor a relation are needed to compute it.
-/
namespace EP634
open Plane Plane.Poly

@[noinline, nospecialize] def count {ι : Type} [Fintype ι] [DecidableEq ι] (q : MvPolynomial ι ℤ) : ℕ :=
  let A := Box.ceilingCap (Box.system q)
  Opt.hits (Box.scaled q (Box.scale q A)) (Box.bound q A + Box.extent q)

theorem count_iff {ι : Type} [Fintype ι] [DecidableEq ι] (q : MvPolynomial ι ℤ) :
    0 < count q ↔ ∃ x : ι → ℝ, MvPolynomial.eval₂ (Int.castRingHom ℝ) x q = 0 :=
  (Opt.hits_iff _ _).trans (Box.oneGrid_iff q (Box.limit_le _))

def score (n : ℕ) : ℕ := count (Exec.cubic n)

theorem linear_degree (n : ℕ) : (Exec.cubic n).totalDegree ≤ 18 * (n+1) := by
  rw [Exec.cubic_eq]
  exact Proj.degree_cubic_linear n

theorem variable_count (n : ℕ) : Fintype.card (Var n) = 7*(n+1) := by
  simp [Var,Nat.mul_comm]

theorem classification (n : ℕ) : Tileable n ↔ 0 < n ∧ 0 < score n := by
  rw [tileable_iff_cubic,score,count_iff]
  refine and_congr Iff.rfl ?_
  simp only [Exec.eval_cubic]
  exact ⟨fun ⟨x,hx⟩ => ⟨Function.uncurry x,hx⟩,fun ⟨x,hx⟩ => ⟨Function.curry x,hx⟩⟩

def classify (n : ℕ) : Bool := decide (0 < n) && decide (0 < score n)

theorem classify_iff (n : ℕ) : classify n = true ↔ Tileable n := by
  rw [classify,Bool.and_eq_true,decide_eq_true_eq,decide_eq_true_eq,classification]

end EP634
