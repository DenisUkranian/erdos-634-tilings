import EP634.Ordinary
import EP634.SlimIff
import EP634.Savings
import EP634.Reduced
import EP634.FastScan

/-!
# A bounded integer test with explicit grid-size guarantees
The search budgets below count summands. They do not model bit cost.
-/
namespace EP634
open Plane Box

variable {ι : Type} [Fintype ι] [DecidableEq ι]

@[noinline, nospecialize] def fineCount (q : MvPolynomial ι ℤ) : ℕ :=
  let A := rootCap (system q)
  Opt.hits (scaled q (scale q A)) (radius q A)

@[noinline, nospecialize] def fineCost (q : MvPolynomial ι ℤ) := cost q (rootCap (system q))
@[noinline, nospecialize] def baseCost (q : MvPolynomial ι ℤ) := cost q (ceilingCap (system q))

theorem fineCount_iff (q : MvPolynomial ι ℤ) (h : 5 ≤ Fintype.card ι) :
    0 < fineCount q ↔ ∃ x : ι → ℝ, MvPolynomial.eval₂ (Int.castRingHom ℝ) x q = 0 :=
  (Opt.hits_iff _ _).trans (rootGrid_iff q h le_rfl)

theorem compare_counts (q : MvPolynomial ι ℤ) (h : 5 ≤ Fintype.card ι) :
    (0 < fineCount q ↔ 0 < count q) ∧
    100 * fineCost q < baseCost q ∧
    2^((powerIndex q - 3)*Fintype.card ι) * fineCost q ≤ baseCost q :=
  ⟨(fineCount_iff q h).trans (count_iff q).symm,
    grid_hundred q h (rootCap_le _),grid_gain q (rootCap_le _)⟩

theorem compact_iff (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ 0 < fineCount (Slim.slimPoly n) := by
  rw [ordinary_iff, Slim.tileable_iff_slim]
  exact and_congr_right fun hn => (fineCount_iff _ (by rw [Slim.card_key]; omega)).symm

theorem original_iff (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ 0 < fineCount (Exec.cubic n) := by
  rw [ordinary_iff, classification, score]
  exact and_congr Iff.rfl (compare_counts _ (by rw [variable_count]; omega)).1.symm

def useCompact (n : ℕ) := decide (fineCost (Slim.slimPoly n) ≤ fineCost (Exec.cubic n))

def selectedCount (n : ℕ) :=
  if useCompact n then fineCount (Slim.slimPoly n) else fineCount (Exec.cubic n)

def selectedCost (n : ℕ) :=
  if useCompact n then fineCost (Slim.slimPoly n) else fineCost (Exec.cubic n)

theorem selected_min (n : ℕ) :
    selectedCost n = min (fineCost (Slim.slimPoly n)) (fineCost (Exec.cubic n)) := by
  simp only [selectedCost, useCompact, decide_eq_true_eq, min_def]

theorem strong_classification (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ 0 < selectedCount n := by
  unfold selectedCount
  split
  · exact compact_iff n
  · exact original_iff n

theorem selected_gain (n : ℕ) :
    100 * selectedCost n < baseCost (Exec.cubic n) ∧
    2^((powerIndex (Exec.cubic n) - 3)*(7*(n+1))) * selectedCost n ≤ baseCost (Exec.cubic n) := by
  have he := (compare_counts (Exec.cubic n) (by rw [variable_count]; omega)).2
  rw [variable_count] at he
  have h := (selected_min n).le.trans (min_le_right _ _)
  exact ⟨lt_of_le_of_lt (Nat.mul_le_mul_left _ h) he.1,(Nat.mul_le_mul_left _ h).trans he.2⟩

theorem compact_gain {n : ℕ} (hn : 0 < n) :
    100 * selectedCost n < baseCost (Slim.slimPoly n) := by
  have h := (selected_min n).le.trans (min_le_left _ _)
  exact lt_of_le_of_lt (Nat.mul_le_mul_left _ h)
    (compare_counts _ (by rw [Slim.card_key]; omega)).2.1

def strongCheck (n : ℕ) : Bool :=
  quick n || (decide (0 < n) && decide (0 < selectedCount n))

theorem strongCheck_iff (n : ℕ) : strongCheck n = true ↔ OrdinaryTiling n := by
  rw [strongCheck,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,decide_eq_true_eq,
    ← strong_classification]
  exact ⟨fun h => h.elim (fun hq => (ordinary_iff n).mpr (quick_sound hq)) id, Or.inr⟩

def strongSeed (n : ℕ) := testPrimitive strongCheck n

theorem strongSeed_iff (d : ℕ) : strongSeed d = true ↔ Primitive d :=
  testPrimitive_iff strongCheck (fun n => (strongCheck_iff n).trans (ordinary_iff n)) d

theorem ordinary_quadratic (n : ℕ) : OrdinaryTiling n ↔
    ∃ d : ℕ, strongSeed d = true ∧ ∃ k : ℕ, 0 < k ∧ n = d*k^2 := by
  rw [ordinary_iff]
  simp only [strongSeed_iff]
  exact primitive_generates n

theorem ordinary_least {A : Set ℕ} (h : ∀ n, OrdinaryTiling n ↔
    ∃ d ∈ A, ∃ k : ℕ, 0 < k ∧ n = d*k^2) :
    {d | strongSeed d = true} ⊆ A := by
  intro d hd
  exact primitive_least (fun n => (ordinary_iff n).symm.trans (h n)) ((strongSeed_iff d).mp hd)

theorem strongSeed_infinite : Set.Infinite {d | strongSeed d = true} := by
  have h : {d | strongSeed d = true} = primitiveSet := Set.ext strongSeed_iff
  rw [h]
  exact primitive_infinite

/-- Single public statement including the geometric input, executable
classification, the size of the search, and the smaller polynomial. -/
theorem full_chain (n : ℕ) :
    (strongCheck n = true ↔ OrdinaryTiling n) ∧
    (OrdinaryTiling n ↔ 0 < n ∧ 0 < selectedCount n) ∧
    (OrdinaryTiling n ↔ 0 < n ∧ 0 < fineCount (Slim.slimPoly n)) ∧
    Fintype.card (Slim.Key n) = 6*n+3 ∧
    (Slim.slimPoly n).totalDegree ≤ 18*(n+1) ∧
    100 * selectedCost n < baseCost (Exec.cubic n) ∧
    (OrdinaryTiling n ↔ ∃ d : ℕ, strongSeed d = true ∧ ∃ k : ℕ, 0 < k ∧ n = d*k^2) :=
  ⟨strongCheck_iff n,strong_classification n,compact_iff n,Slim.card_key n,
    Slim.degree_slim n,(selected_gain n).1,ordinary_quadratic n⟩

end EP634
