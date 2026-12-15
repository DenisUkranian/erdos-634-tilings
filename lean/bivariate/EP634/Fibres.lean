import EP634.Chart

/-! A description of all nonstandard shape pairs by a single parameter,
a bounded list of quartic roots, and finite tests. -/
noncomputable section
open scoped Classical
namespace EP634.Structure
open Heron Code
variable {n : ℕ} {x b : Shape}

def admissible (n : ℕ) (z : Shape × Shape) : Prop :=
  ∃ p : Plan n, ∃ s : Bool, DecodedShape n z.1 z.2 p (shapeR z.1 z.2 s)

/-- One real parameter u. Root sets for the finitely many tables are taken
only on the interval (-1,0) and tested by the finite decoder. -/
def slice (n : ℕ) (u : ℝ) (z : Shape × Shape) : Prop :=
  ∃ M ∈ curves n, ∃ v : ℝ, -1 < v ∧ v < 0 ∧
    defect n M (linePoint n u v) = 0 ∧ point n M u v = z ∧
    ¬standard n z.1 z.2 ∧ proj n z.1 = u ∧ admissible n z

theorem slice_iff (n : ℕ) (u : ℝ) (x b : Shape) :
    slice n u (x,b) ↔ ValidShape n x b ∧ ¬standard n x b ∧ proj n x = u := by
  constructor
  · rintro ⟨_,_,_,_,_,_,_,hn,he,h⟩
    exact ⟨(fixed_shapes _ _ _).mpr h,hn,he⟩
  · rintro ⟨h,hn,rfl⟩
    obtain ⟨M,hM,rfl,hz⟩ := (dichotomy h).resolve_left hn
    obtain ⟨_,_,v,h₁,h₂,he,hp⟩ := chart h.2.1 (constraint h).1 hz
    exact ⟨M,hM,v,h₁,h₂,he,hp,hn,rfl,(fixed_shapes _ _ _).mp h⟩

theorem slice_card (n : ℕ) (u : ℝ) :
    ∃ f : Finset (Shape × Shape), f.card ≤ budget n ∧
      ∀ z, z ∈ f ↔ slice n u z := by
  have hr := (pencil_spec n).2.2.2.2
  have hc (M : curves n) : ∃ a : Finset ℝ, a.card ≤ 4 ∧
      ∀ v, defect n M (linePoint n u v) = 0 ↔ v ∈ a := hr M M.property u
  choose a ha ha' using hc
  let g (M : curves n) := (a M).image (point n M u)
  let F := Finset.univ.biUnion g
  have hF : F.card ≤ budget n := by
    calc
      _ ≤ ∑ M : curves n, (g M).card := Finset.card_biUnion_le
      _ ≤ ∑ _M : curves n, 4 := Finset.sum_le_sum fun M _ => Finset.card_image_le.trans (ha M)
      _ = 4 * (curves n).card := by simp [Nat.mul_comm]
      _ ≤ budget n := Nat.mul_le_mul_left _ (curves_bound n)
  refine ⟨F.filter (slice n u),(Finset.card_filter_le _ _).trans hF,fun z => ?_⟩
  rw [Finset.mem_filter,and_iff_right_of_imp]
  rintro ⟨M,hM,v,_,_,hv,hz,_⟩
  exact Finset.mem_biUnion.mpr ⟨⟨M,hM⟩,Finset.mem_univ _,Finset.mem_image.mpr
    ⟨v,(ha' ⟨M,hM⟩ v).mp hv,hz⟩⟩

theorem pair_iff (n : ℕ) (x b : Shape) :
    ValidShape n x b ↔ (standard n x b ∧ admissible n (x,b)) ∨
      ∃ u : ℝ, 0 < u ∧ u < 1 ∧ slice n u (x,b) := by
  constructor
  · intro h
    by_cases hs : standard n x b
    · exact .inl ⟨hs,(fixed_shapes _ _ _).mp h⟩
    obtain ⟨_,_,_,hd⟩ := (dichotomy h).resolve_left hs
    obtain ⟨ha,hb,_⟩ := chart h.2.1 (constraint h).1 hd
    exact .inr ⟨_,ha,hb,(slice_iff _ _ _ _).mpr ⟨h,hs,rfl⟩⟩
  · rintro (⟨_,h⟩|⟨u,_,_,h⟩)
    · exact (fixed_shapes _ _ _).mpr h
    · exact ((slice_iff _ _ _ _).mp h).1

theorem interval_iff (n : ℕ) : OrdinaryTiling n ↔
    (∃ k : ℕ, 0 < k ∧ n = k^2) ∨
    ∃ u : ℝ, 0 < u ∧ u < 1 ∧ ∃ z, slice n u z := by
  constructor
  · intro h
    obtain ⟨x,b,h⟩ := (ordinary_shapes n).mp h
    rcases (pair_iff n x b).mp h with ⟨⟨k,_,he,_⟩,_⟩|⟨u,hu,hv,hz⟩
    · exact .inl ⟨k,Nat.pos_of_ne_zero (fun hk => by
        have := h.1; simp [he,hk] at this),he⟩
    · exact .inr ⟨u,hu,hv,_,hz⟩
  · rintro (⟨k,hk,rfl⟩|⟨u,hu,hv,⟨x,b⟩,h⟩)
    · exact (ordinary_iff _).mpr (Plane.tileable_square hk)
    · exact (ordinary_shapes n).mpr ⟨x,b,((slice_iff _ _ _ _).mp h).1⟩

end EP634.Structure
end
