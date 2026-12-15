import EP634.Bivariate
import EP634.ShortGrid
import EP634.BitTwo

/-! A finite two-coordinate integer test. No real-valued predicate is
evaluated by the verifier. -/
namespace EP634.Structure
open MvPolynomial Box
variable {n : ℕ}

def bits (n : ℕ) := bitTwo (Two.degBound n) (Two.coeffBits n)
def radixBound (n : ℕ) := 2^bits n
abbrev Digits (n : ℕ) := Fin 2 → Fin (radixBound n)

theorem bits_le (n : ℕ) : bits n ≤ bitTwo 9500000 11500000 * (n+1)^15 :=
  bitTwo_growth (n:=n) le_rfl le_rfl

theorem size_le {M : Four.Mat} (h : M ∈ matrices n)
    (i : Ordered.Index n) :
    let p := equation n M i
    radix p (shortCap (system p)) ≤ radixBound n :=
  radix_bits_two _ (by simp) (eq_bounds h i).1 (eq_bounds h i).2

@[noinline, nospecialize] def accepts (n : ℕ) (M : Four.Mat)
    (i : Ordered.Index n) (d : Digits n) : Bool :=
  let p := equation n M i
  Code.withLimit (passes p (shortCap (system p))) d

private theorem pass_iff {ι : Type} [Fintype ι] [DecidableEq ι] (p : MvPolynomial ι ℤ) (A : ℕ) :
    0 < Opt.hits (scaled p (scale p A)) (radius p A) ↔
    ∃ a, passes p A a = true := by
  have h := congrArg Prod.fst (exact_budget p A)
  change Opt.hits (scaled p (scale p A)) (radius p A) = _ at h
  rw [h]
  simp only [Finset.card_pos,Finset.Nonempty,Finset.mem_filter,Finset.mem_univ,true_and]

theorem small_grid (p : Two.P2) :
    (∃ y, eval₂ (Int.castRingHom ℝ) y p = 0) ↔
      ∃ a, passes p (shortCap (system p)) a = true := by
  let A := shortCap (system p)
  have hh : 0 < Opt.hits (scaled p (scale p A)) (radius p A) ↔
      ∃ y, eval₂ (Int.castRingHom ℝ) y p = 0 :=
    (Opt.hits_iff _ _).trans (shortGrid_iff p (by simp) le_rfl)
  exact hh.symm.trans (pass_iff p A)

theorem grid_iff (n : ℕ) : OrdinaryTiling n ↔
    0 < n ∧ ∃ M ∈ matrices n, ∃ (i : Ordered.Index n) (a : Digits n),
      accepts n M i a = true := by
  rw [two_iff]
  refine and_congr Iff.rfl (exists_congr fun M => and_congr_right fun hM =>
    exists_congr fun i => ?_)
  exact (small_grid _).trans (Code.withLimit_iff (passes _ _) (size_le hM i)).symm

def total (n : ℕ) : ℕ :=
  ∑ M ∈ matrices n, ∑ i : Ordered.Index n,
    let p := equation n M i
    let A := shortCap (system p)
    Opt.hits (scaled p (scale p A)) (radius p A)

private theorem positive {α : Type} (s : Finset α) (f : α → ℕ) :
    0 < ∑ i ∈ s, f i ↔ ∃ i ∈ s, 0 < f i := by
  constructor
  · intro h
    by_contra! hh
    exact h.ne' (Finset.sum_eq_zero fun i hi => Nat.eq_zero_of_le_zero (hh i hi))
  · intro h
    exact Finset.sum_pos' (fun _ _ => Nat.zero_le _) h

theorem sum_iff (n : ℕ) : OrdinaryTiling n ↔ 0 < n ∧ 0 < total n := by
  rw [two_iff,total]
  have he (p : Two.P2) :
      0 < Opt.hits (scaled p (scale p (shortCap (system p)))) (radius p (shortCap (system p))) ↔
        ∃ y, eval₂ (Int.castRingHom ℝ) y p = 0 :=
    (Opt.hits_iff _ _).trans (shortGrid_iff p (by simp) le_rfl)
  simp only [positive,Finset.mem_univ,true_and,he]

def check (n : ℕ) : Bool := quick n || (decide (0 < n) && decide (0 < total n))

theorem check_iff (n : ℕ) : check n = true ↔ OrdinaryTiling n := by
  rw [check,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,decide_eq_true_eq,← sum_iff]
  exact ⟨fun h => h.elim (fun hq => (ordinary_iff n).mpr (quick_sound hq)) id, Or.inr⟩

end EP634.Structure
