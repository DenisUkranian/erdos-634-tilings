import EP634.TernaryPlan
import EP634.TernaryIndex

/-!
A test with only binom(3(n+1), n) * 12^n polynomial indices.
Their number is at most 4 * 81^n. Each has the bounds of the
seven-variable theorem. The code verifier uses a single natural number.
-/
namespace EP634.Ordered
open EP634.Plane EP634.Box
variable {n : ℕ}
abbrev Index (n : ℕ) := Fin (Code.count n)

theorem count_bound (n : ℕ) : Code.count n ≤ 4 * 81^n := by
  simpa only [Code.card_plan,Code.count] using Code.plan_le n

theorem count_old (n : ℕ) : Code.count n ≤ 144^n := by
  simpa only [Code.card_plan,Code.count] using Code.plan_le_ticket n

theorem gain {n : ℕ} (hn : 11 ≤ n) : 100 * Code.count n < 144^n := by
  refine lt_of_le_of_lt (Nat.mul_le_mul_left 100 (count_bound n)) ?_
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [pow_add,pow_add,← mul_assoc,← mul_assoc]
  exact Nat.mul_lt_mul_of_lt_of_le (by decide) (Nat.pow_le_pow_left (by decide) k)
    (by positivity)

@[noinline, nospecialize] def polynomial (n : ℕ) (i : Index n) :=
  Code.planPoly (Code.planAt n i)

theorem real_iff (n : ℕ) : OrdinaryTiling n ↔ 0 < n ∧
    ∃ (i : Index n) (r : Fin 7 → ℝ),
      MvPolynomial.eval₂ (Int.castRingHom ℝ) r (polynomial n i) = 0 := by
  rw [Code.plan_real]
  refine and_congr Iff.rfl ⟨?_,?_⟩
  · rintro ⟨p,r,hp⟩
    obtain ⟨i,rfl⟩ := Code.planAt_surjective n p
    exact ⟨i,r,hp⟩
  · rintro ⟨i,r,hi⟩
    exact ⟨Code.planAt n i,r,hi⟩

theorem bounds (i : Index n) :
    (polynomial n i).totalDegree ≤ Code.degBound n ∧
    weight (polynomial n i) ≤ 2^Code.coeffBits n ∧
    (polynomial n i).support.card ≤ (7 + Code.degBound n).choose 7 := by
  obtain ⟨j,hj⟩ := Code.plan_polynomial (Code.planAt n i)
  rw [polynomial,hj]
  exact ⟨Code.testPoly_degree j,Code.testPoly_weight j,Code.testPoly_support j⟩

def total (n : ℕ) : ℕ := ∑ i : Index n, fineCount (polynomial n i)

theorem sum_iff (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ 0 < total n := by
  rw [real_iff,total]
  refine and_congr Iff.rfl ?_
  simp only [← fineCount_iff (ι:=Fin 7) _ (by simp)]
  constructor
  · rintro ⟨i,hi⟩
    exact Finset.sum_pos' (fun _ _ => Nat.zero_le _) ⟨i,Finset.mem_univ _,hi⟩
  · intro h
    by_contra! hh
    have he := Finset.sum_eq_zero (s:=Finset.univ) (fun i _ => Nat.eq_zero_of_le_zero (hh i))
    exact (ne_of_gt h) he

def check (n : ℕ) : Bool := quick n || (decide (0 < n) && decide (0 < total n))

theorem check_iff (n : ℕ) : check n = true ↔ OrdinaryTiling n := by
  rw [check,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,decide_eq_true_eq,← sum_iff]
  exact ⟨fun h => h.elim (fun hq => (ordinary_iff n).mpr (quick_sound hq)) id, Or.inr⟩

theorem size_le (i : Index n) : Code.size (polynomial n i) ≤ 2^Code.bits n := by
  obtain ⟨j,hj⟩ := Code.plan_polynomial (Code.planAt n i)
  rw [polynomial,hj]
  exact Code.size_le j

@[noinline, nospecialize] def accepts (n : ℕ) (i : Index n) (x : Code.Digits n) : Bool :=
  let q := polynomial n i
  Code.withLimit (passes q (rootCap (system q))) x

theorem accepts_iff (i : Index n) :
    (∃ x : Code.Digits n, accepts n i x = true) ↔
    ∃ a, passes (polynomial n i) (rootCap (system (polynomial n i))) a = true :=
  Code.withLimit_iff (passes _ _) (size_le i)

theorem grid_iff (n : ℕ) : OrdinaryTiling n ↔
    0 < n ∧ ∃ (i : Index n) (x : Code.Digits n), accepts n i x = true := by
  rw [real_iff]
  refine and_congr Iff.rfl (exists_congr fun i => ?_)
  exact (Code.fine_witness _ (by simp)).trans (accepts_iff i).symm

end EP634.Ordered
