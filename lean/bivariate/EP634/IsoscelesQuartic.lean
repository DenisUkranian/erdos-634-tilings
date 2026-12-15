import EP634.IsoscelesLine
import Mathlib.RingTheory.Algebraic.Defs

/-! An explicit integral polynomial of degree at most four for isosceles lengths. -/
noncomputable section
namespace EP634.Heron.Iso
open Polynomial

def lin (a b : ℤ) : ℤ[X] := C a + C b * X

def quartic (N a b c u v w : ℤ) : ℤ[X] :=
  lin (a+b+c) (u+v+w) * lin (-a+b+c) (-u+v+w) *
  lin (a-b+c) (u-v+w) * lin (a+b-c) (u+v-w) -
  C N * X^2 * (C 4 - X^2)

variable (N a b c u v w : ℤ)

private theorem deg_lin (m r : ℤ) : (lin m r).natDegree ≤ 1 :=
  natDegree_add_le _ _ |>.trans (max_le (by simp) (natDegree_mul_le.trans (by simp)))

theorem deg_quartic : (quartic N a b c u v w).natDegree ≤ 4 := by
  have mul {P Q : ℤ[X]} {i j : ℕ} (h : P.natDegree ≤ i) (k : Q.natDegree ≤ j) :
      (P*Q).natDegree ≤ i+j := natDegree_mul_le.trans (Nat.add_le_add h k)
  have hs : (X^2 : ℤ[X]).natDegree ≤ 2 := by simp
  exact (natDegree_sub_le _ _).trans (max_le
    (mul (mul (mul (deg_lin _ _) (deg_lin _ _)) (deg_lin _ _)) (deg_lin _ _))
    (mul (mul (by simp : (C N).natDegree ≤ 0) hs)
      ((natDegree_sub_le _ _).trans (max_le (by simp) hs))))

theorem eval_quartic (t : ℝ) :
    aeval t (quartic N a b c u v w) =
    G (a+u*t) (b+v*t) (c+w*t) - N*t^2*(4-t^2) := by
  have key (r s : ℤ) : aeval t (lin r s) = r + s*t := by simp [lin]
  simp only [quartic,map_sub,map_mul,key,map_pow,aeval_X,aeval_C]
  simp only [algebraMap_int_eq,Int.cast_ofNat,Int.cast_add,Int.cast_neg,
    Int.cast_sub,G]
  congr 1
  congr 1
  · congr 1
    · congr 1 <;> ring
    · ring
  · ring

theorem good_of_zero (hz : quartic N a b c u v w = 0) : Good N a b c u v w := by
  intro t
  apply sub_eq_zero.mp
  rw [← eval_quartic, hz, map_zero]

end EP634.Heron.Iso
end
