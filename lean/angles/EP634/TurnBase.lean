import EP634.Plane

/-! The sum of the corner angles of one face at a specified point. -/
noncomputable section
open scoped Classical
namespace EP634.Plane.Turn

def atPoint (θ : Point → Point → Point → ℝ) (t : Triangle) (p : Point) : ℝ :=
  (if t.a = p then θ t.a t.b t.c else 0) +
  (if t.b = p then θ t.b t.c t.a else 0) +
  (if t.c = p then θ t.c t.a t.b else 0)

variable (θ : Point → Point → Point → ℝ) {t : Triangle}

theorem distinct (ht : t.Pos) : t.a ≠ t.b ∧ t.b ≠ t.c ∧ t.c ≠ t.a := by
  unfold Triangle.Pos det at ht
  refine ⟨?_,?_,?_⟩ <;> intro h <;> simp [h,mul_comm] at ht

theorem atPoint_a (ht : t.Pos) : atPoint θ t t.a = θ t.a t.b t.c := by
  obtain ⟨h₁,_,h₃⟩ := distinct ht
  simp [atPoint,h₁.symm,h₃]

theorem atPoint_b (ht : t.Pos) : atPoint θ t t.b = θ t.b t.c t.a := by
  obtain ⟨h₁,h₂,_⟩ := distinct ht
  simp [atPoint,h₁,h₂.symm]

theorem atPoint_c (ht : t.Pos) : atPoint θ t t.c = θ t.c t.a t.b := by
  obtain ⟨_,h₂,h₃⟩ := distinct ht
  simp [atPoint,h₂,h₃.symm]

end EP634.Plane.Turn
end
