import EP634.Plane

/-! The four signed Heron factors and the boundary action. -/
noncomputable section
namespace EP634.Heron

def H (x : Fin 3 → ℝ) : ℝ :=
  (x 0 + x 1 + x 2) * (-x 0 + x 1 + x 2) * (x 0 - x 1 + x 2) * (x 0 + x 1 - x 2)

def act (M : Fin 3 → Fin 3 → ℤ) (x : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  ∑ j, (M i j : ℝ) * x j

def factor (i : Fin 4) (x : Fin 3 → ℝ) : ℝ :=
  ![x 0 + x 1 + x 2, x 0 - x 1 - x 2, -x 0 + x 1 - x 2, -x 0 - x 1 + x 2] i

theorem H_factor (x : Fin 3 → ℝ) : H x = - ∏ i, factor i x := by
  simp [Fin.prod_univ_four, factor, H]
  ring

theorem factor_sum (x : Fin 3 → ℝ) : ∑ i, factor i x = 0 := by
  simp [Fin.sum_univ_four, factor]
  ring

end EP634.Heron
end
