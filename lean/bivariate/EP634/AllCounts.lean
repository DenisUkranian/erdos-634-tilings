import EP634.Criterion

/-!
A single bounded natural-number certificate. The code is the quotient and
the seven base-(2^bits) digits are read from the remainder, low digit first.
-/
namespace EP634.Code
open Plane
variable {n : ℕ}

def limit (n : ℕ) := 144^n * (2^bits n)^7

def splitIndex (n : ℕ) : Fin (limit n) ≃ Index n × Digits n :=
  finProdFinEquiv.symm.trans (Equiv.prodCongr (Equiv.refl _) finFunctionFinEquiv.symm)

theorem quotient (j : Fin (limit n)) :
    ((splitIndex n j).1).val = j.val / ((2^bits n)^7) := rfl

theorem digit (j : Fin (limit n)) (k : Fin 7) :
    ((splitIndex n j).2 k).val =
      j.val % ((2^bits n)^7) / (2^bits n)^k.val % (2^bits n) := rfl

@[noinline, nospecialize] def verify (n j : ℕ) : Bool :=
  if h : j < limit n then
    let a := splitIndex n ⟨j,h⟩
    accepts n a.1 a.2
  else false

theorem certificate (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ ∃ j < limit n, verify n j = true := by
  rw [eight_integers]
  refine and_congr Iff.rfl ⟨?_,?_⟩
  · rintro ⟨i,x,hx⟩
    obtain ⟨y,hy⟩ := (splitIndex n).surjective (i,x)
    refine ⟨y.val,y.isLt,?_⟩
    rw [verify,dif_pos y.isLt]
    change accepts n (splitIndex n y).1 (splitIndex n y).2 = true
    rw [hy]
    exact hx
  · rintro ⟨j,hj,hv⟩
    rw [verify,dif_pos hj] at hv
    exact ⟨(splitIndex n ⟨j,hj⟩).1, (splitIndex n ⟨j,hj⟩).2,hv⟩

theorem limit_le (n : ℕ) : limit n ≤ 2^(8*n + 7*bits n) := by
  rw [limit,pow_add,pow_mul, Nat.mul_comm 7, pow_mul]
  exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide : 144 ≤ 2^8) _)

def witnessBits (n : ℕ) := 8*n + 7*bits n
def constant := 8 + 7*c₀

theorem witnessBits_le (n : ℕ) : witnessBits n ≤ constant*(n+1)^34 := by
  have hn : n ≤ (n+1)^34 :=
    (Nat.le_succ _).trans (Nat.le_self_pow (by decide) _)
  rw [witnessBits,constant,Nat.add_mul,Nat.mul_assoc 7]
  exact Nat.add_le_add (Nat.mul_le_mul_left _ hn) (Nat.mul_le_mul_left _ (bits_le n))

theorem polynomial_certificate (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ ∃ j < 2^(constant*(n+1)^34), verify n j = true := by
  rw [certificate]
  refine and_congr Iff.rfl ⟨?_,?_⟩
  · rintro ⟨j,hj,hv⟩
    exact ⟨j,hj.trans_le ((limit_le n).trans
      (Nat.pow_le_pow_right (by decide) (witnessBits_le n))),hv⟩
  · rintro ⟨j,_,hv⟩
    by_cases hj : j < limit n
    · exact ⟨j,hj,hv⟩
    · rw [verify,dif_neg hj] at hv
      exact False.elim (Bool.false_ne_true hv)

def base (n : ℕ) : Bool := testPrimitive decide634 n

theorem base_iff (n : ℕ) : base n = true ↔ Primitive n :=
  testPrimitive_iff decide634 (fun d => (decide634_iff d).trans (ordinary_iff d)) n

theorem square_progressions (n : ℕ) : OrdinaryTiling n ↔
    ∃ d : ℕ, base d = true ∧ ∃ k : ℕ, 0 < k ∧ n = d*k^2 := by
  rw [ordinary_iff]
  simp only [base_iff]
  exact primitive_generates n

theorem least {A : Set ℕ} (h : ∀ n, OrdinaryTiling n ↔
    ∃ d ∈ A, ∃ k : ℕ, 0 < k ∧ n = d*k^2) : {d | base d = true} ⊆ A := by
  intro d hd
  exact primitive_least (fun n => (ordinary_iff n).symm.trans (h n)) ((base_iff d).mp hd)

theorem infinite : Set.Infinite {d | base d = true} := by
  have h : {d | base d = true} = primitiveSet := Set.ext base_iff
  rw [h]
  exact primitive_infinite

/-- Simultaneous, unconditional statements of the algebraic and integer tests. -/
theorem all_counts (n : ℕ) :
    (OrdinaryTiling n ↔ 0 < n ∧ ∃ j < limit n, verify n j = true) ∧
    limit n ≤ 2^(witnessBits n) ∧ witnessBits n ≤ constant * (n+1)^34 ∧
    (OrdinaryTiling n ↔ 0 < n ∧ ∃ (i : Fin (144^n)) (r : Fin 7 → ℝ),
      MvPolynomial.eval₂ (Int.castRingHom ℝ) r (testPoly n i) = 0) ∧
    (∀ i : Index n, (testPoly n i).totalDegree ≤ degBound n ∧
      Box.weight (testPoly n i) ≤ 2^coeffBits n ∧
      (testPoly n i).support.card ≤ (7 + degBound n).choose 7) ∧
    (decide634 n = true ↔ OrdinaryTiling n) ∧
    (OrdinaryTiling n ↔ ∃ d : ℕ, base d = true ∧ ∃ k : ℕ, 0 < k ∧ n = d*k^2) :=
  ⟨certificate n,limit_le n,witnessBits_le n,testPoly_real n,
   fun i => ⟨testPoly_degree i,testPoly_weight i,testPoly_support i⟩,
   decide634_iff n,square_progressions n⟩

end EP634.Code
