import EP634.SmallWalk
import EP634.Letters
import EP634.Reach

namespace EP634.Code
open EP634.Plane
variable {n : ℕ}

theorem travel_small (T : Triangle) (ts : Fin n → Triangle)
    (z : Fin 3 → ℝ) (F : Fin n → Bool) (hc : ∀ i, Canon (ts i) z (F i))
    (ht : T.Pos) (ho : ∀ i, (ts i).Pos)
    (hd : ∀ i, det (ts i).a (ts i).b (ts i).c = 1)
    (hm : Matched T ts)
    (ha : T.a = (0,0)) (hb : T.b.2 = 0) :
    ∃ w : Ticket n, ∃ e : Equiv.Perm (Fin n),
      ∀ i : Fin n, recover (List.ofFn (expand tag w)) (data T z) i = trip (ts (e i)) := by
  obtain ⟨σ,hσ⟩ := (matched_iff_perm T ts).mp hm
  let x := data T z
  have next_step (i : Slot n) (hne : (σ i).1 ≠ none) :
      ∃ u : Letter, state F (σ i).1 = some u.2.1 ∧
        faces T ts (σ i).1 = step x (tag (state F i.1) u) (faces T ts i.1) := by
    obtain ⟨he,hl⟩ := hσ i
    generalize σ i = p at *
    rcases p with ⟨_ | j,r⟩
    · exact (hne rfl).elim
    · obtain ⟨l,_,e⟩ := one_letter T ts z F hc hd i (slot_ne ht ho i) j r he hl
      exact ⟨l,e⟩
  obtain ⟨w,e,he⟩ := walk_ticket σ (no_closed_pack ho σ hσ) (faces T ts) (state F) rfl tag (step x) next_step
  refine ⟨w,e,fun i => ?_⟩
  unfold recover
  rw [start_data T ts z ha hb]
  exact he i

end EP634.Code
