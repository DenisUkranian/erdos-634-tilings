import EP634.Normalize

/-!
# Reducing the side labels of each tile to one bit

Cyclically permuting the vertices changes neither the signed area nor
any boundary evaluation. After such a permutation, the squared length of
the first side is fixed and only the order of the other two can vary.
No distinctness of the three lengths is required.
-/
noncomputable section
namespace EP634.Code
open EP634.Plane

def Canon (t : Triangle) (z : Fin 3 → ℝ) (s : Bool) : Prop :=
  t.sides = (if s then (z 0,z 2,z 1) else (z 0,z 1,z 2))

private def cycle (t : Triangle) : Triangle := ⟨t.b,t.c,t.a⟩

private theorem cycle_det (t : Triangle) :
    det (cycle t).a (cycle t).b (cycle t).c = det t.a t.b t.c := by
  simp only [cycle,det]
  ring

private theorem cycle_boundary (H : Line → Point → ℤ) (t : Triangle) :
    boundary H (cycle t) = boundary H t := by
  simp only [cycle,boundary]
  abel

private def reference (t : Triangle) : Fin 3 → ℝ := ![t.sides.1,t.sides.2.1,t.sides.2.2]

private theorem relabel {s t : Triangle} (h : s.Congruent t) :
    ∃ (u : Triangle) (b : Bool), det u.a u.b u.c = det t.a t.b t.c ∧
      (∀ H, boundary H u = boundary H t) ∧ Canon u (reference s) b := by
  simp only [Triangle.Congruent, Triangle.sides, Prod.mk.injEq] at h
  rcases h with ⟨h₁,h₂,h₃⟩|⟨h₁,h₂,h₃⟩|⟨h₁,h₂,h₃⟩|⟨h₁,h₂,h₃⟩|⟨h₁,h₂,h₃⟩|⟨h₁,h₂,h₃⟩ <;>
    [ refine ⟨t,false,rfl,fun _ => rfl,?_⟩
    ; refine ⟨cycle (cycle t),false,?_,?_,?_⟩
    ; refine ⟨cycle t,false,?_,?_,?_⟩
    ; refine ⟨t,true,rfl,fun _ => rfl,?_⟩
    ; refine ⟨cycle t,true,?_,?_,?_⟩
    ; refine ⟨cycle (cycle t),true,?_,?_,?_⟩ ]
  all_goals first
    | solve | simp only [cycle_det]
    | solve | intro H; simp only [cycle_boundary]
    | solve | simp [Canon, reference, cycle, Triangle.sides, h₁, h₂, h₃]

theorem canon_congruent {s t : Triangle} {z : Fin 3 → ℝ} {b c : Bool}
    (hs : Canon s z b) (ht : Canon t z c) : s.Congruent t := by
  unfold Canon at hs ht
  unfold Triangle.Congruent
  rw [hs, ht]
  cases b <;> cases c <;> simp

theorem canonical {n : ℕ} (h : Tileable n) :
    ∃ (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ) (flags : Fin n → Bool),
      T.a = (0,0) ∧ T.b.2 = 0 ∧ det T.a T.b T.c = (n:ℝ) ∧
      (∀ i, det (ts i).a (ts i).b (ts i).c = 1) ∧
      (∀ i j, (ts i).Congruent (ts j)) ∧ Matched T ts ∧
      (∀ i, Canon (ts i) z (flags i)) := by
  obtain ⟨T,ts,ha,hb,hd,hu,hc,hm⟩ := normal_form h
  let k : Fin n := ⟨0,h.1⟩
  choose u flags hdu hbu hcanon using fun i => relabel (hc k i)
  refine ⟨T,u,reference (ts k),flags,ha,hb,hd,fun i => (hdu i).trans (hu i),
    fun i j => canon_congruent (hcanon i) (hcanon j),?_,hcanon⟩
  intro H
  simp only [hbu]
  exact hm H

end EP634.Code
end
