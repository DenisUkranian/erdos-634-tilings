import EP634.PackTwo

/-! Compare two explicit padded code budgets. No claim here concerns the
shortest possible witnesses or execution speed. -/
namespace EP634.Structure

private theorem seven_lower (d k : ℕ) :
    (36*d)^16 * k ≤ Box.bitSeven d k := by
  let W := (9 * (4 * (d+1)) + 1)^8
  let v := (1 + (1 + 2*k) + 1) + 2*(1 + d + 2*k) + 1
  let w := 8 * (4 + (2 + (d+1)) + 1)
  let a := 1 + 9*(w+1) + (9*W)*v + 1
  let e := 4 + w
  let h := 9*(w+1) + a + (7*W)*(e+1)
  let b := 1 + (w + h) + 1
  let u := b + e + 1
  let c := (1 + u) + (4 + 2*(b + (1 + e) + 1)) + 1
  have h₁ : (36*d)^8 ≤ W := Nat.pow_le_pow_left (by omega) 8
  have h₂ : W*k ≤ (9*W)*v := Nat.mul_le_mul (by omega) (by unfold v; omega)
  have h₃ : W*k ≤ c+1 := by unfold c u b h a; omega
  calc
    _ = (36*d)^8 * ((36*d)^8 * k) := by rw [← mul_assoc,← pow_add]
    _ ≤ W * (W*k) := Nat.mul_le_mul h₁ (Nat.mul_le_mul_right _ h₁)
    _ ≤ W * (c+1) := Nat.mul_le_mul_left _ h₃
    _ ≤ Box.bitSeven d k := by
      change W * (c+1) ≤ 1 + u + (1 + ((w + (w+1+h + W*(c+1))) + 1) +
        2*k + (2*d)*(u+1) + 1) + 1
      omega

theorem width_gain {n : ℕ} (hn : 0 < n) :
    10^17 * (n+1)^19 * width n ≤ Code.witnessBits n := by
  have hd : 720 * (n+1)^2 ≤ Code.degBound n := by
    unfold Code.degBound
    nlinarith
  have hc : 10^17 * constant ≤ 7 * ((36*720)^16 * 21000) := by decide +kernel
  calc
    _ ≤ 10^17 * (n+1)^19 * (constant * (n+1)^15) := Nat.mul_le_mul_left _ (width_le n)
    _ = (10^17 * constant) * (n+1)^34 := by rw [mul_mul_mul_comm,← pow_add]
    _ ≤ 7 * ((36*720)^16 * 21000) * (n+1)^34 := Nat.mul_le_mul_right _ hc
    _ = 7 * ((36*(720 * (n+1)^2))^16 * Code.coeffBits n) := by
      unfold Code.coeffBits
      rw [← mul_assoc 36,mul_pow (36*720) ((n+1)^2),← pow_mul]
      ring
    _ ≤ 7 * ((36*Code.degBound n)^16 * Code.coeffBits n) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _
        (Nat.pow_le_pow_left (Nat.mul_le_mul_left 36 hd) _))
    _ ≤ 7 * Code.bits n := Nat.mul_le_mul_left _ (seven_lower _ _)
    _ ≤ Code.witnessBits n := Nat.le_add_left _ _

end EP634.Structure
