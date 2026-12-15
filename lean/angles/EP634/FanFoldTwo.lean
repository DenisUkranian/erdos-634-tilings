import EP634.FanFold

/-! Folding a right triangle across one leg yields two congruent
triangles. The parameter is visible in both normalized triples. -/
noncomputable section
namespace EP634.Fan
open Code Plane Structure Real

def foldTile (t : ℝ) : Shape := ![√(2*(t^2+(t⁻¹)^2)),√2*t,√2*t⁻¹]
def foldTarget (t : ℝ) : Shape := ![√(2*(t^2+(t⁻¹)^2)),√(2*(t^2+(t⁻¹)^2)),2*√2*t]

private theorem base_edge (H : Grid.Test) (u v : ℝ) :
    edge H (u,0) (v,0) =
      H {p : Point | p.2 = 0} (u,0) - H {p : Point | p.2 = 0} (v,0) := by
  by_cases h : u = v
  · subst v; simp [edge]
  have he : line (u,0) (v,0) = {p : Point | p.2 = 0} := by
    ext p
    simp [line,det,sub_ne_zero.mpr (Ne.symm h)]
  rw [edge,he]

theorem two_fold {t : ℝ} (ht : 0 < t) :
    ValidShape 2 (foldTile t) (foldTarget t) := by
  let T : Triangle := ⟨(0,0),(2*t,0),(t,t⁻¹)⟩
  let A : Triangle := ⟨(t,0),(t,t⁻¹),(0,0)⟩
  let B : Triangle := ⟨(t,0),(2*t,0),(t,t⁻¹)⟩
  let u : Fin 2 → Triangle := ![A,B]
  let F : Fin 2 → Bool := ![false,true]
  have area : det T.a T.b T.c = (↑(2:ℕ):ℝ) := by
    simp only [det,T,Nat.cast_ofNat]
    linear_combination 2 * mul_inv_cancel₀ ht.ne'
  have eq (i : Fin 2) : det (u i).a (u i).b (u i).c = 1 := by
    fin_cases i <;> simp only [u,A,B,Fin.zero_eta,Fin.mk_one,Matrix.cons_val_zero,
      Matrix.cons_val_one,det] <;> linear_combination mul_inv_cancel₀ ht.ne'
  have hT : T.Pos := by unfold Triangle.Pos; rw [area]; norm_num
  have ho (i) : (u i).Pos := by unfold Triangle.Pos; rw [eq]; norm_num
  have hm : Matched T u := by
    intro H
    rw [Fin.sum_univ_two]
    change boundary H A + boundary H B = boundary H T
    simp only [A,B,T,boundary,base_edge]
    rw [Grid.flip H (t,0) (t,t⁻¹)]
    abel
  have hx (i) : 0 < foldTile t i := by
    fin_cases i <;> simp [foldTile] <;> positivity
  have hb (i) : 0 < foldTarget t i := by
    fin_cases i <;> simp [foldTarget] <;> positivity
  have h₀ : sqSides (foldTile t) 0 = t^2+(t⁻¹)^2 := by
    change (√(2*(t^2+(t⁻¹)^2)))^2 / 2 = _
    rw [Real.sq_sqrt (by positivity)]
    ring
  have h₁ : sqSides (foldTile t) 1 = t^2 := by
    change (√2*t)^2 / 2 = _
    rw [mul_pow,Real.sq_sqrt (by norm_num)]
    ring
  have h₂ : sqSides (foldTile t) 2 = (t⁻¹)^2 := by
    change (√2*t⁻¹)^2 / 2 = _
    rw [mul_pow,Real.sq_sqrt (by norm_num)]
    ring
  refine ⟨by decide,hx,hb,T,u,F,rfl,rfl,area,eq,(covers_iff_matched hT ho).mpr hm,?_,?_⟩
  · intro i
    fin_cases i <;> simp [Canon,u,A,B,F,Triangle.sides,dist2,h₀,h₁,h₂]
    all_goals repeat' first | apply And.intro | ring1
  · intro i
    fin_cases i
    · change (√(2*(t^2+(t⁻¹)^2)))^2 = 2 * dist2 T.b T.c
      rw [Real.sq_sqrt (by positivity)]
      simp only [T,dist2]; ring
    · change (√(2*(t^2+(t⁻¹)^2)))^2 = 2 * dist2 T.c T.a
      rw [Real.sq_sqrt (by positivity)]
      simp only [T,dist2]; ring
    · change (2*√2*t)^2 = 2 * dist2 T.a T.b
      rw [mul_pow,mul_pow,Real.sq_sqrt (by norm_num)]
      simp only [T,dist2]; ring

theorem twice_shapes {k : ℕ} (hk : 0 < k) {t : ℝ} (ht : 0 < t) :
    ValidShape (2*k^2) (foldTile t) (fun i => (k:ℝ) * foldTarget t i) :=
  amplify_shapes (two_fold ht) hk

theorem twice_infinite {k : ℕ} (hk : 0 < k) :
    {x : Structure.Shape | ∃ b, Code.ValidShape (2*k^2) x b}.Infinite := by
  have hi : Set.InjOn foldTile (Set.Ioi (0:ℝ)) := by
    intro t _ u _ h
    exact mul_left_cancel₀ (show √(2:ℝ) ≠ 0 by positivity)
      (show √2*t = √2*u from congrFun h 1)
  refine (Set.Infinite.image hi (Set.Ioi_infinite (0:ℝ))).mono ?_
  rintro _ ⟨t,ht,rfl⟩
  exact ⟨_,twice_shapes hk ht⟩

theorem twice_targets_infinite {k : ℕ} (hk : 0 < k) :
    {b : Structure.Shape | ∃ x, Code.ValidShape (2*k^2) x b}.Infinite := by
  let g (t : ℝ) : Shape := fun i => (k:ℝ) * foldTarget t i
  have hi : Set.InjOn g (Set.Ioi (0:ℝ)) := by
    intro t _ u _ h
    have e : (k:ℝ)*(2*√2*t) = (k:ℝ)*(2*√2*u) := congrFun h 2
    exact mul_left_cancel₀ (show 2*√(2:ℝ) ≠ 0 by positivity)
      (mul_left_cancel₀ (show (k:ℝ) ≠ 0 by positivity) e)
  refine (Set.Infinite.image hi (Set.Ioi_infinite (0:ℝ))).mono ?_
  rintro _ ⟨t,ht,rfl⟩
  exact ⟨_,twice_shapes hk ht⟩

end EP634.Fan
end
