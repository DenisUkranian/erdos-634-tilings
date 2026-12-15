import EP634.Plane

/-!
# Vertex contribution to the endpoint balance

At a vertex the opposite side inequality is strict in a whole neighborhood.
The two incident inequalities can switch as the second probe direction is
reversed only if the first direction is parallel to one of their lines.
The determinant identity fixes the sign of the switch.
-/
noncomputable section
open scoped Classical
namespace EP634.Plane

private def wedge (a b c e : ℝ) : ℤ :=
  if (0 < a ∨ (a = 0 ∧ 0 < b)) ∧ (0 < c ∨ (c = 0 ∧ 0 < e)) then 1 else 0

private lemma wedge_diff (a b c e : ℝ) (h : a*e < c*b) :
    wedge a b c e - wedge a (-b) c (-e) -
      wedge (-a) b (-c) e + wedge (-a) (-b) (-c) (-e) =
    (if a = 0 then (1:ℤ) else 0) - (if c = 0 then 1 else 0) := by
  by_cases ha : a = 0
  · subst a
    rw [zero_mul] at h
    rcases (mul_pos_iff.mp h) with ⟨hc,hb⟩|⟨hc,hb⟩
    · simp [wedge, hc, hb, hc.ne', hb.ne', not_lt_of_ge hc.le, not_lt_of_ge hb.le]
    · simp [wedge, hc, hb, hc.ne, hb.ne, not_lt_of_ge hc.le, not_lt_of_ge hb.le]
  by_cases hc : c = 0
  · subst c
    rw [zero_mul] at h
    rcases (mul_neg_iff.mp h) with ⟨ha',he⟩|⟨ha',he⟩
    · simp [wedge, ha, ha', he, not_lt_of_ge ha'.le, not_lt_of_ge he.le]
    · simp [wedge, ha, ha', he, not_lt_of_ge ha'.le, not_lt_of_ge he.le]
  simp [wedge, ha, hc]

private lemma wedge_val (t : Triangle) (ht : t.Pos) (d w : Point) :
    val t t.a d w = wedge (cross (t.b - t.a) d) (cross (t.b - t.a) w)
      (cross (t.a - t.c) d) (cross (t.a - t.c) w) := by
  have h1 : det t.a t.b t.a = 0 := by simp [det]
  have h2 : 0 < det t.b t.c t.a := by
    unfold Triangle.Pos det at ht
    unfold det
    linarith
  have h3 : det t.c t.a t.a = 0 := by simp [det,mul_comm]
  simp [val,sector,lex,h1,h2,h3,wedge]

private lemma cross_neg (u v : Point) : cross u (-v) = -cross u v := by
  simp only [cross,Prod.fst_neg,Prod.snd_neg]
  ring

theorem at_vertex (t : Triangle) (ht : t.Pos) (d w : Point) (hw : 0 < cross d w) :
    val t t.a d w - val t t.a d (-w) - val t t.a (-d) w + val t t.a (-d) (-w) =
    (if cross (t.b-t.a) d = 0 then (1 : ℤ) else 0) -
      (if cross (t.a-t.c) d = 0 then 1 else 0) := by
  simp only [wedge_val t ht,cross_neg]
  apply wedge_diff
  have hh := mul_pos ht hw
  simp only [cross,det,Prod.fst_sub,Prod.snd_sub] at hh ⊢
  linarith only [hh]
end EP634.Plane
end
