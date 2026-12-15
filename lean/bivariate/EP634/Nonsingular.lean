import EP634.Convex
import EP634.Probe

/-!
Nondegeneracy can be expressed topologically, with no orientation convention.
The degenerate case includes coincident vertices.
-/
noncomputable section
namespace EP634.Plane
open scoped Topology
open Filter

private theorem on_line_empty {S : Set Point} {a b : Point} (hab : a ≠ b)
    (h : S ⊆ line a b) : ¬ (interior (convexHull ℝ S)).Nonempty := by
  have hc : Convex ℝ (line a b) := by
    intro p hp q hq u v _ _ huv
    change det a b p = 0 at hp
    change det a b q = 0 at hq
    change det a b (u • p + v • q) = 0
    rw [show v = 1 - u by linarith]
    simp only [det, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    unfold det at hp hq
    linear_combination u * hp + (1-u) * hq
  rintro ⟨p,hp⟩
  let f := fun x : ℝ => (p.1+x, p.2+x^2)
  have hf : Continuous f := by unfold f; fun_prop
  have hlim : Tendsto f (𝓝[>] (0 : ℝ)) (𝓝 p) := by
    simpa [f] using (hf.continuousWithinAt (x := 0) (s := Set.Ioi 0)).tendsto
  obtain ⟨x,hx,hx'⟩ := ((off_edge hab p).and
    (hlim.eventually (isOpen_interior.eventually_mem hp))).exists
  exact hx (convexHull_min h hc (interior_subset hx'))

private theorem pos_nonempty {t : Triangle} (ht : t.Pos) :
    (interior (convexHull ℝ {t.a, t.b, t.c})).Nonempty := by
  rw [← inside_eq_interior ht]
  refine ⟨((t.a.1+t.b.1+t.c.1)/3, (t.a.2+t.b.2+t.c.2)/3), ?_⟩
  unfold Triangle.Pos det at ht
  simp only [Set.mem_setOf_eq, Triangle.Inside, det]
  exact ⟨by linarith, by linarith, by linarith⟩

theorem interior_nonempty_iff (t : Triangle) :
    (interior (convexHull ℝ {t.a, t.b, t.c})).Nonempty ↔ det t.a t.b t.c ≠ 0 := by
  constructor
  · intro hi he
    by_cases hab : t.a = t.b
    · by_cases hac : t.a = t.c
      · have hn : t.a ≠ (t.a.1 + 1, t.a.2) := by
          intro hh
          have hx := congrArg Prod.fst hh
          exact (show t.a.1 ≠ t.a.1 + 1 by linarith) hx
        refine on_line_empty hn ?_ hi
        simp [← hab, ← hac, line, det]
      · refine on_line_empty hac ?_ hi
        simp [← hab, Set.insert_subset_iff, line, det, mul_comm]
    · refine on_line_empty hab ?_ hi
      simp [Set.insert_subset_iff, line, show det t.a t.b t.a = 0 by simp [det],
        show det t.a t.b t.b = 0 by simp [det,mul_comm], he]
  · intro hn
    rcases lt_or_gt_of_ne hn with h | h
    · have ht : (Triangle.mk t.a t.c t.b).Pos := by
        simp only [Triangle.Pos, det]
        unfold det at h
        linarith
      have hr : ({t.a, t.b, t.c} : Set Point) = {t.a, t.c, t.b} := by
        ext
        simp [or_comm]
      rw [hr]
      exact pos_nonempty (t := ⟨t.a, t.c, t.b⟩) ht
    · exact pos_nonempty (t := t) h

end EP634.Plane
end

