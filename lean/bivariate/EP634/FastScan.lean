import EP634.Final

/-!
A counted, executable shortcut for the arithmetic cases of EP634.
A trial tests one scaled square or one pair (a, floor(sqrt(n-a²))).
The comparison below concerns the size of the old search rectangle.
It makes no timing claim about either short-circuiting implementation.
-/

namespace EP634
open Plane

private def scaledTest (n d : ℕ) : Bool :=
  decide (n = d * (n / d).sqrt ^ 2)

private theorem scaledTest_iff (n d : ℕ) (hd : 0 < d) :
    scaledTest n d = true ↔ ∃ k ≤ n, n = d * k ^ 2 := by
  rw [scaledTest, decide_eq_true_eq]
  constructor
  · exact fun h => ⟨_, (Nat.sqrt_le_self _).trans (Nat.div_le_self n d), h⟩
  · rintro ⟨k, _, rfl⟩
    rw [Nat.mul_div_cancel_left _ hd, pow_two, Nat.sqrt_eq, pow_two]

private def admissible8 (n : ℕ) : Bool :=
  decide (n % 8 ≠ 3 ∧ n % 8 ≠ 6 ∧ n % 8 ≠ 7)

private theorem admissible8_sum (a b : ℕ) : admissible8 (a ^ 2 + b ^ 2) = true := by
  have sq (x : ℕ) : x ^ 2 % 8 = 0 ∨ x ^ 2 % 8 = 1 ∨ x ^ 2 % 8 = 4 := by
    rw [pow_two, Nat.mul_mod]
    have h : ∀ y : Fin 8, y.val * y.val % 8 = 0 ∨ y.val * y.val % 8 = 1 ∨
        y.val * y.val % 8 = 4 := by decide
    exact h ⟨x % 8, Nat.mod_lt _ (by decide)⟩
  rw [admissible8, decide_eq_true_eq, Nat.add_mod]
  have ha := sq a
  have hb := sq b
  omega

private def pairTest (n a : ℕ) : Prop :=
  n = a ^ 2 + (n - a ^ 2).sqrt ^ 2

private instance (n a : ℕ) : Decidable (pairTest n a) := by
  unfold pairTest
  infer_instance

/-- Test the smaller summand first in the sense a ≤ b. The counter includes
all trials already performed by the caller. -/
private def scanPairs (n : ℕ) : ℕ → ℕ → Bool × ℕ
  | 0, used => (false, used)
  | k+1, used =>
    if pairTest n k then (true, used+1) else scanPairs n k (used+1)

private theorem scanPairs_iff (n k used : ℕ) :
    (scanPairs n k used).1 = true ↔ ∃ a < k, pairTest n a := by
  induction k generalizing used with
  | zero => simp [scanPairs]
  | succ k ih =>
    rw [scanPairs]
    split
    · exact iff_of_true rfl ⟨k, Nat.lt_succ_self k, by assumption⟩
    · rw [ih]
      constructor
      · rintro ⟨a, ha, h⟩
        exact ⟨a, by omega, h⟩
      · rintro ⟨a, ha, h⟩
        have hne : a ≠ k := by rintro rfl; contradiction
        exact ⟨a, by omega, h⟩

private theorem scanPairs_le (n k used : ℕ) :
    (scanPairs n k used).2 ≤ used + k := by
  induction k generalizing used with
  | zero => simp [scanPairs]
  | succ k ih =>
    rw [scanPairs]
    split
    · simp only
      omega
    · exact (ih (used + 1)).trans (by omega)

private theorem ordered_pair {n a b : ℕ} (h : n = a ^ 2 + b ^ 2) (hab : a ≤ b) :
    ∃ x < (n / 2).sqrt + 1, pairTest n x := by
  refine ⟨a, ?_, ?_⟩
  · rw [Nat.lt_succ_iff, Nat.le_sqrt, Nat.le_div_iff_mul_le (by decide : 0 < 2)]
    nlinarith [Nat.pow_le_pow_left hab 2]
  · unfold pairTest
    rw [h, Nat.add_sub_cancel_left, pow_two b, Nat.sqrt_eq, pow_two b]

