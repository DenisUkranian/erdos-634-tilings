import EP634.SimilarCode

/-!
# The structure forced by the diagonal row of the square

Every successor of that row has its only nonzero entry in the column
of the original row. There are either two such successors, determining
both ratios, or one, giving a pair of opposite single entries.
-/
noncomputable section
namespace EP634.Structure.Rep.Short
open Heron Code
variable {n : ℕ} {x : Shape} {M : Table n}

private theorem successor (he : ∀ i, action M x i = Real.sqrt n * x i)
    {i j : Fin 3} (hj : ∀ k, k ≠ j → squared M j k = 0) (hi : 0 < (M j i).val) :
    Real.sqrt n * x i = ((M i j).val:ℝ)*x j := by
  rw [← he,action,Finset.sum_eq_single j]
  · intro k _ hk
    have hl : (M j i).val * (M i k).val ≤ squared M j k :=
      Finset.single_le_sum (f:=fun l => (M j l).val * (M l k).val)
        (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
    rw [hj k hk] at hl
    rw [(mul_eq_zero.mp (Nat.eq_zero_of_le_zero hl)).resolve_left hi.ne',Nat.cast_zero,zero_mul]
  · simp

theorem split_rows (hns : ¬ ∃ k : ℕ, n = k^2)
    (hx : ∀ i, 0 < x i) (he : ∀ i, action M x i = Real.sqrt n * x i) :
    ∃ (e : Order) (a b : Fin (n+1)),
      Real.sqrt n * x (e 0) = (a.val:ℝ) * x (e 1) ∧
      (Real.sqrt n * x (e 2) = (b.val:ℝ) * x (e 1) ∨
       Real.sqrt n * x (e 1) = (b.val:ℝ) * x (e 0) ∧ b.val ≤ a.val) := by
  obtain ⟨j,hj⟩ := sparse hns hx he (squared M) (squared_eq he)
  have hn : 0 < n := Nat.pos_of_ne_zero (fun h => hns ⟨0,by simp [h]⟩)
  have hpos : ∃ i, 0 < (M j i).val := by
    by_contra! h
    have h₀ : action M x j = 0 := by
      unfold action
      exact Finset.sum_eq_zero fun i _ => by rw [Nat.eq_zero_of_le_zero (h i),Nat.cast_zero,zero_mul]
    exact (mul_pos (Real.sqrt_pos.mpr (by exact_mod_cast hn)) (hx j)).ne' ((he j).symm.trans h₀)
  obtain ⟨i,hi⟩ := hpos
  have hdiag : (M j j).val = 0 := by
    by_contra! hh
    have hs := successor he hj (Nat.pos_of_ne_zero hh)
    exact (diag_lt hns hx he j).ne (mul_right_cancel₀ (hx j).ne' hs.symm)
  have hij : i ≠ j := by rintro rfl; omega
  obtain ⟨e,hei,hej⟩ := three_order i j hij
  rw [← hei,← hej] at hi
  rw [← hej] at hj hdiag
  have h0 := successor he hj hi
  by_cases h : 0 < (M (e 1) (e 2)).val
  · exact ⟨e,_,_,h0,Or.inl (successor he hj h)⟩
  have h1 : Real.sqrt n * x (e 1) = ((M (e 1) (e 0)).val:ℝ) * x (e 0) := by
    rw [← he,action,← Equiv.sum_comp e (fun j => ((M (e 1) j).val:ℝ)*x j),
      Fin.sum_univ_three,hdiag,Nat.eq_zero_of_not_pos h]
    simp
  rcases le_total (M (e 1) (e 0)).val (M (e 0) (e 1)).val with hle|hle
  · exact ⟨e,_,_,h0,Or.inr ⟨h1,hle⟩⟩
  let e' := (Equiv.swap (0:Fin 3) 1).trans e
  refine ⟨e',M (e 1) (e 0),M (e 0) (e 1),?_,Or.inr ⟨?_,hle⟩⟩
  · simpa [e'] using h1
  · simpa [e'] using h0

theorem paired {a b : ℕ} {u v : ℝ} (hn : 0 < n) (hv : 0 < v)
    (h0 : Real.sqrt n * u = (a:ℝ) * v) (h1 : Real.sqrt n * v = (b:ℝ) * u) (hle : b ≤ a) :
    a = n / b ∧ b < n.sqrt+1 ∧ Real.sqrt n ≤ (a:ℝ) := by
  have he : n = a*b := by
    have hz : (n:ℝ)*v = ((a:ℝ) * b)*v := by
      calc
        _ = Real.sqrt n * (Real.sqrt n * v) := by rw [← mul_assoc,Real.mul_self_sqrt (by positivity)]
        _ = _ := by rw [h1,mul_left_comm,h0,← mul_assoc,mul_comm (b:ℝ)]
    exact_mod_cast mul_right_cancel₀ hv.ne' hz
  have hb : 0 < b := Nat.pos_of_ne_zero (fun h => by simp [h] at he; omega)
  refine ⟨by rw [he,Nat.mul_div_cancel _ hb],?_,?_⟩
  · exact Nat.lt_succ_of_le (Nat.le_sqrt'.mpr (by rw [he,sq]; exact Nat.mul_le_mul_right b hle))
  · apply (Real.sqrt_le_iff).mpr
    refine ⟨by positivity,?_⟩
    exact_mod_cast (show n ≤ a^2 by rw [he,sq]; exact Nat.mul_le_mul_left a hle)

end EP634.Structure.Rep.Short
end
