import EP634.Uniform
import EP634.IntegerGrid

/-! Monotonicity of the grid parameters under a change of coefficient bound. -/
namespace EP634.Box
open MvPolynomial EP634.Exec
variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem mesh_scaled_mono (q : MvPolynomial ι ℤ) {S₁ S₂ U₁ U₂ : ℕ}
    (hs : S₁ ≤ S₂) (hu : U₁ ≤ U₂) :
    Opt.mesh (scaled q S₁) U₁ ≤ Opt.mesh (scaled q S₂) U₂ := by
  have hc (d : ι →₀ ℕ) :
      ((scaled q S₁).coeff d).natAbs ≤ ((scaled q S₂).coeff d).natAbs := by
    simp only [scaled,times_eq,con_eq,coeff_C_mul,Int.natAbs_mul,Int.natAbs_natCast]
    exact Nat.mul_le_mul_right _ hs
  have hsub : (scaled q S₁).support ⊆ (scaled q S₂).support := by
    intro d hd
    rw [mem_support_iff] at hd ⊢
    exact Int.natAbs_pos.mp ((Int.natAbs_pos.mpr hd).trans_le (hc d))
  unfold Opt.mesh
  apply Nat.succ_le_succ
  refine (Finset.sum_le_sum_of_subset hsub).trans ?_
  apply Finset.sum_le_sum
  intro d _
  refine Nat.mul_le_mul (hc d) ?_
  exact Finset.prod_le_prod' (fun i _ => Nat.pow_le_pow_left (Nat.succ_le_succ hu) _)

theorem bound_mono (q : MvPolynomial ι ℤ) {A B : ℕ} (h : A ≤ B) :
    bound q A ≤ bound q B := by
  simp only [bound, mass]
  gcongr

theorem ceiling_mono (q : MvPolynomial ι ℤ) {A B : ℕ} (h : A ≤ B) :
    ceiling q A ≤ ceiling q B := by
  have hb := bound_mono q h
  simp only [ceiling]
  gcongr

theorem scale_mono (q : MvPolynomial ι ℤ) {A B : ℕ} (h : A ≤ B) :
    scale q A ≤ scale q B := by
  have hc := ceiling_mono q h
  simp only [scale, mass]
  gcongr

end EP634.Box
