import EP634.Plane

/-!
Away from vertices at most one supporting line contains the base point.
The mixed difference therefore vanishes even on a seam.
-/
noncomputable section
open scoped Classical
namespace EP634.Plane

private lemma unique_meet {a b c p : Point} (ht : 0 < det a b c)
    (h₁ : det a b p = 0) (h₂ : det b c p = 0) : p = b := by
  have h₃ : det a b c * (p.1 - b.1) = 0 := by
    unfold det at *
    linear_combination (c.1-b.1) * h₁ - (b.1-a.1) * h₂
  have h₄ : det a b c * (p.2 - b.2) = 0 := by
    unfold det at *
    linear_combination (c.2-b.2) * h₁ - (b.2-a.2) * h₂
  exact Prod.ext (sub_eq_zero.mp ((mul_eq_zero.mp h₃).resolve_left ht.ne'))
    (sub_eq_zero.mp ((mul_eq_zero.mp h₄).resolve_left ht.ne'))

private theorem cross_neg_right (u d : Point) : cross u (-d) = -cross u d := by
  simp only [cross,Prod.fst_neg,Prod.snd_neg]
  ring

theorem not_vertex (t : Triangle) (ht : t.Pos) (p d w : Point)
    (ha : p ≠ t.a) (hb : p ≠ t.b) (hc : p ≠ t.c) :
    val t p d w - val t p d (-w) - val t p (-d) w + val t p (-d) (-w) = 0 := by
  have ht' : 0 < det t.b t.c t.a := by
    unfold Triangle.Pos det at ht
    unfold det
    linarith
  have ht'' : 0 < det t.c t.a t.b := by
    unfold Triangle.Pos det at ht
    unfold det
    linarith
  by_cases h₁ : det t.a t.b p = 0
  · have h₂ : det t.b t.c p ≠ 0 := fun h => hb (unique_meet ht h₁ h)
    have h₃ : det t.c t.a p ≠ 0 := fun h => ha (unique_meet ht'' h h₁)
    by_cases hx : cross (t.b - t.a) d = 0 <;>
      simp [val,sector,lex,h₁,h₂,h₃,cross_neg_right,hx]
  by_cases h₂ : det t.b t.c p = 0
  · have h₃ : det t.c t.a p ≠ 0 := fun h => hc (unique_meet ht' h₂ h)
    by_cases hx : cross (t.c - t.b) d = 0 <;>
      simp [val,sector,lex,h₁,h₂,h₃,cross_neg_right,hx]
  by_cases h₃ : det t.c t.a p = 0
  · by_cases hx : cross (t.a - t.c) d = 0 <;>
      simp [val,sector,lex,h₁,h₂,h₃,cross_neg_right,hx]
  simp [val,sector,lex,h₁,h₂,h₃]

end EP634.Plane
end
