import EP634.EqualArea

/-!
# Every tile is reached by the endpoint matching
A forward-closed set of triangle indices containing the outer triangle
has a complement with zero total signed area. All remaining triangles
are positively oriented, so the complement must be empty.
-/
noncomputable section
open scoped Classical
namespace EP634.Plane
namespace Reach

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

private theorem invariant {α : Type} [Fintype α] (σ : Equiv.Perm α) (P : α → Prop)
    (hc : ∀ i, P i → P (σ i)) (i : α) : P i ↔ P (σ i) := by
  let A := Finset.univ.filter P
  have hmem (j : α) : j ∈ A ↔ P j := by simp [A]
  have him : A.image σ = A := by
    apply Finset.eq_of_subset_of_card_le
    · intro k hk
      obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hk
      exact (hmem _).mpr (hc j ((hmem j).mp hj))
    · exact (Finset.card_image_of_injective A σ.injective).ge
  refine ⟨hc i, fun h => ?_⟩
  have hm := (hmem _).mpr h
  rw [← him] at hm
  obtain ⟨j,hj,he⟩ := Finset.mem_image.mp hm
  exact σ.injective he ▸ (hmem j).mp hj

end Reach
open Reach

theorem no_closed_pack {n : ℕ} {T : Triangle} {ts : Fin n → Triangle}
    (ho : ∀ i, (ts i).Pos) (σ : Equiv.Perm (Slot n))
    (hσ : ∀ i, src T ts i = dst T ts (σ i) ∧
      line (src T ts i) (dst T ts i) = line (src T ts (σ i)) (dst T ts (σ i)))
    (S : Finset (Option (Fin n))) (h0 : none ∈ S)
    (hc : ∀ i : Slot n, i.1 ∈ S → (σ i).1 ∈ S) : S = Finset.univ := by
  let w (j : Option (Fin n)) : ℝ := if j ∈ S then 0 else 1
  have hw (i : Slot n) : w i.1 = w (σ i).1 := by
    have hi : i.1 ∈ S ↔ (σ i).1 ∈ S := invariant σ (fun j => j.1 ∈ S) hc i
    simp only [w,hi]
  have hz : ∑ i : Slot n, w i.1 * cross (src T ts i) (dst T ts i) = 0 := by
    simp_rw [cross_diff (src T ts _) (dst T ts _),mul_sub]
    rw [Finset.sum_sub_distrib,sub_eq_zero]
    refine Fintype.sum_equiv σ _ _ (fun i => ?_)
    rw [(hσ i).2,(hσ i).1,hw i]
  have hd (t : Triangle) : det t.a t.b t.c =
      cross t.a t.b + cross t.b t.c + cross t.c t.a := by
    unfold cross det
    ring
  rw [Fintype.sum_prod_type,Fintype.sum_option] at hz
  have hnone : w none = 0 := by simp [w,h0]
  simp only [Fin.sum_univ_three,hnone,zero_mul,zero_add,← mul_add] at hz
  change (∑ i, w (some i) * (cross (ts i).a (ts i).b + cross (ts i).b (ts i).c +
      cross (ts i).c (ts i).a)) = 0 at hz
  simp_rw [← hd] at hz
  have hw0 (i : Fin n) : 0 ≤ w (some i) := by unfold w; split <;> norm_num
  have hzero := (Finset.sum_eq_zero_iff_of_nonneg
    (fun i _ => mul_nonneg (hw0 i) (ho i).le)).mp hz
  apply Finset.eq_univ_of_forall
  rintro (_|i)
  · exact h0
  · by_contra h
    have he := hzero i (Finset.mem_univ _)
    simp only [w,if_neg h,one_mul] at he
    exact (ho i).ne' he

end EP634.Plane
end
