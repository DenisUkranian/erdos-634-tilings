import EP634.FixedShapes
import EP634.Amplify
import EP634.EqualArea

/-! Every normalized shape occurs at every positive square count. -/
noncomputable section
namespace EP634.Code
open EP634.Plane

private theorem build_triangle {x : Fin 3 → ℝ}
    (hx : ∀ i, 0 < x i) (hH : Heron.H x = 16) :
    ∃ t : Triangle, t.a = (0,0) ∧ t.b.2 = 0 ∧
      det t.a t.b t.c = 1 ∧ Canon t (sqSides x) false := by
  let b := Real.sqrt (sqSides x 2)
  have hb : 0 < b := Real.sqrt_pos_of_pos (by unfold sqSides; exact div_pos (pow_pos (hx 2) _) (by norm_num))
  have hb2 : b^2 = sqSides x 2 := Real.sq_sqrt (by
    unfold sqSides
    positivity)
  let a := sqSides x 0
  let c := sqSides x 1
  let u := (b^2 + c - a)/(2*b)
  have hu : 2*b*u = b^2 + c - a := mul_div_cancel₀ _ (by positivity)
  have hq : 4*b^2*c - (b^2 + c - a)^2 = 4 := by
    rw [hb2]
    unfold a c sqSides
    unfold Heron.H at hH
    linear_combination hH / 4
  have hcu : u^2 + b⁻¹^2 = c := by
    apply mul_left_cancel₀ (show 4*b^2 ≠ 0 by positivity)
    have hbi : b^2 * b⁻¹^2 = 1 := by rw [← mul_pow,mul_inv_cancel₀ hb.ne',one_pow]
    rw [← hu] at hq
    linear_combination -hq + 4 * hbi
  refine ⟨⟨(0,0),(b,0),(u,b⁻¹)⟩,rfl,rfl,?_,?_⟩
  · simp [det,mul_inv_cancel₀ hb.ne']
  · change (dist2 (b,0) (u,b⁻¹), dist2 (u,b⁻¹) (0,0), dist2 (0,0) (b,0)) =
      (a,c,sqSides x 2)
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp [dist2]
    · linear_combination hcu - hu
    · simpa using hcu
    · exact hb2

private theorem scale_sides (t : Triangle) (k : ℕ) :
    (Grid.dilate t k).sides = ((k:ℝ)^2 * t.sides.1, (k:ℝ)^2 * t.sides.2.1,
      (k:ℝ)^2 * t.sides.2.2) := by
  simp [Grid.dilate,Grid.node,Triangle.sides,dist2]
  exact ⟨by ring, by ring, by ring⟩

theorem square_shapes {k : ℕ} (hk : 0 < k) {x : Fin 3 → ℝ}
    (hx : ∀ i, 0 < x i) (hH : Heron.H x = 16) :
    ValidShape (k^2) x (fun i => (k : ℝ) * x i) := by
  obtain ⟨t,ha,hy,hd,hc⟩ := build_triangle hx hH
  have ht : t.Pos := by unfold Triangle.Pos; rw [hd]; norm_num
  have hpack := Grid.grid_packet (Grid.single (S := {t.sides}) t ht (by simp)) k
  rw [one_mul] at hpack
  obtain ⟨ts,hs,hm⟩ := hpack
  let T := Grid.dilate t k
  have hdet : det T.a T.b T.c = ((k^2:ℕ) : ℝ) := by
    simp [T,Grid.dilate,Grid.node,det]
    unfold det at hd
    linear_combination (k:ℝ)^2 * hd
  have hT : T.Pos := by unfold Triangle.Pos; rw [hdet]; positivity
  have hcanon (i) : Canon (ts i) (sqSides x) false := by
    have hi : (ts i).sides = t.sides := (hs i).2
    exact hi.trans hc
  have hu (i) : det (ts i).a (ts i).b (ts i).c = 1 :=
    (equal_det (hs i).1 ht (canon_congruent (hcanon i) hc)).trans hd
  refine ⟨by positivity,hx,fun i => mul_pos (by positivity) (hx i),T,ts,fun _ => false,
    ?_,?_,hdet,hu,(covers_iff_matched hT (fun i => (hs i).1)).mpr hm,hcanon,?_⟩
  · simp [T,Grid.dilate,Grid.node]
  · simp [T,Grid.dilate,Grid.node,ha,hy]
  · have he : T.sides = ((k:ℝ)^2 * sqSides x 0,(k:ℝ)^2 * sqSides x 1,(k:ℝ)^2 * sqSides x 2) := by
      rw [show T = Grid.dilate t k from rfl, scale_sides, show t.sides =
        (sqSides x 0,sqSides x 1,sqSides x 2) from hc]
    intro i
    have hi : six T (sqSides x) (Fin.natAdd 3 i) = (k:ℝ)^2 * sqSides x i := by
      fin_cases i
      · exact congrArg Prod.fst he
      · exact congrArg (fun z => z.2.1) he
      · exact congrArg (fun z => z.2.2) he
    rw [hi,sqSides]
    ring

end EP634.Code
end
