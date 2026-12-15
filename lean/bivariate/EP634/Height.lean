import EP634.Matrix

/-!
A bound on the size of the relation that needs no matrix construction.
It uses the coefficient 1-norm and the precomputed degree box.
-/
namespace EP634.Box
open MvPolynomial

variable {ι : Type}

def weight (p : MvPolynomial ι ℤ) : ℕ :=
  ∑ e ∈ p.support, (p.coeff e).natAbs

theorem coeff_le_weight (p : MvPolynomial ι ℤ) (e : ι →₀ ℕ) :
    (p.coeff e).natAbs ≤ weight p := by
  by_cases h : p.coeff e = 0
  · simp [h]
  · exact Finset.single_le_sum (f := fun d => (p.coeff d).natAbs)
      (fun d _ => Nat.zero_le _) (mem_support_iff.mpr h)

private theorem restricted_weight (p : MvPolynomial ι ℤ) (s : Finset (ι →₀ ℕ)) :
    ∑ e ∈ s, (p.coeff e).natAbs ≤ weight p := by
  classical
  calc
    _ = ∑ e ∈ s ∩ p.support, (p.coeff e).natAbs := by
      symm
      apply Finset.sum_subset (Finset.inter_subset_left)
      intro e he hn
      have hz : p.coeff e = 0 := by
        by_contra hnz
        exact hn (Finset.mem_inter.mpr ⟨he,mem_support_iff.mpr hnz⟩)
      simp [hz]
    _ ≤ weight p := Finset.sum_le_sum_of_subset Finset.inter_subset_right

private theorem natAbs_sum {α : Type} (s : Finset α) (a : α → ℤ) :
    (∑ i ∈ s, a i).natAbs ≤ ∑ i ∈ s, (a i).natAbs := by
  rw [← Nat.cast_le (α := ℤ), Nat.cast_sum]
  simpa only [Int.natCast_natAbs] using Finset.abs_sum_le_sum_abs a s

theorem weight_sum {α : Type} (s : Finset α) (p : α → MvPolynomial ι ℤ) :
    weight (∑ i ∈ s, p i) ≤ ∑ i ∈ s, weight (p i) := by
  let U := (∑ i ∈ s, p i).support
  calc
    _ ≤ ∑ e ∈ U, ∑ i ∈ s, ((p i).coeff e).natAbs := by
      unfold weight
      apply Finset.sum_le_sum
      intro e _
      rw [coeff_sum]
      exact natAbs_sum _ _
    _ ≤ _ := by
      rw [Finset.sum_comm]
      exact Finset.sum_le_sum fun i _ => restricted_weight (p i) U

private theorem weight_mono (d : ι →₀ ℕ) (a : ℤ) : weight (monomial d a) = a.natAbs := by
  classical
  by_cases h : a = 0
  · simp [weight,h]
  · simp [weight,support_monomial,h]

theorem weight_mul (p q : MvPolynomial ι ℤ) :
    weight (p*q) ≤ weight p * weight q := by
  have he : p*q = ∑ i ∈ p.support, ∑ j ∈ q.support,
      monomial (i+j) (p.coeff i * q.coeff j) := by
    conv_lhs => rw [p.as_sum,q.as_sum]
    simp only [Finset.sum_mul, Finset.mul_sum, monomial_mul]
    rw [Finset.sum_comm]
  rw [he]
  apply (weight_sum _ _).trans
  unfold weight
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _
  rw [Finset.mul_sum]
  apply (weight_sum _ _).trans
  apply Finset.sum_le_sum
  intro j _
  rw [weight_mono,Int.natAbs_mul]

theorem weight_pow (p : MvPolynomial ι ℤ) (k : ℕ) :
    weight (p^k) ≤ (weight p)^k := by
  induction k with
  | zero =>
    rw [pow_zero, pow_zero, MvPolynomial.one_def, weight_mono]
    exact le_rfl
  | succ k ih =>
    rw [pow_succ, pow_succ]
    exact (weight_mul _ _).trans (Nat.mul_le_mul_right _ ih)

theorem weight_prod {α : Type} (s : Finset α) (p : α → MvPolynomial ι ℤ) :
    weight (∏ i ∈ s, p i) ≤ ∏ i ∈ s, weight (p i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.prod_empty,Finset.prod_empty,MvPolynomial.one_def,weight_mono]
    exact le_rfl
  | @insert a s ha ih =>
    rw [Finset.prod_insert ha,Finset.prod_insert ha]
    exact (weight_mul _ _).trans (Nat.mul_le_mul_left _ ih)

variable [Fintype ι] (g : Option ι → MvPolynomial ι ℤ)

def maxWeight : ℕ := 1 + Finset.univ.sup (fun i => weight (g i))

def ceilingCap : ℕ := cap ((width g + 1) ^ (Fintype.card ι + 1))
    ((width g + 1) ^ (Fintype.card ι + 1))
    (maxWeight g ^ ((Fintype.card ι + 1) * width g))

variable [DecidableEq ι]

theorem height_le :
    height g ≤ maxWeight g ^ ((Fintype.card ι + 1) * width g) := by
  unfold height
  apply Finset.sup_le
  intro e _
  apply Finset.sup_le
  intro j _
  apply (coeff_le_weight _ _).trans
  rw [imageMon_eq]
  apply (weight_prod _ _).trans
  calc
    _ ≤ ∏ _i : Option ι, maxWeight g ^ width g := by
      apply Finset.prod_le_prod (fun _ _ => Nat.zero_le _)
      intro i _
      have hu : weight (g i) ≤ maxWeight g :=
        (Finset.le_sup (f := fun i => weight (g i)) (Finset.mem_univ i)).trans
          (Nat.le_add_left _ _)
      apply (weight_pow _ _).trans
      apply (Nat.pow_le_pow_left hu _).trans
      exact Nat.pow_le_pow_right (by unfold maxWeight; omega) (Nat.le_of_lt_succ (j i).isLt)
    _ = _ := by rw [Finset.prod_const,Finset.card_univ,Fintype.card_option,← pow_mul,Nat.mul_comm]

theorem limit_le : limit g ≤ ceilingCap g := by
  have hn : Fintype.card (Col g) = ((width g + 1) ^ (Fintype.card ι + 1)) := by
    unfold Col
    rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_option]
  have hm := Nat.le_of_lt (rows_lt g)
  unfold limit ceilingCap cap
  rw [← hn]
  apply Nat.add_le_add_right
  apply (Nat.pow_le_pow_left
    (Nat.add_le_add_right (Nat.mul_le_mul_left _ (height_le g)) _) _).trans
  exact Nat.pow_le_pow_right (Nat.succ_pos _) hm

end EP634.Box
