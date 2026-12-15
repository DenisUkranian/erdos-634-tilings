import EP634.TwoBase

/-! The unscaled chart always has a positive Heron value with a polynomial square root. -/
namespace EP634.Two
open EP634.Heron (H)

theorem H_perm (σ : Equiv.Perm (Fin 3)) (x : Fin 3 → ℝ) :
    H (fun i => x (σ i)) = H x := by
  have he (a : Fin 3 → ℝ) : H a = (∑ i, a i) * (∏ j, ((∑ i, a i) - 2*a j)) := by
    rw [H, Fin.prod_univ_three, Fin.sum_univ_three]
    ring
  rw [he, he, Equiv.sum_comp σ x,
    Equiv.prod_comp σ (fun j => ((∑ i, x i) - 2*x j))]

theorem H_vertex (σ : Equiv.Perm (Fin 3)) (b : Fin 2 → ℝ) :
    H (vertex σ b) = 16*(K b)^2 := by
  change H (fun i => ![W b 1+W b 2,W b 0+W b 2,W b 0+W b 1] (σ i)) = _
  rw [H_perm σ]
  simp [H, K, W]
  ring

theorem K_pos (b : Fin 2 → ℝ) : 0 < K b := by
  have hz : 1 < z b := by unfold z; linarith [sq_nonneg (b 1)]
  have hza : 0 < z b := zero_lt_one.trans hz
  have ha : 0 < A b := by unfold A; positivity
  have hw : 0 < W b 2 := by change 0 < A b ^ 2 + z b; positivity
  unfold K
  exact mul_pos (mul_pos (mul_pos (sub_pos.mpr hz) hza) ha) hw

end EP634.Two
