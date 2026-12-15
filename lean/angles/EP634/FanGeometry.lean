import EP634.FixedShapes
import EP634.RayProof
import EP634.Inventory
import EP634.Turn
import EP634.FanAngles

/-! The full angle inventory and the two sine-law scales, with both
triples ordered exactly as in the normalized side-length predicate. -/
noncomputable section
namespace EP634.Fan
open Real Code Plane Plane.Turn Plane.Ray

private theorem scaled_sqrt {x d : ℝ} (hx : 0 < x) (hd : x^2 = 2*d) :
    √d = x/√2 := by
  rw [show d = x^2/2 by linarith,sqrt_div (sq_nonneg _) _,sqrt_sq hx.le]

private theorem scaled_angle {t : Triangle} (ht : t.Pos) (x y z : ℝ)
    (hy : 0 < y) (hz : 0 < z)
    (h₁ : y^2 = 2*dist2 t.c t.a) (h₂ : z^2 = 2*dist2 t.a t.b) :
    x = x*y*z/(2*det t.a t.b t.c)*sin (θ t.a t.b t.c) := by
  rw [Ray.sine ht,scaled_sqrt hy h₁,scaled_sqrt hz h₂]
  have h : 0 < det t.a t.b t.c := ht
  rw [div_mul_div_comm y _ z _, Real.mul_self_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  field_simp
  ring

private theorem face_ratio {t : Triangle} (ht : t.Pos) {v : Fin 3 → ℝ}
    (hv : ∀ i, 0 < v i) (h₀ : v 0 ^ 2 = 2*dist2 t.b t.c)
    (h₁ : v 1 ^ 2 = 2*dist2 t.c t.a) (h₂ : v 2 ^ 2 = 2*dist2 t.a t.b) :
    ∃ c : ℝ, 0 < c ∧ ∀ i, v i = c * sin (angles θ t i) := by
  have hd : 0 < det t.a t.b t.c := ht
  have eqb : det t.b t.c t.a = det t.a t.b t.c := by unfold det; ring
  have eqc : det t.c t.a t.b = det t.a t.b t.c := by unfold det; ring
  refine ⟨v 0*v 1*v 2/(2*det t.a t.b t.c),
    div_pos (mul_pos (mul_pos (hv 0) (hv 1)) (hv 2)) (mul_pos (by norm_num) hd),?_⟩
  intro i
  fin_cases i
  · exact scaled_angle ht _ _ _ (hv 1) (hv 2) h₁ h₂
  · have hp : Triangle.Pos ⟨t.b,t.c,t.a⟩ := by
      change 0 < det t.b t.c t.a
      rw [eqb]; exact hd
    have h := scaled_angle hp (v 1) _ _ (hv 2) (hv 0) h₂ h₀
    simp only [eqb,show v 1*v 2*v 0 = v 0*v 1*v 2 by ring] at h
    exact h
  · have hp : Triangle.Pos ⟨t.c,t.a,t.b⟩ := by
      change 0 < det t.c t.a t.b
      rw [eqc]; exact hd
    have h := scaled_angle hp (v 2) _ _ (hv 0) (hv 1) h₀ h₁
    simp only [eqc,show v 2*v 0*v 1 = v 0*v 1*v 2 by ring] at h
    exact h

private theorem canon_scale {t : Triangle} (ht : t.Pos) {v : Fin 3 → ℝ}
    (hv : ∀ i, 0 < v i) {f : Bool} (hc : Canon t (sqSides v) f) :
    ∃ σ : Equiv.Perm (Fin 3), ∃ c : ℝ, 0 < c ∧
      ∀ i, v i = c * sin (angles θ t (σ i)) := by
  cases f
  · simp only [Canon,Triangle.sides,sqSides,Bool.false_eq_true,if_false,Prod.mk.injEq] at hc
    exact ⟨Equiv.refl _,face_ratio ht hv (by linarith) (by linarith) (by linarith)⟩
  · simp only [Canon,Triangle.sides,sqSides,if_true,Prod.mk.injEq] at hc
    let e : Equiv.Perm (Fin 3) := Equiv.swap 1 2
    have hv' : ∀ i, 0 < (v ∘ e) i := fun i => hv _
    have hv₀ : (v ∘ e) 0 ^ 2 = 2*dist2 t.b t.c := by
      change v 0 ^ 2 = _
      linarith
    have hv₁ : (v ∘ e) 1 ^ 2 = 2*dist2 t.c t.a := by
      change v 2 ^ 2 = _
      linarith
    have hv₂ : (v ∘ e) 2 ^ 2 = 2*dist2 t.a t.b := by
      change v 1 ^ 2 = _
      linarith
    obtain ⟨c,hc,h⟩ := face_ratio ht hv' hv₀ hv₁ hv₂
    refine ⟨e.symm,c,hc,fun i => ?_⟩
    simpa only [Function.comp_apply,Equiv.apply_symm_apply] using h (e.symm i)

private theorem angle_total {t : Triangle} (ht : t.Pos) :
    ∑ i, angles θ t i = π := by
  rw [Fin.sum_univ_three]
  exact face_sum θ A aligned corner bounds ht

theorem evidence {n : ℕ} {x b : Fin 3 → ℝ} (h : Code.ValidShape n x b) :
    ∃ a y : Fin 3 → ℝ, (∀ i, 0 < a i ∧ a i < Real.pi) ∧
      (∀ i, 0 < y i ∧ y i < Real.pi) ∧
      (∑ i, a i) = Real.pi ∧ (∑ i, y i) = Real.pi ∧
      Nonempty (Plane.Turn.Inventory a y n) ∧
      (∃ c : ℝ, 0 < c ∧ ∀ i, x i = c * Real.sin (a i)) ∧
      (∃ d : ℝ, 0 < d ∧ ∀ i, b i = d * Real.sin (y i)) := by
  obtain ⟨hn,hx,hb,T,ts,F,_,_,hT,hU,hcov,hc,hb'⟩ := h
  have ht : T.Pos := by unfold Triangle.Pos; rw [hT]; exact_mod_cast hn
  have ho (j) : (ts j).Pos := by unfold Triangle.Pos; rw [hU]; exact one_pos
  let j : Fin n := ⟨0,hn⟩
  obtain ⟨ρ,c,hc',hρ⟩ := canon_scale (ho j) hx (hc j)
  let a := angles θ (ts j) ∘ ρ
  have ha : ∑ i, a i = π := (Equiv.sum_comp ρ _).trans (angle_total (ho j))
  have hA : ∀ i, 0 < a i ∧ a i < π := fun i =>
    angles_pos (fun {a b c} h => bounds (t:=⟨a,b,c⟩) h) (ho j) (ρ i)
  have hσ (i) : ∃ σ : Equiv.Perm (Fin 3), ∀ k, angles θ (ts i) k = a (σ k) := by
    obtain ⟨p,hp⟩ := angles_congruent (canon_congruent (hc j) (hc i))
    exact ⟨p.trans ρ.symm,fun k => by simp only [a,Function.comp_apply,
      Equiv.trans_apply,Equiv.apply_symm_apply,hp]⟩
  have hB := angles_pos (fun {a b c} h => bounds (t:=⟨a,b,c⟩) h) ht
  exact ⟨a,angles θ T,hA,hB,ha,angle_total ht,
    inventory θ ht a ha (angle_total ht) hσ (balance θ A aligned corner bounds ht ho hcov),
    ⟨c,hc',hρ⟩,face_ratio ht hb (hb' 0) (hb' 1) (hb' 2)⟩

end EP634.Fan
end
