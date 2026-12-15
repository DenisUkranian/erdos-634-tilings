import EP634.FanFoldAlign

/-! Cyclic rotation and reflection generate all target labellings.
Reflection reverses every tile's handedness. -/
noncomputable section
namespace EP634.Fan
open Code Plane Structure
namespace Unframed

def cycle (b : Shape) : Shape := ![b 1,b 2,b 0]

def swap (b : Shape) : Shape := ![b 0,b 2,b 1]

variable {n : ℕ} {x b : Shape}
theorem turn_left (h : Placed n x b) : Placed n x (cycle b) := by
  obtain ⟨hn,hx,hb,T,ts,F,a,g,c,d,e⟩ := h
  let U : Triangle := ⟨T.b,T.c,T.a⟩
  refine ⟨hn,hx,?_,U,ts,F,?_,g,?_,d,?_⟩
  · intro i
    fin_cases i <;> first | exact hb 1 | exact hb 2 | exact hb 0
  · simp only [det,U] at a ⊢
    linear_combination a
  · have eq (p : Point) : U.Closed p ↔ T.Closed p := by
      simp only [Triangle.Closed,U]
      tauto
    exact ⟨fun p => (eq p).trans (c.1 p),c.2⟩
  · intro i
    fin_cases i <;> first | exact e 1 | exact e 2 | exact e 0

private def mirror (p : Point) : Point := (p.1,-p.2)

private def reverse (t : Triangle) : Triangle :=
  ⟨mirror t.a,mirror t.c,mirror t.b⟩

private theorem mirror_len (p q : Point) : dist2 (mirror p) (mirror q) = dist2 q p := by
  simp only [mirror,dist2]
  ring

private theorem mirror_det (p q r : Point) :
    det (mirror p) (mirror q) (mirror r) = det q p r := by
  simp only [mirror,det]
  ring

private theorem mirror_area (t : Triangle) :
    det (reverse t).a (reverse t).b (reverse t).c = det t.a t.b t.c := by
  simp only [reverse,mirror,det]
  ring

private theorem mirror_cover {T : Triangle} {ts : Fin n → Triangle}
    (hc : Covers T ts) : Covers (reverse T) (reverse ∘ ts) := by
  have surj : Function.Surjective mirror := fun p => ⟨mirror p,by simp [mirror]⟩
  constructor
  · intro p
    obtain ⟨q,rfl⟩ := surj p
    have eq (t : Triangle) : (reverse t).Closed (mirror q) ↔ t.Closed q := by
      simp only [Triangle.Closed,reverse,mirror_det]
      tauto
    simp only [Function.comp_apply,eq]
    exact hc.1 q
  · intro i j p
    obtain ⟨q,rfl⟩ := surj p
    have eq (t : Triangle) : (reverse t).Inside (mirror q) ↔ t.Inside q := by
      simp only [Triangle.Inside,reverse,mirror_det]
      tauto
    simp only [Function.comp_apply,eq]
    exact hc.2 i j q

theorem flip_target (h : Placed n x b) : Placed n x (swap b) := by
  obtain ⟨hn,hx,hb,T,ts,F,a,g,c,d,e⟩ := h
  refine ⟨hn,hx,?_,reverse T,reverse ∘ ts,fun i => !(F i),(mirror_area T).trans a,
    fun i => (mirror_area (ts i)).trans (g i),mirror_cover c,?_,?_⟩
  · intro i
    fin_cases i <;> first | exact hb 0 | exact hb 2 | exact hb 1
  · intro i
    specialize d i
    cases h : F i <;> simp [Canon,Function.comp_apply,reverse,Triangle.sides,
      mirror_len,h] at d ⊢ <;> tauto
  · intro i
    fin_cases i
    · change (b 0)^2 = 2 * dist2 (mirror T.c) (mirror T.b)
      rw [mirror_len]; exact e 0
    · change (b 2)^2 = 2 * dist2 (mirror T.b) (mirror T.a)
      rw [mirror_len]; exact e 2
    · change (b 1)^2 = 2 * dist2 (mirror T.a) (mirror T.c)
      rw [mirror_len]; exact e 1

private theorem orders (i j k : Fin 3) (h : i ≠ j) (g : j ≠ k) (u : i ≠ k) :
    (i = 0 ∧ j = 1 ∧ k = 2) ∨ (i = 1 ∧ j = 2 ∧ k = 0) ∨ (i = 2 ∧ j = 0 ∧ k = 1) ∨
    (i = 0 ∧ j = 2 ∧ k = 1) ∨ (i = 2 ∧ j = 1 ∧ k = 0) ∨ (i = 1 ∧ j = 0 ∧ k = 2) := by
  revert i j k
  decide

theorem permute (h : Placed n x b) (f : Equiv.Perm (Fin 3)) : Placed n x (b ∘ f) := by
  have hh := orders (f 0) (f 1) (f 2) (f.injective.ne (by decide))
    (f.injective.ne (by decide)) (f.injective.ne (by decide))
  rcases hh with ⟨i,j,k⟩|⟨i,j,k⟩|⟨i,j,k⟩|⟨i,j,k⟩|⟨i,j,k⟩|⟨i,j,k⟩
  · convert h using 1
    funext l
    fin_cases l <;> simp [i,j,k]
  · convert turn_left h using 1
    funext l
    fin_cases l <;> simp [i,j,k,cycle]
  · convert turn_left (turn_left h) using 1
    funext l
    fin_cases l <;> simp [i,j,k,cycle]
  · convert flip_target h using 1
    funext l
    fin_cases l <;> simp [i,j,k,swap]
  · convert turn_left (flip_target h) using 1
    funext l
    fin_cases l <;> simp [i,j,k,cycle,swap]
  · convert turn_left (turn_left (flip_target h)) using 1
    funext l
    fin_cases l <;> simp [i,j,k,cycle,swap]

end Unframed

theorem permute_target {n : ℕ} {x b : Structure.Shape} (h : Code.ValidShape n x b)
    (f : Equiv.Perm (Fin 3)) : Code.ValidShape n x (b ∘ f) :=
  Unframed.align (Unframed.permute (Unframed.forget h) f)

end EP634.Fan
end
