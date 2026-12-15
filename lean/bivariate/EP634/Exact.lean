import EP634.Ordered

/-! Complete criteria using the ordered traversal and a single bounded integer. -/
namespace EP634.Ordered
open EP634.Plane
variable {n : ℕ}

def limit (n : ℕ) := Code.count n * (2^Code.bits n)^7

def splitIndex (n : ℕ) : Fin (limit n) ≃ Index n × Code.Digits n :=
  finProdFinEquiv.symm.trans (Equiv.prodCongr (Equiv.refl _) finFunctionFinEquiv.symm)

theorem quotient (j : Fin (limit n)) :
    ((splitIndex n j).1).val = j.val / ((2^Code.bits n)^7) := rfl

theorem digit (j : Fin (limit n)) (k : Fin 7) :
    ((splitIndex n j).2 k).val =
      j.val % ((2^Code.bits n)^7) / (2^Code.bits n)^k.val % (2^Code.bits n) := rfl

@[noinline, nospecialize] def verify (n j : ℕ) : Bool :=
  if h : j < limit n then
    let a := splitIndex n ⟨j,h⟩
    accepts n a.1 a.2
  else false

theorem certificate (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ ∃ j < limit n, verify n j = true := by
  rw [grid_iff]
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


theorem limit_le (n : ℕ) : limit n ≤ 2^Code.witnessBits n :=
  (Nat.mul_le_mul_right _ (count_old n)).trans (Code.limit_le n)

theorem gain_2875 : 10^717 * Code.count 2875 < 144^2875 := by
  refine lt_of_le_of_lt (Nat.mul_le_mul_left _ (count_bound 2875)) ?_
  decide +kernel

def base (n : ℕ) : Bool := testPrimitive check n

theorem base_iff (n : ℕ) : base n = true ↔ Primitive n :=
  testPrimitive_iff check (fun d => (check_iff d).trans (ordinary_iff d)) n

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


/-- Simultaneous geometric, polynomial, and integer characterizations.
Every quantifier over codes is explicitly bounded. -/
theorem classification (n : ℕ) :
    (OrdinaryTiling n ↔ 0 < n ∧ ∃ j < limit n, verify n j = true) ∧
    limit n ≤ 2^(Code.witnessBits n) ∧
    Code.witnessBits n ≤ Code.constant*(n+1)^34 ∧
    (OrdinaryTiling n ↔ 0 < n ∧ ∃ (i : Index n) (r : Fin 7 → ℝ),
      MvPolynomial.eval₂ (Int.castRingHom ℝ) r (polynomial n i) = 0) ∧
    (∀ i : Index n, (polynomial n i).totalDegree ≤ Code.degBound n ∧
      Box.weight (polynomial n i) ≤ 2^Code.coeffBits n ∧
      (polynomial n i).support.card ≤ (7 + Code.degBound n).choose 7) ∧
    Code.count n ≤ 4 * 81^n ∧ Code.count n ≤ 144^n ∧
    (11 ≤ n → 100 * Code.count n < 144^n) ∧
    (OrdinaryTiling n ↔ 0 < n ∧ 0 < total n) ∧
    (check n = true ↔ OrdinaryTiling n) ∧
    (OrdinaryTiling n ↔ ∃ d : ℕ, base d = true ∧ ∃ k : ℕ, 0 < k ∧ n = d*k^2) :=
  ⟨certificate n,limit_le n,Code.witnessBits_le n,real_iff n,bounds,
    count_bound n,count_old n,gain,sum_iff n,check_iff n,square_progressions n⟩

end EP634.Ordered
