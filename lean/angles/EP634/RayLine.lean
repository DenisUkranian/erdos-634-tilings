import EP634.Ray

/-! A line direction is chosen in (0,π]. The two possible half turns
are distinguished by whether the underlying rays change half plane. -/
noncomputable section
open scoped Classical
namespace EP634.Plane.Ray
open Real

theorem lower {x : Point} (hx : x ≠ 0) :
    ¬upper x ↔ x.2 < 0 ∨ x.2 = 0 ∧ 0 < x.1 := by
  have h : x.1 ≠ 0 ∨ x.2 ≠ 0 := by
    by_contra! h
    exact hx (Prod.ext h.1 h.2)
  unfold upper
  constructor
  · intro hn
    push_neg at hn
    rcases hn.1.lt_or_eq with h2|h2
    · exact .inl h2
    exact .inr ⟨h2,lt_of_le_of_ne (hn.2 h2) (h.resolve_right (not_not.mpr h2)).symm⟩
  · rintro (a|⟨a,b⟩) (c|⟨c,d⟩) <;> linarith

theorem A_range {x : Point} (hx : x ≠ 0) : 0 < A x ∧ A x ≤ π := by
  refine ⟨?_,Complex.arg_le_pi _⟩
  unfold A
  split
  · rename_i h
    have hm : 0 ≤ (z x).im := by
      change 0 ≤ x.2
      rcases h with h|h
      · exact h.le
      · exact h.1.ge
    refine lt_of_le_of_ne (Complex.arg_nonneg_iff.mpr hm) ?_
    intro he
    have hp := Complex.arg_eq_zero_iff.mp he.symm
    change 0 ≤ x.1 ∧ x.2 = 0 at hp
    rcases h with h|h <;> linarith
  · rename_i hn
    have h := (lower hx).mp hn
    have hm : 0 ≤ (-z x).im := by
      change 0 ≤ -x.2
      rcases h with h|h <;> linarith
    refine lt_of_le_of_ne (Complex.arg_nonneg_iff.mpr hm) ?_
    intro he
    have hp := Complex.arg_eq_zero_iff.mp he.symm
    change 0 ≤ -x.1 ∧ -x.2 = 0 at hp
    rcases h with h|h <;> linarith

theorem length_pos {x : Point} (hx : x ≠ 0) : 0 < ‖z x‖ := by
  apply norm_pos_iff.mpr
  intro h
  exact hx (Prod.ext (congrArg Complex.re h) (congrArg Complex.im h))

def parity (x y : Point) : ℝ := if upper x ↔ upper y then 0 else 1

def arc (x y : Point) : ℝ := A y - A x + π * parity x y

private theorem coordinates (x : Point) :
    ‖z x‖ * cos (A x) = (if upper x then x.1 else -x.1) ∧
    ‖z x‖ * sin (A x) = (if upper x then x.2 else -x.2) := by
  unfold A
  by_cases h : upper x
  · simp only [if_pos h]
    exact ⟨Complex.norm_mul_cos_arg _,Complex.norm_mul_sin_arg _⟩
  · simp only [if_neg h]
    rw [← norm_neg (z x),Complex.norm_mul_cos_arg,Complex.norm_mul_sin_arg]
    exact ⟨rfl,rfl⟩

theorem trig (x y : Point) :
    (‖z x‖ * ‖z y‖) * sin (arc x y) = cross x y ∧
    (‖z x‖ * ‖z y‖) * cos (arc x y) = x.1*y.1 + x.2*y.2 := by
  obtain ⟨a,b⟩ := coordinates x
  obtain ⟨c,d⟩ := coordinates y
  have hsin : (‖z x‖ * ‖z y‖) * sin (A y - A x) =
      (‖z x‖ * cos (A x)) * (‖z y‖ * sin (A y)) -
      (‖z x‖ * sin (A x)) * (‖z y‖ * cos (A y)) := by rw [sin_sub]; ring
  have hcos : (‖z x‖ * ‖z y‖) * cos (A y - A x) =
      (‖z x‖ * cos (A x)) * (‖z y‖ * cos (A y)) +
      (‖z x‖ * sin (A x)) * (‖z y‖ * sin (A y)) := by rw [cos_sub]; ring
  rw [a,b,c,d] at hsin hcos
  by_cases hx : upper x <;> by_cases hy : upper y <;>
    simp [arc,parity,hx,hy,sin_add_pi,cos_add_pi,cross,hsin,hcos] at *
  all_goals constructor <;> ring

theorem aligned {x y : Point} (h : cross x y = 0) (hx : x ≠ 0) (hy : y ≠ 0) :
    A x = A y := by
  have hzero := (mul_eq_zero.mp ((trig x y).1.trans h)).resolve_left
    (mul_pos (length_pos hx) (length_pos hy)).ne'
  have hs : sin (A y - A x) = 0 := by
    unfold arc parity at hzero
    split at hzero <;> simpa [sin_add_pi] using hzero
  obtain ⟨a,b⟩ := A_range hx
  obtain ⟨c,d⟩ := A_range hy
  rcases lt_trichotomy (A x) (A y) with hab|hab|hab
  · exact False.elim ((sin_pos_of_pos_of_lt_pi (sub_pos.mpr hab) (by linarith)).ne' hs)
  · exact hab
  · exact False.elim ((sin_neg_of_neg_of_neg_pi_lt (sub_neg.mpr hab) (by linarith)).ne hs)

theorem arc_range {x y : Point} (h : 0 < cross x y) : 0 < arc x y ∧ arc x y < π := by
  have hx : x ≠ 0 := by intro he; simp [he,cross] at h
  have hy : y ≠ 0 := by intro he; simp [he,cross] at h
  have hs := pos_of_mul_pos_right ((trig x y).1.symm ▸ h : 0 < _ * sin (arc x y))
    (mul_pos (length_pos hx) (length_pos hy)).le
  obtain ⟨a,b⟩ := A_range hx
  obtain ⟨c,d⟩ := A_range hy
  unfold arc parity at hs ⊢
  split
  · rename_i he
    rw [if_pos he,mul_zero,add_zero] at hs
    rw [mul_zero,add_zero]
    refine ⟨?_,by linarith⟩
    apply lt_of_not_ge
    intro e
    rcases e.lt_or_eq with e|e
    · linarith [sin_neg_of_neg_of_neg_pi_lt e (by linarith)]
    · rw [e,sin_zero] at hs
      exact lt_irrefl _ hs
  · rename_i he
    rw [if_neg he,mul_one,sin_add_pi] at hs
    rw [mul_one]
    refine ⟨by linarith,?_⟩
    apply lt_of_not_ge
    intro e
    rcases (show 0 ≤ A y - A x by linarith).lt_or_eq with e|e
    · linarith [sin_pos_of_pos_of_lt_pi e (by linarith)]
    · rw [← e,sin_zero] at hs
      linarith

end EP634.Plane.Ray
end
