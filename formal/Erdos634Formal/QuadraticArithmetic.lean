import Erdos634Formal.ScaleWindows

/-!
# Erdős 634: arithmetic of the quadratic progressions

The coefficient C is a *parameter*, not an asserted correct implementation
of the full two-recursion port criterion. The correctness bridge to geometric
dissections is deliberately not stated or assumed.
-/

namespace Erdos634
namespace QuadraticArithmetic

/-- Manuscript coefficient switch: floor(1/(1+C)) for nonnegative C. -/
theorem one_div_succ (C : ℕ) :
    1 / (1 + C) = if C = 0 then 1 else 0 := by
  cases C with
  | zero => norm_num
  | succ C => simp

/-- g_d(r) with the digit C_{d*r²} supplied explicitly. -/
def g (H r C : ℕ) : ℕ := r + H * (1 / (1 + C))

theorem g_if_zero (H r C : ℕ) :
    g H r C = if C = 0 then r + H else r := by
  cases C with
  | zero => simp [g]
  | succ C => simp [g]

theorem g_lt_two_H (H r C : ℕ) (hr : r < H) :
    g H r C < 2 * H := by
  rw [g_if_zero]
  split_ifs <;> omega

/-- The two papers use precisely the same finite-prefix switch. -/
theorem g_eq_window_generator (H r C : ℕ) :
    g H r C =
      ScaleWindows.generator H (fun _ => C != 0) r := by
  rw [g_if_zero]
  cases C with
  | zero => simp [ScaleWindows.generator]
  | succ C => simp [ScaleWindows.generator]

/-- Quadratic scaling is stable under substitution of a residue progression. -/
theorem progression_quadratic (d H r k : ℕ) :
    d * (r + H * k) ^ 2 =
      d * (r ^ 2 + 2 * r * H * k + H ^ 2 * k ^ 2) := by
  ring

/-- For any function of digit outputs, the representative is always
either r or r+H, with no third case. -/
theorem all_digit_windows (H : ℕ) (C : ℕ → ℕ) (r : ℕ) :
    g H r (C r) = r ∨ g H r (C r) = r + H := by
  rw [g_if_zero]
  split_ifs with h
  · exact Or.inr rfl
  · exact Or.inl rfl

end QuadraticArithmetic
end Erdos634
