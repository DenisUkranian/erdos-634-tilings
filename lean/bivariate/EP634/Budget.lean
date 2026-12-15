import EP634.Strong

/-! The search budget counts precisely the vectors in the sum.
This module also derives a uniform numerical exponent for the comparison. -/
namespace EP634
open Box Opt

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- The Boolean uses only the integer numerator and a strict integer inequality. -/
def passes (q : MvPolynomial ι ℤ) (A : ℕ) (a : Candidates q A) : Bool :=
  let U := radius q A
  let p := scaled q (scale q A)
  let M := mesh p U
  decide (numerator p M (fun i => ((a i).val:ℤ) - (U:ℤ)*M) <
    2*(U:ℤ)*(M:ℤ)^p.totalDegree)

theorem exact_budget (q : MvPolynomial ι ℤ) (A : ℕ) :
    (hits (scaled q (scale q A)) (radius q A), cost q A) =
      ((Finset.univ.filter (fun a : Candidates q A => passes q A a = true)).card,
       (Finset.univ : Finset (Candidates q A)).card) := by
  refine Prod.ext ?_ ?_
  · simp only [Prod.fst, passes, decide_eq_true_eq, hits, ← Finset.sum_filter,
      Finset.sum_const,smul_eq_mul,mul_one]
    rfl
  · exact (cost_card q A).trans Finset.card_univ.symm

theorem witness_iff (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧
      ∃ a, passes (Slim.slimPoly n) (rootCap (system (Slim.slimPoly n))) a = true := by
  rw [compact_iff]
  generalize Slim.slimPoly n = q
  have h := congrArg Prod.fst (exact_budget q (rootCap (system q)))
  change fineCount q = _ at h
  rw [h]
  simp only [Finset.card_pos,Finset.Nonempty,Finset.mem_filter,Finset.mem_univ,true_and]

private theorem lower_exponent {r j : ℕ} (hr : 14 ≤ r) (hj : 2^(r+2) ≤ j) :
    917462 ≤ (j-3)*r := by
  have h : 65536 ≤ j := (Nat.pow_le_pow_right (by decide : 0 < 2)
      (show 16 ≤ r+2 by omega)).trans hj
  exact Nat.mul_le_mul (show 65533 ≤ j-3 by omega) hr

private theorem transfer {a b j k : ℕ} (h : j ≤ k) (h2 : 2^k * a ≤ b) : 2^j * a ≤ b :=
  le_trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide : 0 < 2) h)) h2

/-- For every positive n, even the uniform numerical comparison is far
stronger than a hundredfold reduction. It concerns the dense grid only. -/
theorem uniform_gain {n : ℕ} (hn : 0 < n) :
    2^917462 * selectedCost n ≤ baseCost (Exec.cubic n) := by
  have hk := index_ge (Exec.cubic n)
  rw [variable_count] at hk
  have he := lower_exponent (by omega) hk
  exact transfer he (selected_gain n).2

theorem positive_case {n : ℕ} (hn : 0 < n) :
    (OrdinaryTiling n ↔ 0 < selectedCount n) ∧
    2^917462 * selectedCost n ≤ baseCost (Exec.cubic n) ∧
    0 < selectedCost n := by
  refine ⟨(strong_classification n).trans (and_iff_right hn),uniform_gain hn,?_⟩
  rw [selected_min]
  exact lt_min (pow_pos (Nat.succ_pos _) _) (pow_pos (Nat.succ_pos _) _)

end EP634
