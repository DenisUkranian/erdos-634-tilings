import EP634.Ray
import EP634.InventoryBase

/-! Corner angles, relabelling and the sum of the triangle angles. -/
noncomputable section
namespace EP634.Plane.Turn
open Real Ray

private theorem cyc (a b c : Point) : det b c a = det a b c := by
  unfold det
  ring

theorem angles_pos
    (hθ : ∀ {a b c : Point}, 0 < det a b c → 0 < θ a b c ∧ θ a b c < π)
    {t : Triangle} (ht : t.Pos) (i : Fin 3) :
    0 < angles θ t i ∧ angles θ t i < π := by
  fin_cases i
  · exact hθ ht
  · exact hθ (a:=t.b) (b:=t.c) (c:=t.a) (by rw [cyc t.a]; exact ht)
  · exact hθ (a:=t.c) (b:=t.a) (c:=t.b) (by rw [cyc t.b,cyc t.a]; exact ht)

private theorem flipCos (x y z : ℝ) :
    (x+y-z)/(2*√x*√y) = (y+x-z)/(2*√y*√x) := by
  rw [add_comm x y,mul_right_comm]

theorem angles_congruent {s t : Triangle} (h : s.Congruent t) :
    ∃ σ : Equiv.Perm (Fin 3), ∀ j, angles θ t j = angles θ s (σ j) := by
  unfold Triangle.Congruent Triangle.sides at h
  simp only [Prod.mk.injEq] at h
  rcases h with ⟨p,q,r⟩|⟨p,q,r⟩|⟨p,q,r⟩|⟨p,q,r⟩|⟨p,q,r⟩|⟨p,q,r⟩
  · refine ⟨Equiv.refl _,?_⟩
    intro i
    fin_cases i <;> simp [angles,θ,p,q,r]
  · refine ⟨Equiv.ofBijective ![(1:Fin 3),2,0] (by decide),?_⟩
    intro i
    fin_cases i <;> simp [angles,θ,p,q,r,Equiv.ofBijective]
  · refine ⟨Equiv.ofBijective ![(2:Fin 3),0,1] (by decide),?_⟩
    intro i
    fin_cases i <;> simp [angles,θ,p,q,r,Equiv.ofBijective]
  · refine ⟨Equiv.ofBijective ![(0:Fin 3),2,1] (by decide),?_⟩
    intro i
    fin_cases i <;> simp [angles,θ,p,q,r,Equiv.ofBijective,flipCos]
  · refine ⟨Equiv.ofBijective ![(1:Fin 3),0,2] (by decide),?_⟩
    intro i
    fin_cases i <;> simp [angles,θ,p,q,r,Equiv.ofBijective,flipCos]
  · refine ⟨Equiv.ofBijective ![(2:Fin 3),1,0] (by decide),?_⟩
    intro i
    fin_cases i <;> simp [angles,θ,p,q,r,Equiv.ofBijective,flipCos]

private theorem closure {A B C x y z D : ℝ}
    (hA : 0 < A ∧ A < π) (hB : 0 < B ∧ B < π) (hC : 0 < C ∧ C < π)
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (h₁ : sin A = D/(y*z)) (h₂ : sin B = D/(z*x)) (h₃ : sin C = D/(x*y))
    (g₁ : cos A = (y^2+z^2-x^2)/(2*y*z))
    (g₂ : cos B = (z^2+x^2-y^2)/(2*z*x))
    (g₃ : cos C = (x^2+y^2-z^2)/(2*x*y)) : A + B + C = π := by
  have hp : 0 < sin (A+B) := by
    have he : sin (A+B) = sin C := by
      rw [sin_add,h₁,h₂,h₃,g₁,g₂]
      field_simp
      ring
    rw [he]
    exact sin_pos_of_pos_of_lt_pi hC.1 hC.2
  have hle : A+B ≤ π := by
    by_contra! h
    have h' : 0 < sin (A+B-π) :=
      sin_pos_of_pos_of_lt_pi (by linarith) (by linarith [hA.2,hB.2])
    rw [sin_sub_pi] at h'
    linarith
  have ht := sin_sq_add_cos_sq A
  rw [h₁,g₁] at ht
  field_simp at ht
  have hgram : 4*D^2+(y^2+z^2-x^2)^2 = 4*y^2*z^2 := by
    apply mul_left_cancel₀ (show (y*z)^2 ≠ 0 by positivity)
    linarith only [ht]
  have hcos : cos (A+B) = cos (π-C) := by
    rw [cos_add,cos_pi_sub,h₁,h₂,g₁,g₂,g₃]
    field_simp
    linear_combination -2 * x^2 * y^2 * z^2 * hgram
  have he := congrArg Real.arccos hcos
  rw [arccos_cos (add_pos hA.1 hB.1).le hle,
    arccos_cos (sub_nonneg.mpr hC.2.le) (sub_le_self π hC.1.le)] at he
  linarith

private theorem cosine {a b c : Point} (h : 0 < θ a b c ∧ θ a b c < π) :
    cos (θ a b c) = (dist2 c a + dist2 a b - dist2 b c) /
      (2 * √(dist2 c a) * √(dist2 a b)) := by
  unfold θ at *
  apply cos_arccos
  · exact (lt_of_not_ge (fun h' => h.2.ne (arccos_eq_pi.mpr h'))).le
  · exact (arccos_pos.mp h.1).le

private theorem edge {a b c : Point} (h : 0 < det a b c) : 0 < dist2 a b := by
  unfold dist2
  by_contra! hn
  have h₁ : a.1 = b.1 := by nlinarith [sq_nonneg (a.1-b.1),sq_nonneg (a.2-b.2)]
  have h₂ : a.2 = b.2 := by nlinarith [sq_nonneg (a.1-b.1),sq_nonneg (a.2-b.2)]
  simp [det,h₁,h₂] at h

theorem angles_sum
    (hθ : ∀ {a b c : Point}, 0 < det a b c → 0 < θ a b c ∧ θ a b c < π)
    (hsin : ∀ {a b c : Point}, 0 < det a b c →
      sin (θ a b c) = det a b c / (√(dist2 c a) * √(dist2 a b)))
    {t : Triangle} (ht : t.Pos) : ∑ i, angles θ t i = π := by
  rw [Fin.sum_univ_three]
  obtain ⟨a,b,c⟩ := t
  change θ a b c + θ b c a + θ c a b = π
  change 0 < det a b c at ht
  have hbc : 0 < det b c a := by rw [cyc a]; exact ht
  have hca : 0 < det c a b := by rw [cyc b]; exact hbc
  have h₁ := hθ ht
  have h₂ := hθ hbc
  have h₃ := hθ hca
  refine closure h₁ h₂ h₃ (sqrt_pos.mpr (edge hbc)) (sqrt_pos.mpr (edge hca))
    (sqrt_pos.mpr (edge ht)) (hsin ht) ?_ ?_ ?_ ?_ ?_
  · rw [hsin hbc,cyc a]
  · rw [hsin hca,cyc b,cyc a]
  all_goals rw [sq_sqrt (edge hbc).le,sq_sqrt (edge hca).le,sq_sqrt (edge ht).le]
  · exact cosine h₁
  · exact cosine h₂
  · exact cosine h₃

end EP634.Plane.Turn
end
