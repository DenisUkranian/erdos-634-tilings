import Mathlib.Tactic

/-!
An integer matrix with fewer rows than columns admits a small nonzero
kernel vector. Count collisions on a nonnegative integral box.
-/
namespace EP634.Box

def cap (m n H : ℕ) := (2*n*H+1)^m + 1

private theorem more_inputs (m n H T : ℕ) (h : m < n) (ht : (2*n*H+1)^m < T+1) :
    (2 * (n*H*T) + 1)^m < (T+1)^n := by
  calc
    _ ≤ ((2*n*H+1) * (T+1))^m := by
      apply Nat.pow_le_pow_left
      simp only [mul_add, add_mul, one_mul, mul_one, mul_assoc]
      omega
    _ = (2*n*H+1)^m * (T+1)^m := Nat.mul_pow _ _ _
    _ < (T+1) * (T+1)^m := Nat.mul_lt_mul_of_pos_right ht (by positivity)
    _ = (T+1)^(m+1) := Nat.pow_succ'.symm
    _ ≤ (T+1)^n := Nat.pow_le_pow_right (by omega) h

variable {I J : Type} [Fintype I] [Fintype J]

theorem kernel (A : I → J → ℤ) (h : Fintype.card I < Fintype.card J) (H : ℕ)
    (ha : ∀ i j, (A i j).natAbs ≤ H) :
    ∃ c : J → ℤ, (∃ j, c j ≠ 0) ∧
      (∀ j, (c j).natAbs ≤ cap (Fintype.card I) (Fintype.card J) H) ∧
      (∀ i, ∑ j, A i j * c j = 0) := by
  classical
  let m := Fintype.card I
  let n := Fintype.card J
  let T := cap m n H
  let U := n * H * T
  let f (x : J → Fin (T+1)) (i : I) := ∑ j, A i j * ((x j).val : ℤ)
  have hbound (x : J → Fin (T+1)) (i : I) : |f x i| ≤ (U : ℤ) := by
    calc
      _ ≤ ∑ j, |A i j * ((x j).val : ℤ)| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _j : J, (H : ℤ) * T := by
        apply Finset.sum_le_sum
        intro j _
        rw [abs_mul, abs_of_nonneg (Int.natCast_nonneg _)]
        have hh : |A i j| ≤ (H : ℤ) := by
          apply abs_le.mpr
          have := ha i j
          omega
        exact mul_le_mul hh (by exact_mod_cast Nat.le_of_lt_succ (x j).isLt)
          (Int.natCast_nonneg _) (Int.natCast_nonneg _)
      _ = _ := by simp [U,n,Finset.sum_const,mul_assoc]
  let encode (x : J → Fin (T+1)) (i : I) : Fin (2 * U + 1) :=
    ⟨(f x i + (U : ℤ)).toNat, by have := abs_le.mp (hbound x i); omega⟩
  have hsmall : Fintype.card (I → Fin (2 * U + 1)) < Fintype.card (J → Fin (T+1)) := by
    simp only [Fintype.card_fun, Fintype.card_fin]
    exact more_inputs m n H T h (by unfold T cap; omega)
  have hn : ¬ Function.Injective encode := by
    intro hi
    exact (not_le.mpr hsmall) (Fintype.card_le_of_injective encode hi)
  unfold Function.Injective at hn
  push_neg at hn
  obtain ⟨x,y,he,hxy⟩ := hn
  refine ⟨fun j => ((x j).val : ℤ) - (y j).val, ?_, ?_, ?_⟩
  · apply not_forall.mp
    intro hz
    apply hxy
    funext j
    apply Fin.ext
    have hj : ((x j).val : ℤ) - (y j).val = 0 := hz j
    omega
  · intro j
    change (((x j).val : ℤ) - (y j).val).natAbs ≤ T
    have hx := (x j).isLt
    have hy := (y j).isLt
    omega
  · intro i
    simp only [mul_sub,Finset.sum_sub_distrib]
    change f x i - f y i = 0
    have hx := abs_le.mp (hbound x i)
    have hy := abs_le.mp (hbound y i)
    have hi := congrArg Fin.val (congrFun he i)
    change (f x i + (U : ℤ)).toNat = (f y i + (U : ℤ)).toNat at hi
    omega

end EP634.Box
