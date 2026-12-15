import EP634.Finite

/-!
# Squared edge lengths

All directed tile edges use the three squared side lengths of one chosen
tile. The three extra entries account for the outside edges, whose
directions in the slot convention are reversed.
-/

noncomputable section
namespace EP634.Plane

theorem dist2_swap (a b : Point) : dist2 a b = dist2 b a := by
  unfold dist2
  ring

def palette {n : ℕ} (T : Triangle) (ts : Fin n → Triangle) (z : Fin n) : Fin 6 → ℝ :=
  ![dist2 (ts z).b (ts z).c, dist2 (ts z).c (ts z).a, dist2 (ts z).a (ts z).b,
    dist2 T.b T.c, dist2 T.c T.a, dist2 T.a T.b]

theorem palette_child {n : ℕ} (T : Triangle) (ts : Fin n → Triangle) (z : Fin n)
    (hc : ∀ i j, (ts i).Congruent (ts j)) (j : Fin n) (r : Fin 3) :
    ∃ i : Fin 3, dist2 (src T ts (some j, r)) (dst T ts (some j, r)) =
      palette T ts z (Fin.castAdd 3 i) := by
  have h := hc z j
  simp only [Triangle.Congruent, Triangle.sides, Prod.mk.injEq] at h
  rcases h with ⟨h₁,h₂,h₃⟩|⟨h₁,h₂,h₃⟩|⟨h₁,h₂,h₃⟩|⟨h₁,h₂,h₃⟩|⟨h₁,h₂,h₃⟩|⟨h₁,h₂,h₃⟩
  all_goals
    fin_cases r
    · first | exact ⟨0,h₃⟩ | exact ⟨1,h₃⟩ | exact ⟨2,h₃⟩
    · first | exact ⟨0,h₁⟩ | exact ⟨1,h₁⟩ | exact ⟨2,h₁⟩
    · first | exact ⟨0,h₂⟩ | exact ⟨1,h₂⟩ | exact ⟨2,h₂⟩

theorem palette_parent {n : ℕ} (T : Triangle) (ts : Fin n → Triangle) (z : Fin n)
    (hc : ∀ i j, (ts i).Congruent (ts j)) (p : Slot n) :
    ∃ i : Fin 6, dist2 (src T ts p) (dst T ts p) = palette T ts z i := by
  rcases p with ⟨_|j,r⟩
  · fin_cases r
    · exact ⟨4,dist2_swap T.a T.c⟩
    · exact ⟨3,dist2_swap T.c T.b⟩
    · exact ⟨5,dist2_swap T.b T.a⟩
  · obtain ⟨i,hi⟩ := palette_child T ts z hc j r
    exact ⟨Fin.castAdd 3 i,hi⟩

end EP634.Plane
end
