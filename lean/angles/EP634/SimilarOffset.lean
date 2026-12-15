import EP634.SimilarCode

/-!
# The short interval for the remaining entry

In the singleton relation the larger side u is at least v. The triangle
inequalities then restrict w to an interval of length 2v, and hence q
to an interval of length at most twice the dilation.
-/
namespace EP634.Structure.Rep.Short

noncomputable def offset (n a p d : ℕ) : ℕ :=
  ⌈(a:ℝ) - ((p:ℝ)+d)*a / Real.sqrt n - Real.sqrt n⌉₊

theorem offset_bound {n a p q d : ℕ} {u v w : ℝ}
    (hn : 0<n) (hv : 0<v) (ha : Real.sqrt n ≤ (a:ℝ))
    (he : Real.sqrt n*u=(a:ℝ)*v) (ht : w<u+v) (ht' : u<v+w)
    (hd : (d:ℝ)<Real.sqrt n)
    (hrow : (p:ℝ)*u+(q:ℝ)*v+(d:ℝ)*w=Real.sqrt n*w) :
    p < 2*(n.sqrt+1) ∧ d < n.sqrt+1 ∧
      ∃ l : Fin (2*(n.sqrt+1)), q = offset n a p d + l.val := by
  have hs : 0 < Real.sqrt n := Real.sqrt_pos.mpr (by exact_mod_cast hn)
  have hs' : Real.sqrt n < (n.sqrt:ℝ)+1 := by
    apply (Real.sqrt_lt (by positivity) (by positivity)).mpr
    exact_mod_cast Nat.lt_succ_sqrt' n
  have huv : v ≤ u := (mul_le_mul_left hs).mp
    (by rw [he]; exact mul_le_mul_of_nonneg_right ha hv.le)
  have hu : 0 < u := hv.trans_le huv
  have hw : 0 < w := by linarith
  have hp : (p:ℝ) < 2*((n.sqrt:ℝ)+1) := by
    apply (mul_lt_mul_right hu).mp
    have hf : w < 2*u := by linarith
    linarith only [hrow,mul_lt_mul_of_pos_left hf hs,mul_lt_mul_of_pos_right hs' hu,
      mul_nonneg (Nat.cast_nonneg q) hv.le,mul_nonneg (Nat.cast_nonneg d) hw.le]
  refine ⟨by exact_mod_cast hp,by exact_mod_cast hd.trans hs',?_⟩
  let L := (a:ℝ) - ((p:ℝ)+d)*a / Real.sqrt n - Real.sqrt n
  have hL : L*v = Real.sqrt n*u - ((p:ℝ)+d)*u - Real.sqrt n*v := by
    unfold L
    rw [sub_mul,sub_mul,div_mul_eq_mul_div,mul_assoc,← he]
    field_simp
    ring
  have hlow : L ≤ (q:ℝ) := by
    apply (mul_le_mul_right hv).mp
    linarith only [hrow,hL,mul_lt_mul_of_pos_left ht' (sub_pos.mpr hd),
      mul_nonneg (Nat.cast_nonneg d) hv.le]
  have hhigh : (q:ℝ) < L + 2*((n.sqrt:ℝ)+1) := by
    apply (mul_lt_mul_right hv).mp
    linarith only [hrow,hL,mul_lt_mul_of_pos_left ht (sub_pos.mpr hd),
      mul_nonneg (Nat.cast_nonneg d) hv.le,mul_lt_mul_of_pos_right hs' hv]
  have hlo : offset n a p d ≤ q := Nat.ceil_le.mpr hlow
  have hhi : q < offset n a p d + 2*(n.sqrt+1) := by
    have h : (q:ℝ) < (offset n a p d:ℝ) + 2*((n.sqrt:ℝ)+1) :=
      hhigh.trans_le (add_le_add_right (Nat.le_ceil L) _)
    exact_mod_cast h
  exact ⟨⟨q-offset n a p d,by omega⟩,(Nat.add_sub_of_le hlo).symm⟩

end EP634.Structure.Rep.Short
