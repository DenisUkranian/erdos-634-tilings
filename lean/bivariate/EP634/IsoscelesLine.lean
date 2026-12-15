import EP634.HeronBase

/-!
# The isosceles line
If a nonnegative matrix preserves the Heron ratio on (1,1,t) identically,
the image of this line is its ordinary dilation up to a permutation.
-/
noncomputable section
namespace EP634.Heron.Iso

def G (a b c : ℝ) : ℝ := (a+b+c)*(-a+b+c)*(a-b+c)*(a+b-c)

def Good (N a b c u v w : ℝ) : Prop :=
  ∀ t : ℝ, G (a+u*t) (b+v*t) (c+w*t) = N*t^2*(4-t^2)

variable {N a b c u v w : ℝ}

theorem Good.turn (h : Good N a b c u v w) : Good N b c a v w u := by
  intro t
  rw [← h t]
  unfold G
  ring

private theorem degenerate (hN : 0 < N) (h : Good N a b c u v w) (he : a = b+c) :
    a = 0 ∨ b = 0 ∨ c = 0 := by
  have hv : -u+v+w ≠ 0 := by
    intro hh
    have hz := h 1
    unfold G at hz
    rw [show -(a+u*1)+(b+v*1)+(c+w*1) = 0 by linarith] at hz
    linarith
  have hz : a*b*c*(-u+v+w) = 0 := by
    subst a
    have h1 := h 1
    have h2 := h 2
    have h3 := h (-1)
    have h4 := h (-2)
    unfold G at h1 h2 h3 h4
    linear_combination (8*h1 - h2 - 8*h3 + h4)/96
  simpa only [mul_eq_zero,hv,or_false,or_assoc] using hz

private theorem one_zero (hN : 0 < N) (hn : 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c)
    (h : Good N a b c u v w) : a = 0 ∨ b = 0 ∨ c = 0 := by
  have hz : G a b c = 0 := by simpa using h 0
  simp only [G,mul_eq_zero] at hz
  obtain ⟨ha,hb,hc⟩ := hn
  rcases hz with ((h₀|h₁)|h₂)|h₃
  · exact Or.inl (by linarith)
  · exact degenerate hN h (by linarith)
  · rcases degenerate hN h.turn (by linarith) with h|h|h <;> tauto
  · rcases degenerate hN h.turn.turn (by linarith) with h|h|h <;> tauto

private theorem zero_first (hN : 0 < N) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w) (h : Good N 0 b c u v w) :
    b = c ∧ u = b ∧ v = 0 ∧ w = 0 ∧ N = b^4 := by
  have he : b = c := by
    have hz : G 0 b c = 0 := by simpa using h 0
    simp only [G,mul_eq_zero] at hz
    rcases hz with ((h|h)|h)|h <;> linarith
  subst c
  let d := u^2 - (v-w)^2
  have aux (t : ℝ) (ht : t ≠ 0) :
      d * ((2*b+(v+w)*t)^2 - u^2*t^2) = N*(4-t^2) := by
    apply mul_left_cancel₀ (pow_ne_zero 2 ht)
    have hh := h t
    unfold d
    unfold G at hh
    linear_combination hh
  have h1 := aux 1 one_ne_zero
  have h2 := aux 2 (by norm_num)
  have h3 := aux (-1) (by norm_num)
  have hd : d ≠ 0 := fun hz => by rw [hz] at h1; linarith
  have hb' : b ≠ 0 := by
    intro h0
    rw [h0] at h1 h2
    linarith
  have hsum : v + w = 0 := by
    apply mul_left_cancel₀ (mul_ne_zero hd hb')
    linear_combination (h1 - h3)/8
  have hv' : v = 0 := by linarith
  have hw' : w = 0 := by linarith
  have hu' : u = b := by
    have hsq : b^2 = u^2 := by
      apply mul_left_cancel₀ hd
      rw [hsum] at h2
      linear_combination h2/4
    nlinarith
  refine ⟨rfl,hu',hv',hw',?_⟩
  unfold d at h1
  rw [hv',hw',hu'] at h1
  linear_combination -h1/3

theorem Good.rigid (hN : 0 < N) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w) (h : Good N a b c u v w) :
    (a = 0 ∧ b = c ∧ u = b ∧ v = 0 ∧ w = 0 ∧ N = b^4) ∨
    (b = 0 ∧ c = a ∧ v = c ∧ w = 0 ∧ u = 0 ∧ N = c^4) ∨
    (c = 0 ∧ a = b ∧ w = a ∧ u = 0 ∧ v = 0 ∧ N = a^4) := by
  rcases one_zero hN ⟨ha,hb,hc⟩ h with rfl|rfl|rfl
  · exact Or.inl ⟨rfl,zero_first hN hb hc hu hv hw h⟩
  · exact Or.inr (Or.inl ⟨rfl,zero_first hN hc ha hv hw hu h.turn⟩)
  · exact Or.inr (Or.inr ⟨rfl,zero_first hN ha hb hw hu hv h.turn.turn⟩)

end EP634.Heron.Iso
end
