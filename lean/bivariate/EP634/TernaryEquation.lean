import EP634.Fibres
import EP634.ThreeBounds

/-! The ternary equation captures all counts. Positive shape coordinates
are only required in the forward direction. -/
namespace EP634.Structure
open Code Heron MvPolynomial
variable {n : ℕ} {x b : Shape}

@[noinline, nospecialize] def ternary (n : ℕ) (M : Four.Mat) (i : Ordered.Index n) :=
  Three.q3 n M (Ordered.polynomial n i)

theorem valid_to_three {M : Four.Mat} (h : ValidShape n x (act M x)) :
    ∃ i, eval₂ (Int.castRingHom ℝ) x (ternary n M i) = 0 := by
  obtain ⟨hx,ha,_⟩ := constraint h
  obtain ⟨p,s,hs⟩ := (fixed_shapes _ _ _).mp h
  obtain ⟨i,rfl⟩ := planAt_surjective n p
  let r := shapeR x (act M x) s
  let v := Fin.append x (act M x)
  have hp : eval₂ (Int.castRingHom ℝ) r (Ordered.polynomial n i) = 0 := by
    rw [Ordered.polynomial,planPoly,fromTicket_eq,eval_sevenPoly]
    exact hs.2.2.2.1
  have hv (j) : 0 < v j := by
    refine Fin.addCases (m:=3) (n:=3) ?_ ?_ j
    · intro k
      rw [show v (Fin.castAdd 3 k) = x k from Fin.append_left _ _ _]
      exact h.2.1 k
    · intro k
      rw [show v (Fin.natAdd 3 k) = act M x k from Fin.append_right _ _ _]
      exact h.2.2.1 k
  have hr (j : Fin 6) : r (Fin.castAdd 1 j) * v j = 1 := by
    have he : r (Fin.castAdd 1 j) = (v j)⁻¹ := by fin_cases j <;> rfl
    rw [he,inv_mul_cancel₀ (hv j).ne']
  have hr6 : 2*(r 6)^2 = (∏ j, v j)^2 := by
    let a := (∏ j, v j)^2
    change 2 * (if s then Real.sqrt (a/2) else -Real.sqrt (a/2))^2 = a
    have ha' : 0 ≤ a/2 := div_nonneg (sq_nonneg _) (by norm_num)
    split <;> simp only [neg_sq,Real.sq_sqrt ha'] <;> ring
  exact ⟨i,(Three.q3_iff n M (Ordered.polynomial n i) x h.1).mpr (Four.exists_q _ _ _ _ r hx ha hv hr hr6 hp)⟩

theorem three_sound {M : Four.Mat} {i : Ordered.Index n} (hn : 0 < n)
    (h : eval₂ (Int.castRingHom ℝ) x (ternary n M i) = 0) : OrdinaryTiling n := by
  obtain ⟨y,_,hy⟩ := (Three.q3_iff n M (Ordered.polynomial n i) x hn).mp h
  exact (Ordered.real_iff n).mpr ⟨hn,i,_,((Four.q_iff _ _ _ _).mp hy).1⟩

theorem three_iff (n : ℕ) : OrdinaryTiling n ↔ 0 < n ∧
    ∃ M ∈ matrices n, ∃ i : Ordered.Index n, ∃ x : Shape,
      eval₂ (Int.castRingHom ℝ) x (ternary n M i) = 0 := by
  constructor
  · intro h
    obtain ⟨x,b,hx⟩ := (ordinary_shapes _).mp h
    obtain ⟨_,_,M,hM,rfl,_⟩ := constraint hx
    obtain ⟨i,hi⟩ := valid_to_three hx
    exact ⟨hx.1,M,hM,i,x,hi⟩
  · rintro ⟨hn,M,_,i,x,h⟩
    exact three_sound hn h

end EP634.Structure
