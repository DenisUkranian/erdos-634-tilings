import EP634.SmallBase

/-! A plan marks n occupied slots among the three slots of each of n+1 faces. -/
namespace EP634.Code

abbrev Branch := Bool × Fin 3 × Bool
abbrev Plan (n : ℕ) :=
  {S : Finset (Fin (3*(n+1))) // S.card = n} × (Fin n → Branch)

theorem card_plan (n : ℕ) :
    Fintype.card (Plan n) = (3*(n+1)).choose n * 12^n := by
  simp only [Plan, Branch, Fintype.card_prod, Fintype.card_finset_len,
    Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]

theorem plan_le (n : ℕ) : Fintype.card (Plan n) ≤ 4 * 81^n := by
  rw [card_plan]
  have h : 2 ^ (2*n+3) * (3*(n+1)).choose n ≤ (1+2:ℕ) ^ (3*(n+1)) := by
    rw [add_pow]
    have hm : n ∈ Finset.range (3*(n+1)+1) := Finset.mem_range.mpr (by omega)
    simpa only [one_pow, one_mul, Nat.cast_id, show 3*(n+1)-n = 2*n+3 by omega] using
      (Finset.single_le_sum (f := fun i => (1:ℕ)^i * 2^(3*(n+1)-i) *
        ((3*(n+1)).choose i : ℕ)) (fun i _ => Nat.zero_le _) hm)
  have hs : 8 * ((3*(n+1)).choose n * 12^n) ≤ 27 * 81^n := by
    calc
      _ = (2 ^ (2*n+3) * (3*(n+1)).choose n) * 3^n := by
        rw [pow_add, pow_mul, show (12:ℕ) = 2^2*3 by decide, mul_pow]
        ring
      _ ≤ (1+2:ℕ) ^ (3*(n+1)) * 3^n := Nat.mul_le_mul_right _ h
      _ = 27 * 81^n := by
        rw [pow_mul, pow_succ, show (81:ℕ) = (1+2)^3 * 3 by decide, mul_pow]
        ring
  omega

theorem plan_le_ticket (n : ℕ) : Fintype.card (Plan n) ≤ 144^n := by
  by_cases hn : n < 3
  · rw [card_plan]
    interval_cases n <;> decide
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (show 3 ≤ n by omega)
    refine (plan_le _).trans ?_
    rw [pow_add, pow_add, ← mul_assoc]
    exact Nat.mul_le_mul (by decide) (Nat.pow_le_pow_left (by decide) k)

end EP634.Code
