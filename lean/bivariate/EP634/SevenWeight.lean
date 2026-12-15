import EP634.ShortPoly
import EP634.BindWeight
import EP634.WordWeight
import EP634.CodeDegree
import EP634.SevenSize

/-!
# Coefficient growth after reduction to seven parameters

The substitution has coefficient norm at most 2n+3. Its contribution
to the bit length is at most quadratic times logarithmic in n.
A simpler cubic exponent is also available for direct use.
-/
namespace EP634.Code
open EP634.Box MvPolynomial
variable {n : ℕ}

theorem weight_seven_poly_mixed (w : Word n) :
    weight (sevenPoly w) ≤ 2^(20000*(n+1)^2) * (2*n+3)^((3*n+1)*(18*(n+1))) := by
  unfold sevenPoly
  exact (weight_bind (by positivity) (weight_seven_linear n) (degree_poly_sharp w)).trans
    (Nat.mul_le_mul_right _ (weight_poly_quadratic w))

theorem weight_seven_poly_sharp (w : Word n) :
    weight (sevenPoly w) ≤ (2*n+3)^(20100*(n+1)^2) := by
  apply (weight_seven_poly_mixed w).trans
  apply (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (show 2 ≤ 2*n+3 by omega) _)).trans
  rw [← pow_add]
  apply Nat.pow_le_pow_right (by positivity)
  ring_nf
  omega

theorem weight_seven_poly_cubic (w : Word n) :
    weight (sevenPoly w) ≤ 2^(20100*(n+1)^3) := by
  unfold sevenPoly
  apply (weight_bind (show 0 < 2^(n+2) by positivity)
    (weight_seven_exp n) (degree_poly_sharp w)).trans
  apply (Nat.mul_le_mul_right _ (weight_poly_quadratic w)).trans
  rw [← pow_mul, ← pow_add]
  apply Nat.pow_le_pow_right (by decide : 0 < 2)
  ring_nf
  omega

theorem weight_seven_poly (w : Word n) :
    weight (sevenPoly w) ≤ 2^(22000*(n+1)^3) :=
  (weight_seven_poly_cubic w).trans
    (Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.mul_le_mul_right _ (by decide)))

end EP634.Code