private theorem scan_squares (n : ℕ) :
    (scanPairs n ((n / 2).sqrt + 1) 2).1 = true ↔
      ∃ a ≤ n, ∃ b ≤ n, n = a ^ 2 + b ^ 2 := by
  rw [scanPairs_iff]
  constructor
  · rintro ⟨a, ha, h⟩
    exact ⟨a, (Nat.lt_succ_iff.mp ha).trans
      ((Nat.sqrt_le_self _).trans (Nat.div_le_self _ _)), _,
      (Nat.sqrt_le_self _).trans (Nat.sub_le n (a ^ 2)), h⟩
  · rintro ⟨a, _, b, _, h⟩
    rcases le_total a b with hab | hba
    · exact ordered_pair h hab
    · exact ordered_pair (h.trans (Nat.add_comm _ _)) hba

/-- Boolean shortcut and actual number of candidate trials on this input.
A negative answer leaves the full classification to the caller. -/
def quickReport (n : ℕ) : Bool × ℕ :=
  if n = 0 then (false, 0)
  else if scaledTest n 3 then (true, 1)
  else if scaledTest n 6 then (true, 2)
  else if admissible8 n then scanPairs n ((n / 2).sqrt + 1) 2
  else (false, 2)

def quick (n : ℕ) : Bool := (quickReport n).1

theorem quick_eq (n : ℕ) : quick n = easy n := by
  rw [Bool.eq_iff_iff, quick, quickReport, easy, decide_eq_true_eq]
  split
  · subst n
    simp
  · have hn : 0 < n := by omega
    rw [and_iff_right hn]
    split
    · rename_i h
      obtain ⟨k, hk, he⟩ := (scaledTest_iff n 3 (by decide)).mp h
      exact iff_of_true rfl (Or.inr ⟨k, hk, Or.inl he⟩)
    · rename_i h3
      split
      · rename_i h
        obtain ⟨k, hk, he⟩ := (scaledTest_iff n 6 (by decide)).mp h
        exact iff_of_true rfl (Or.inr ⟨k, hk, Or.inr he⟩)
      · rename_i h6
        have noScale : ¬ (∃ k ≤ n, n = 3 * k ^ 2 ∨ n = 6 * k ^ 2) := by
          rintro ⟨k, hk, he | he⟩
          · exact h3 ((scaledTest_iff n 3 (by decide)).mpr ⟨k, hk, he⟩)
          · exact h6 ((scaledTest_iff n 6 (by decide)).mpr ⟨k, hk, he⟩)
        rw [or_iff_left noScale]
        split
        · exact scan_squares n
        · rename_i h8
          refine iff_of_false (by decide) ?_
          rintro ⟨a, _, b, _, he⟩
          exact h8 (he.symm ▸ admissible8_sum a b)

theorem quick_sound {n : ℕ} (h : quick n = true) : Tileable n :=
  easy_sound ((quick_eq n).symm.trans h)

def quickCheck (n : ℕ) : Bool := quick n || classify n

theorem quickCheck_iff (n : ℕ) : quickCheck n = true ↔ Tileable n := by
  rw [quickCheck, quick_eq]
  exact check_iff n

theorem quick_trials_le (n : ℕ) : (quickReport n).2 ≤ (n / 2).sqrt + 3 := by
  unfold quickReport
  split_ifs <;> first
    | (simp only; omega)
    | exact (scanPairs_le _ _ _).trans (by omega)

/-- Including both scaled-square trials, the search budget is at most
one thousandth of the original pair rectangle for every n ≥ 100. -/
theorem quick_budget_thousand {n : ℕ} (hn : 100 ≤ n) :
    1000 * ((n / 2).sqrt + 3) ≤ (n + 1) ^ 2 := by
  have hs : 10 * ((n / 2).sqrt + 3) ≤ n := by
    by_cases h : (n / 2).sqrt ≤ 7
    · omega
    · have h8 : 8 ≤ (n / 2).sqrt := by omega
      have h2 := Nat.sqrt_le (n / 2)
      have hu : 2 * ((n / 2).sqrt * (n / 2).sqrt) ≤ n := by omega
      nlinarith [Nat.mul_le_mul_right (n / 2).sqrt h8]
  nlinarith [Nat.mul_le_mul_right n hn]

theorem quick_trials_thousand {n : ℕ} (hn : 100 ≤ n) :
    1000 * (quickReport n).2 ≤ (n + 1) ^ 2 :=
  (Nat.mul_le_mul_left _ (quick_trials_le n)).trans (quick_budget_thousand hn)

end EP634
