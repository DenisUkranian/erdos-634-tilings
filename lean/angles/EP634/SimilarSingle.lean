import EP634.SimilarRank

/-!
# A forced singleton boundary row

A positive eigenvector for an integer matrix with eigenvalue √n also
has eigenvalue n for its square. When every row of the square has an
off-diagonal entry, the two-row formula gives integral proportions for
the eigenvector, which is impossible for nonsquare n.
-/
noncomputable section
namespace EP634.Structure.Rep
open Code Heron
variable {n : ℕ} {x : Shape} {M : Table n}

private theorem obstruction (hns : ¬ ∃ k : ℕ, n = k^2) (a b : ℤ)
    (hb : (b:ℝ) ≠ 0) (he : (a:ℝ) = Real.sqrt n * b) : False := by
  have hz : a^2 = b^2*(n:ℤ) := by
    apply Int.cast_injective (α:=ℝ)
    push_cast
    rw [he,mul_pow,Real.sq_sqrt (by positivity),mul_comm]
  obtain ⟨k,hk⟩ := (Int.pow_dvd_pow_iff (k:=2) (by decide)).mp (show b^2 ∣ a^2 from ⟨_,hz⟩)
  have hk' : k^2 = (n:ℤ) := by
    rw [hk,mul_pow] at hz
    exact mul_left_cancel₀ (pow_ne_zero _ (Int.cast_ne_zero.mp hb)) hz
  exact hns ⟨k.natAbs,by rw [← Int.natAbs_pow,hk',Int.natAbs_natCast]⟩

private theorem no_integral (hns : ¬ ∃ k : ℕ, n = k^2)
    (hx : ∀ i, 0 < x i) (he : ∀ i, action M x i = Real.sqrt n * x i)
    (w : Fin 3 → ℤ) (t : ℝ) (ht : 0 < t) (hw : ∀ i, (w i : ℝ) = t * x i) : False := by
  apply obstruction hns (∑ j, ((M 0 j).val : ℤ) * w j) (w 0)
  · rw [hw]
    exact (mul_pos ht (hx 0)).ne'
  · simp only [Int.cast_sum,Int.cast_mul,Int.cast_natCast,hw]
    simp_rw [mul_left_comm ((M 0 _).val : ℝ) t]
    rw [← Finset.mul_sum]
    change t * action M x 0 = _
    rw [he,mul_left_comm]

private theorem diag_strict (P : Fin 3 → Fin 3 → ℕ) (hx : ∀ i, 0 < x i)
    (he : ∀ i, ∑ j, (P i j : ℝ) * x j = (n:ℝ)*x i)
    (hoff : ∀ i, ∃ j, j ≠ i ∧ 0 < P i j) (i : Fin 3) : (P i i : ℝ) < n := by
  obtain ⟨j,hj,hp⟩ := hoff i
  apply (mul_lt_mul_right (hx i)).mp
  rw [← he]
  have hle : ∑ k ∈ ({i,j} : Finset (Fin 3)), (P i k:ℝ)*x k ≤
      ∑ k, (P i k:ℝ)*x k :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun k _ _ =>
      mul_nonneg (Nat.cast_nonneg _) (hx k).le
  rw [Finset.sum_pair hj.symm] at hle
  exact lt_of_lt_of_le (lt_add_of_pos_right _ (mul_pos (by exact_mod_cast hp) (hx j))) hle

theorem sparse (hns : ¬ ∃ k : ℕ, n = k^2)
    (hx : ∀ i, 0 < x i) (he : ∀ i, action M x i = Real.sqrt n * x i)
    (P : Fin 3 → Fin 3 → ℕ)
    (hp : ∀ i, ∑ j, (P i j : ℝ) * x j = (n:ℝ)*x i) :
    ∃ i, ∀ j, j ≠ i → P i j = 0 := by
  by_contra! hn
  have hoff (i) : ∃ j, j ≠ i ∧ 0 < P i j := by
    obtain ⟨j,hj,h⟩ := hn i
    exact ⟨j,hj,Nat.pos_of_ne_zero h⟩
  let s := decide (0 < P 0 2)
  let e := order s
  let A : Fin 2 → Fin 3 → ℕ := fun i j => P (e i.castSucc) (e j)
  let B : Fin 2 → Fin 3 → ℝ := fun i j => A i j
  let y : Shape := x ∘ e
  have hp' : 0 < B 0 2 := by
    apply Nat.cast_pos.mpr
    by_cases h : 0 < P 0 2
    · have hs : s = true := decide_eq_true h
      simp only [A,e,hs]
      exact h
    · have hs : s = false := decide_eq_false h
      simp only [A,e,hs]
      change 0 < P 0 1
      obtain ⟨j,hj,h'⟩ := hoff 0
      have : j = 1 ∨ j = 2 := by omega
      rcases this with rfl | rfl
      · exact h'
      · contradiction
  have he' (i : Fin 2) : ∑ j, B i j * y j = (n:ℝ) * y i.castSucc := by
    rw [show y i.castSucc = x (e i.castSucc) from rfl,← hp]
    exact Equiv.sum_comp e (fun j => (P (e i.castSucc) j : ℝ) * x j)
  obtain ⟨t,ht,hw⟩ := cramer (A:=B) (y:=y) (fun j => hx (e j))
    (fun _ _ => Nat.cast_nonneg _) hp' (diag_strict P hx hp hoff (e 1)) he'
  let u : Fin 3 → ℤ := ![
    ((n:ℤ)-A 1 1)*A 0 2 + (A 0 1:ℤ)*A 1 2,
    ((n:ℤ)-A 0 0)*A 1 2 + (A 1 0:ℤ)*A 0 2,
    ((n:ℤ)-A 0 0)*((n:ℤ)-A 1 1) - (A 0 1:ℤ)*A 1 0]
  have hu (j) : (u j : ℝ) = vector n B j := by
    fin_cases j <;> simp [u,vector,B]
  apply no_integral hns hx he (u ∘ e.symm) t ht
  intro i
  simp [hu,hw,y]

def squared (M : Table n) (i j : Fin 3) := ∑ k, (M i k).val * (M k j).val

theorem squared_eq (he : ∀ i, action M x i = Real.sqrt n * x i) (i : Fin 3) :
    ∑ j, (squared M i j : ℝ)*x j = (n:ℝ)*x i := by
  simp only [squared,Nat.cast_sum,Nat.cast_mul,Finset.sum_mul,mul_assoc]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum]
  change ∑ k, ((M i k).val : ℝ)*action M x k = _
  simp_rw [he,mul_left_comm ((M i _).val:ℝ) (Real.sqrt n)]
  rw [← Finset.mul_sum]
  change Real.sqrt n * action M x i = _
  rw [he,← mul_assoc,Real.mul_self_sqrt (by positivity)]

