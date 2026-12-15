import EP634.TwoVertex

/-!
# Three polynomial charts cover all positive normalized side triples

Write wᵢ for the semiperimeter minus side i. It is enough to move
one maximal wᵢ into position zero. Then z = (∑wᵢ)/w₂ > 2 and
A² = z w₀/w₁ ≥ 1, so both parameters are in the ranges of the chart.
-/
noncomputable section
namespace EP634.Two
open EP634.Heron (H)

def excess (x : Fin 3 → ℝ) (i : Fin 3) := (∑ j, x j) / 2 - x i

private theorem first_side {u v w : ℝ} (hv : 0 < v) (hw : 0 < w)
    (h : (u+v+w)*(-u+v+w)*(u-v+w)*(u+v-w) = 16) :
    0 < (u+v+w)/2 - u := by
  by_contra! h'
  have h1 : 0 ≤ u+v+w := by linarith
  have h2 : -u+v+w ≤ 0 := by linarith
  have h3 : 0 ≤ u-v+w := by linarith
  have h4 : 0 ≤ u+v-w := by linarith
  have hn := mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
    (mul_nonpos_of_nonneg_of_nonpos h1 h2) h3) h4
  linarith

private theorem excess_pos (x : Fin 3 → ℝ) (hx : ∀ i, 0 < x i) (h : H x = 16) :
    ∀ i, 0 < excess x i := by
  unfold H at h
  intro i
  rw [excess,Fin.sum_univ_three]
  fin_cases i
  · exact first_side (hx 1) (hx 2) h
  · change 0 < (x 0+x 1+x 2)/2 - x 1
    rw [add_comm (x 0) (x 1)]
    apply first_side (hx 0) (hx 2)
    linear_combination h
  · change 0 < (x 0+x 1+x 2)/2 - x 2
    rw [add_comm _ (x 2),← add_assoc]
    apply first_side (hx 0) (hx 1)
    linear_combination h

theorem ratios (u v w : ℝ) (hv : 0 < v) (hw : 0 < w)
    (hv' : v ≤ u) (hw' : w ≤ u) :
    ∃ (b : Fin 2 → ℝ) (d : ℝ), d * W b 0 = u ∧ d * W b 1 = v ∧ d * W b 2 = w := by
  let Z := (u+v+w)/w
  let a := Z*u/v
  have hz : 2 ≤ Z := by unfold Z; rw [le_div_iff₀ hw]; linarith
  have haz : 1 ≤ a := by
    unfold a
    rw [le_div_iff₀ hv]
    nlinarith [mul_le_mul_of_nonneg_right hz (hv.trans_le hv').le]
  let b : Fin 2 → ℝ := ![Real.sqrt (Real.sqrt a - 1), Real.sqrt (Z - 2)]
  have hz' : z b = Z := by
    change 2 + Real.sqrt (Z - 2)^2 = Z
    rw [Real.sq_sqrt (by linarith)]
    ring
  have ha' : (A b)^2 = a := by
    have hge : 1 ≤ Real.sqrt a := Real.le_sqrt_of_sq_le (by simpa)
    change (1 + Real.sqrt (Real.sqrt a - 1)^2)^2 = a
    rw [Real.sq_sqrt (by linarith),add_sub_cancel,Real.sq_sqrt (by linarith)]
  have hz0 : 0 < Z := by linarith
  have hz1 : 0 < Z - 1 := by linarith
  let d := v / ((Z-1)*Z)
  refine ⟨b,d,?_,?_,?_⟩
  · change d * ((z b - 1)*(A b)^2) = _
    rw [hz',ha']
    unfold d a
    field_simp
    ring
  · change d * ((z b-1) * z b) = _
    rw [hz']
    exact div_mul_cancel₀ _ (mul_pos hz1 hz0).ne'
  · change d * ((A b)^2+z b) = _
    rw [hz',ha']
    have he : Z*w = u+v+w := div_mul_cancel₀ _ hw.ne'
    unfold d a
    field_simp
    linear_combination -(v*Z)*he

theorem from_excess (σ : Equiv.Perm (Fin 3)) (x : Fin 3 → ℝ) (b : Fin 2 → ℝ) (d : ℝ)
    (he : ∀ i, d * W b i = excess x (σ.symm i)) :
    (fun j => d * vertex σ b j) = x := by
  have hsum : (∑ i, d * W b i) = (∑ j, x j)/2 := by
    simp_rw [he]
    rw [σ.symm.sum_comp]
    simp only [Fin.sum_univ_three,excess]
    ring
  funext i
  have hv : d * vertex σ b i = (∑ j, d * W b j) - d * W b (σ i) := by
    unfold vertex
    generalize σ i = k
    fin_cases k <;> simp [Fin.sum_univ_three] <;> ring
  rw [hv,hsum,he,σ.symm_apply_apply,excess]
  ring

private theorem scaled_chart (x : Fin 3 → ℝ) (hx : ∀ i, 0 < x i) (h : H x = 16) :
    ∃ (i : Fin 3) (b : Fin 2 → ℝ) (d : ℝ),
      (fun j => d * vertex (Equiv.swap 0 i) b j) = x := by
  have hw := excess_pos x hx h
  obtain ⟨i,_,hi⟩ := Finset.exists_max_image Finset.univ (excess x) Finset.univ_nonempty
  let σ := Equiv.swap 0 i
  have h0 : σ.symm 0 = i := by simp [σ]
  have hmax (j : Fin 3) : excess x (σ.symm j) ≤ excess x (σ.symm 0) := by
    rw [h0]
    exact hi _ (Finset.mem_univ _)
  obtain ⟨b,d,h0',h1',h2'⟩ := ratios _ _ _ (hw (σ.symm 1)) (hw (σ.symm 2)) (hmax 1) (hmax 2)
  refine ⟨i,b,d,from_excess σ x b d ?_⟩
  intro j
  fin_cases j
  · exact h0'
  · exact h1'
  · exact h2'

theorem cover_three (x : Fin 3 → ℝ) (hx : ∀ i, 0 < x i) (h : H x = 16) :
    ∃ (i : Fin 3) (b : Fin 2 → ℝ) (d : ℝ),
      K b * d^2 = 1 ∧ (fun j => d * vertex (Equiv.swap 0 i) b j) = x := by
  obtain ⟨i,b,d,e⟩ := scaled_chart x hx h
  refine ⟨i,b,d,?_,e⟩
  have hscale : H x = d^4 * H (vertex (Equiv.swap 0 i) b) := by
    rw [← e]
    unfold H
    ring
  rw [H_vertex,h] at hscale
  have hs : (K b * d^2)^2 = 1 := by
    linear_combination -(1/16) * hscale
  rcases sq_eq_one_iff.mp hs with hs|hs
  · exact hs
  · have hnonneg := mul_nonneg (K_pos b).le (sq_nonneg d)
    linarith

theorem cover (x : Fin 3 → ℝ) (hx : ∀ i, 0 < x i) (h : H x = 16) :
    ∃ (σ : Equiv.Perm (Fin 3)) (b : Fin 2 → ℝ) (d : ℝ),
      K b * d^2 = 1 ∧ (fun i => d * vertex σ b i) = x := by
  obtain ⟨i,b,d,hb,he⟩ := cover_three x hx h
  exact ⟨Equiv.swap 0 i,b,d,hb,he⟩

end EP634.Two
end
