import EP634.RayLine

/-! The two opposite parabolic probes detect the half-turn correction
in the exact interior-angle potential at a counterclockwise corner. -/
noncomputable section
open scoped Classical
namespace EP634.Plane.Ray
open Real

theorem norm_z_sub (a b : Point) : ‖z (b-a)‖ = √(dist2 a b) := by
  rw [Complex.norm_def,Complex.normSq_apply]
  apply congrArg Real.sqrt
  simp only [z,Prod.fst_sub,Prod.snd_sub,dist2]
  ring

theorem norm_z_sub' (a b : Point) : ‖z (b-a)‖ = √(dist2 b a) := by
  rw [Complex.norm_def,Complex.normSq_apply]
  apply congrArg Real.sqrt
  simp only [z,Prod.fst_sub,Prod.snd_sub,dist2]
  ring

theorem arc_angle (t : Triangle) (ht : t.Pos) :
    θ t.a t.b t.c = arc (t.b-t.a) (t.c-t.a) := by
  have hx : t.b-t.a ≠ 0 := by
    intro h
    simp [Triangle.Pos,det,sub_eq_zero.mp h] at ht
  have hy : t.c-t.a ≠ 0 := by
    intro h
    simp [Triangle.Pos,det,sub_eq_zero.mp h] at ht
  let x := t.b-t.a
  let y := t.c-t.a
  have hr := arc_range (x:=x) (y:=y) ht
  have h : (dist2 t.c t.a + dist2 t.a t.b - dist2 t.b t.c) /
      (2 * √(dist2 t.c t.a) * √(dist2 t.a t.b)) = cos (arc x y) := by
    rw [← norm_z_sub' t.a t.c,← norm_z_sub t.a t.b]
    apply (div_eq_iff (mul_pos (mul_pos (by norm_num) (length_pos hy)) (length_pos hx)).ne').mpr
    calc
      _ = 2 * (x.1*y.1+x.2*y.2) := by simp only [x,y,Prod.fst_sub,Prod.snd_sub,dist2]; ring
      _ = _ := by rw [← (trig x y).2]; dsimp [x,y]; ring
  rw [θ,h,arccos_cos hr.1.le hr.2.le]

theorem bounds {t : Triangle} (ht : t.Pos) :
    0 < θ t.a t.b t.c ∧ θ t.a t.b t.c < π := by
  rw [arc_angle _ ht]
  exact arc_range ht

theorem sine {t : Triangle} (ht : t.Pos) :
    sin (θ t.a t.b t.c) =
      det t.a t.b t.c / (√(dist2 t.c t.a) * √(dist2 t.a t.b)) := by
  have hx : t.b-t.a ≠ 0 := by
    intro h
    simp [Triangle.Pos,det,sub_eq_zero.mp h] at ht
  have hy : t.c-t.a ≠ 0 := by
    intro h
    simp [Triangle.Pos,det,sub_eq_zero.mp h] at ht
  rw [arc_angle _ ht,← norm_z_sub' t.a t.c,← norm_z_sub t.a t.b]
  rw [eq_div_iff (mul_pos (length_pos hy) (length_pos hx)).ne',mul_comm,
    mul_comm ‖z (t.c-t.a)‖, (trig _ _).1]
  rfl

theorem neg_upper {x : Point} (hx : x ≠ 0) : upper (-x) ↔ ¬upper x := by
  rw [lower hx]
  simp [upper]

theorem probe_parity {t : Triangle} (ht : t.Pos) :
    parity (t.b-t.a) (t.c-t.a) =
    ((val t t.a (1,0) (0,1) + val t t.a (-1,0) (0,-1) : ℤ) : ℝ) := by
  have hx : t.b-t.a ≠ 0 := by
    intro h
    simp [Triangle.Pos,det,sub_eq_zero.mp h] at ht
  have hy : t.c-t.a ≠ 0 := by
    intro h
    simp [Triangle.Pos,det,sub_eq_zero.mp h] at ht
  have h1 : det t.a t.b t.a = 0 := by simp [det]
  have h2 : 0 < det t.b t.c t.a := by
    unfold Triangle.Pos det at ht
    unfold det
    linarith
  have h3 : det t.c t.a t.a = 0 := by simp [det,mul_comm]
  have e1 : sector t t.a (1,0) (0,1) ↔ ¬upper (t.b-t.a) ∧ upper (t.c-t.a) := by
    rw [lower hx]
    simp [sector,lex,cross,h1,h2,h3,upper,sub_eq_zero,neg_pos,neg_inj,sub_pos,sub_neg,eq_comm]
  have e2 : sector t t.a (-1,0) (0,-1) ↔ upper (t.b-t.a) ∧ ¬upper (t.c-t.a) := by
    rw [lower hy]
    simp [sector,lex,cross,h1,h2,h3,upper,sub_eq_zero,neg_pos,neg_inj,sub_pos,sub_neg,eq_comm]
  by_cases X : upper (t.b-t.a) <;> by_cases Y : upper (t.c-t.a) <;>
    simp [val,e1,e2,parity,X,Y]

theorem corner {t : Triangle} (ht : t.Pos) :
    θ t.a t.b t.c = A (t.c - t.a) - A (t.b - t.a) +
    π * ((val t t.a (1,0) (0,1) + val t t.a (-1,0) (0,-1) : ℤ) : ℝ) := by
  rw [arc_angle _ ht,arc,probe_parity ht]

end EP634.Plane.Ray
end