theorem singleton_row (hns : ¬ ∃ k : ℕ, n = k^2)
    (hx : ∀ i, 0 < x i) (he : ∀ i, action M x i = Real.sqrt n * x i) :
    ∃ i j, i ≠ j ∧ Real.sqrt n * x i = ((M i j).val : ℝ)*x j := by
  obtain ⟨j,hj⟩ := sparse hns hx he (squared M) (squared_eq he)
  have hn : 0 < n := Nat.pos_of_ne_zero (fun h => hns ⟨0,by simp [h]⟩)
  have hpos : ∃ i, 0 < (M j i).val := by
    by_contra! h
    have h₀ : action M x j = 0 := by
      unfold action
      exact Finset.sum_eq_zero fun i _ => by rw [Nat.eq_zero_of_le_zero (h i),Nat.cast_zero,zero_mul]
    exact (mul_pos (Real.sqrt_pos.mpr (by exact_mod_cast hn)) (hx j)).ne' ((he j).symm.trans h₀)
  obtain ⟨i,hi⟩ := hpos
  have hsing : Real.sqrt n * x i = ((M i j).val:ℝ)*x j := by
    rw [← he,action,Finset.sum_eq_single j]
    · intro k _ hk
      have hl : (M j i).val * (M i k).val ≤ squared M j k :=
        Finset.single_le_sum (f:=fun l => (M j l).val * (M l k).val)
          (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
      rw [hj k hk] at hl
      rw [(mul_eq_zero.mp (Nat.eq_zero_of_le_zero hl)).resolve_left hi.ne',Nat.cast_zero,zero_mul]
    · simp
  refine ⟨i,j,?_,hsing⟩
  rintro rfl
  exact (diag_lt hns hx he i).ne (mul_right_cancel₀ (hx i).ne' hsing.symm)

end EP634.Structure.Rep
end
