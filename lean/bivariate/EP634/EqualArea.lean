import EP634.Plane
import EP634.Finite

/-! Equality of oriented double areas and area conservation from endpoint matching. -/
noncomputable section
open scoped Classical
namespace EP634.Plane

private def heron (x : ℝ × ℝ × ℝ) : ℝ :=
  (x.1 + x.2.1 + x.2.2)^2 - 2 * (x.1^2 + x.2.1^2 + x.2.2^2)

private theorem heron_eq (s : Triangle) :
    heron s.sides = 4 * (det s.a s.b s.c)^2 := by
  simp only [heron,Triangle.sides,dist2,det]
  ring

theorem equal_det {s t : Triangle} (hs : s.Pos) (ht : t.Pos) (h : s.Congruent t) :
    det s.a s.b s.c = det t.a t.b t.c := by
  have he : heron t.sides = heron s.sides := by
    rcases h with h|h|h|h|h|h <;> rw [h] <;> simp only [heron,Triangle.sides] <;> ring
  rw [heron_eq,heron_eq] at he
  unfold Triangle.Pos at hs ht
  nlinarith

private def anchor (L : Line) : Point :=
  if h : L.Nonempty then h.choose else 0

private theorem cross_diff (a b : Point) :
    cross a b = cross a (anchor (line a b)) - cross b (anchor (line a b)) := by
  have hn : (line a b).Nonempty := ⟨a,by simp [line,det]⟩
  have hp : anchor (line a b) ∈ line a b := by
    rw [anchor,dif_pos hn]
    exact hn.choose_spec
  change det a b (anchor (line a b)) = 0 at hp
  unfold det at hp
  unfold cross
  linarith

theorem matched_det {n : ℕ} {T : Triangle} {ts : Fin n → Triangle} (h : Matched T ts) :
    det T.a T.b T.c = ∑ i, det (ts i).a (ts i).b (ts i).c := by
  obtain ⟨σ,hσ⟩ := (matched_iff_perm T ts).mp h
  have hz : ∑ i : Slot n, cross (src T ts i) (dst T ts i) = 0 := by
    simp_rw [cross_diff (src T ts _) (dst T ts _)]
    rw [Finset.sum_sub_distrib,sub_eq_zero]
    refine Fintype.sum_equiv σ _ _ (fun i => ?_)
    rw [(hσ i).2,(hσ i).1]
  have hd (t : Triangle) : det t.a t.b t.c =
      cross t.a t.b + cross t.b t.c + cross t.c t.a := by
    unfold cross det
    ring
  rw [Fintype.sum_prod_type,Fintype.sum_option] at hz
  simp only [Fin.sum_univ_three] at hz
  change cross T.a T.c + cross T.c T.b + cross T.b T.a +
    (∑ i, (cross (ts i).a (ts i).b + cross (ts i).b (ts i).c +
      cross (ts i).c (ts i).a)) = 0 at hz
  have hneg : cross T.a T.c + cross T.c T.b + cross T.b T.a = -det T.a T.b T.c := by
    unfold cross det
    ring
  rw [hneg] at hz
  simp_rw [← hd] at hz
  exact neg_add_eq_zero.mp hz

theorem matched_det_eq_mul {n : ℕ} {T : Triangle} {ts : Fin n → Triangle}
    (ho : ∀ i, (ts i).Pos) (hc : ∀ i j, (ts i).Congruent (ts j))
    (h : Matched T ts) (j : Fin n) :
    det T.a T.b T.c = (n : ℝ) * det (ts j).a (ts j).b (ts j).c := by
  rw [matched_det h]
  calc
    _ = ∑ _ : Fin n, det (ts j).a (ts j).b (ts j).c :=
      Finset.sum_congr rfl fun i _ => equal_det (ho i) (ho j) (hc i j)
    _ = _ := by simp

end EP634.Plane
end
