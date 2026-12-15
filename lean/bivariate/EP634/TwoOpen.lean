import EP634.TwoShape
import EP634.HeronPencil
import EP634.HeronIdentity

/-! The projective image of each individual chart determines every homogeneous quartic. -/
noncomputable section
namespace EP634.Two
open Heron

private theorem move_to_chart (σ : Equiv.Perm (Fin 3)) (x : Fin 3 → ℝ) :
    ∃ a : Fin 3 → ℝ, ∀ j : Fin 5, ∃ (b : Fin 2 → ℝ) (d : ℝ),
      (fun i => d * vertex σ b i) = (fun i => a i + x i * (j.val:ℝ)) := by
  obtain ⟨k,_,hk⟩ := Finset.exists_max_image Finset.univ (fun i => |excess x i|)
    Finset.univ_nonempty
  let L := 1 + 4 * |excess x k|
  let y : Fin 3 → ℝ := ![2*L,5*L,5*L]
  let a := fun i => y (σ i)
  have hs : ∑ i, a i = 12*L := by
    rw [show (∑ i, a i) = _ from Equiv.sum_comp σ y, Fin.sum_univ_three]
    simp [y]
    ring
  refine ⟨a,fun j => ?_⟩
  have hj : (j.val:ℝ) ≤ 4 := by exact_mod_cast (show j.val ≤ 4 by omega)
  have hl (i : Fin 3) : |excess x i * (j.val:ℝ)| < L := by
    rw [abs_mul, abs_of_nonneg (show (0:ℝ) ≤ j.val by positivity), mul_comm]
    exact lt_of_le_of_lt (mul_le_mul hj (hk i (Finset.mem_univ i)) (abs_nonneg _)
      (by norm_num)) (lt_add_of_pos_left _ one_pos)
  let w := fun i => a i + x i * (j.val:ℝ)
  have e (i : Fin 3) : excess w (σ.symm i) =
      6*L - y i + excess x (σ.symm i)*(j.val:ℝ) := by
    unfold w excess
    rw [Finset.sum_add_distrib,hs,← Finset.sum_mul]
    simp only [a,σ.apply_symm_apply]
    ring
  let r := fun i => excess w (σ.symm i)
  have h0 : 3*L < r 0 := by
    rw [show r 0 = _ from e 0, show y 0 = 2*L from rfl]
    linarith [(abs_lt.mp (hl (σ.symm 0))).1]
  have h12 (i : Fin 3) (hi : y i = 5*L) : 0 < r i ∧ r i ≤ r 0 := by
    rw [show r i = _ from e i,hi]
    obtain ⟨h₁,h₂⟩ := abs_lt.mp (hl (σ.symm i))
    constructor <;> linarith
  obtain ⟨h1,h1'⟩ := h12 1 rfl
  obtain ⟨h2,h2'⟩ := h12 2 rfl
  obtain ⟨b,d,he₀,he₁,he₂⟩ := ratios _ _ _ h1 h2 h1' h2'
  refine ⟨b,d,from_excess σ w b d ?_⟩
  intro i
  fin_cases i
  · exact he₀
  · exact he₁
  · exact he₂

theorem chart_detects (n : ℕ) (M : Four.Mat) (σ : Equiv.Perm (Fin 3))
    (h : ∀ b : Fin 2 → ℝ, defect n M (vertex σ b) = 0) :
    ∀ x, defect n M x = 0 := by
  intro x
  obtain ⟨a,ha⟩ := move_to_chart σ x
  obtain ⟨hd,hc,he⟩ := restriction_spec n M a x
  have hi : Function.Injective (fun j : Fin 5 => (j.val:ℝ)) :=
    fun _ _ hej => Fin.ext (Nat.cast_injective hej)
  have hz : restriction n M a x = 0 := by
    refine Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero _ hi ?_
      (by rw [Fintype.card_fin]; omega)
    intro j
    obtain ⟨b,d,hb⟩ := ha j
    rw [he,← hb,defect_homogeneous,h,mul_zero]
  rw [← hc,hz,Polynomial.coeff_zero]

end EP634.Two
end
