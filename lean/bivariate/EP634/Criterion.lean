import EP634.SevenIff
import EP634.QuadraticWeight
import EP634.Digits
import EP634.BitSeven

/-! Uniform arithmetic recognition. The integer index uses at most 8n bits.
There are seven more integer coordinates, each with a polynomial bit bound. -/
namespace EP634.Code
open EP634.Box MvPolynomial
variable {n : ℕ}

def degBound (n : ℕ) := 20 * ((3*n+1)*(18*(n+1)))
def coeffBits (n : ℕ) := 21000*(n+1)^2
def bits (n : ℕ) := bitSeven (degBound n) (coeffBits n)
def c₀ : ℕ := bitSeven 1 1 * 22081^17

theorem bits_le (n : ℕ) : bits n ≤ c₀ * (n+1)^34 := by
  have hd : degBound n + coeffBits n + 1 ≤ 22081 * (n+1)^2 := by
    unfold degBound coeffBits
    nlinarith
  apply (bitSeven_growth _ _).trans
  apply (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hd 17)).trans
  rw [mul_pow,← pow_mul,← mul_assoc]
  exact le_rfl

abbrev Index (n : ℕ) := Fin (144^n)
abbrev Digits (n : ℕ) := Fin 7 → Fin (2^bits n)

@[noinline, nospecialize] def testPoly (n : ℕ) (i : Index n) :=
  fromTicket (ticketAt n i)

theorem testPoly_eq (i : Index n) :
    testPoly n i = sevenPoly (expand tag (ticketAt n i)) := fromTicket_eq _

theorem testPoly_degree (i : Index n) : (testPoly n i).totalDegree ≤ degBound n := by
  rw [testPoly_eq]
  exact degree_seven_poly _

theorem testPoly_weight (i : Index n) : weight (testPoly n i) ≤ 2^coeffBits n := by
  rw [testPoly_eq]
  exact weight_seven_poly_quadratic _

private theorem support_aux {ι : Type} [Fintype ι] [DecidableEq ι] (q : MvPolynomial ι ℤ)
    {D : ℕ} (h : q.totalDegree ≤ D) :
    q.support.card ≤ (Fintype.card ι + D).choose (Fintype.card ι) := by
  apply simplex_count
  intro d hd
  have hh := le_totalDegree hd
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at hh
  exact hh.trans h

theorem testPoly_support (i : Index n) :
    (testPoly n i).support.card ≤ (7 + degBound n).choose 7 := by
  have h := support_aux _ (testPoly_degree i)
  rw [Fintype.card_fin] at h
  exact h

theorem testPoly_real (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ ∃ (i : Index n) (r : Fin 7 → ℝ),
      eval₂ (Int.castRingHom ℝ) r (testPoly n i) = 0 := by
  rw [seven_iff]
  refine and_congr Iff.rfl ⟨?_,?_⟩
  · rintro ⟨w,x,h⟩
    obtain ⟨i,rfl⟩ := (ticketAt_bijective n).2 w
    exact ⟨i,x,h⟩
  · rintro ⟨i,x,h⟩
    exact ⟨ticketAt n i,x,h⟩

theorem fine_witness {ι : Type} [Fintype ι] [DecidableEq ι]
    (q : MvPolynomial ι ℤ) (hι : 5 ≤ Fintype.card ι) :
    (∃ r : ι → ℝ, eval₂ (Int.castRingHom ℝ) r q = 0) ↔
      ∃ a, passes q (rootCap (system q)) a = true := by
  rw [← fineCount_iff q hι]
  have h := congrArg Prod.fst (exact_budget q (rootCap (system q)))
  change fineCount q = _ at h
  rw [h]
  simp only [Finset.card_pos,Finset.Nonempty,Finset.mem_filter,Finset.mem_univ,true_and]

def size (q : MvPolynomial (Fin 7) ℤ) := radix q (rootCap (system q))

theorem size_le (i : Index n) : size (testPoly n i) ≤ 2^bits n :=
  radix_bits_seven _ (by simp) (testPoly_degree i) (testPoly_weight i)

def withLimit {ι : Type} [Fintype ι] {m b : ℕ}
    (f : (ι → Fin m) → Bool) (x : ι → Fin b) : Bool :=
  if h : ∀ j, (x j).val < m then f (fun j => ⟨(x j).val,h j⟩) else false

theorem withLimit_iff {ι : Type} [Fintype ι] {m b : ℕ}
    (f : (ι → Fin m) → Bool) (h : m ≤ b) :
    (∃ x : ι → Fin b, withLimit f x = true) ↔ ∃ a, f a = true := by
  constructor
  · rintro ⟨x,hx⟩
    unfold withLimit at hx
    split at hx
    · exact ⟨_,hx⟩
    · contradiction
  · rintro ⟨a,ha⟩
    let x := fun j => (⟨(a j).val,lt_of_lt_of_le (a j).isLt h⟩ : Fin b)
    have hh : ∀ j, (x j).val < m := fun j => (a j).isLt
    exact ⟨x,by rw [withLimit,dif_pos hh]; exact ha⟩

@[noinline, nospecialize] def accepts (n : ℕ) (i : Index n) (x : Digits n) : Bool :=
  let q := testPoly n i
  withLimit (passes q (rootCap (system q))) x

theorem accepts_iff (i : Index n) :
    (∃ x : Digits n, accepts n i x = true) ↔
    ∃ a, passes (testPoly n i) (rootCap (system (testPoly n i))) a = true :=
  withLimit_iff (passes _ _) (size_le i)

theorem eight_integers (n : ℕ) : OrdinaryTiling n ↔
    0 < n ∧ ∃ (i : Fin (144^n)) (x : Fin 7 → Fin (2^bits n)), accepts n i x = true := by
  rw [testPoly_real]
  refine and_congr Iff.rfl (exists_congr fun i => ?_)
  exact (fine_witness _ (by simp)).trans (accepts_iff i).symm

def total (n : ℕ) : ℕ := ∑ i : Index n, fineCount (testPoly n i)

theorem sum_criterion (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ 0 < total n := by
  rw [testPoly_real,total]
  refine and_congr Iff.rfl ?_
  simp only [← fineCount_iff (ι:=Fin 7) _ (by simp)]
  constructor
  · rintro ⟨i,hi⟩
    exact Finset.sum_pos' (fun _ _ => Nat.zero_le _) ⟨i,Finset.mem_univ _,hi⟩
  · intro h
    by_contra! hh
    have he := Finset.sum_eq_zero (s := Finset.univ) (fun i _ => Nat.eq_zero_of_le_zero (hh i))
    exact (ne_of_gt h) he

def decide634 (n : ℕ) : Bool := quick n || (decide (0 < n) && decide (0 < total n))

theorem decide634_iff (n : ℕ) : decide634 n = true ↔ OrdinaryTiling n := by
  rw [decide634,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,decide_eq_true_eq,
    ← sum_criterion]
  exact ⟨fun h => h.elim (fun hq => (ordinary_iff n).mpr (quick_sound hq)) id, Or.inr⟩

end EP634.Code
