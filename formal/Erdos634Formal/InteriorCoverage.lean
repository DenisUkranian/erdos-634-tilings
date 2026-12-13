import Mathlib

/-!
# Erdős 634 Criterion §1: what the winding indicator identity proves

If the sum of the indicators of N tile interiors is EXACTLY the
indicator of the target interior at every point, then the interiors
cover the target and no two tile interiors overlap. We formalize
the purely finite combinatorial consequence using the count of
all pieces containing each point.

This does NOT prove the crucial planar-topological step asserting
that cancellation of oriented boundaries produces that indicator
identity; that implication remains a separate missing proof obligation.
-/

namespace Erdos634
namespace InteriorCoverage

universe u v

variable {ι : Type u} {α : Type v}
variable [Fintype ι] [DecidableEq ι]

/-- Number of pieces containing a point. -/
noncomputable def countAt (P : ι → Set α) (x : α) : ℕ := by
  classical
  exact (Finset.univ.filter (fun i => x ∈ P i)).card

/-- Precisely the two possible values of the indicator identity. -/
def UnitCountIdentity (P : ι → Set α) (T : Set α) : Prop :=
  ∀ x, (x ∈ T → countAt P x = 1) ∧
    (x ∉ T → countAt P x = 0)

/-- An interior point of a piece contributes positively to the count. -/
theorem countAt_pos_of_mem (P : ι → Set α) (x : α) (i : ι)
    (hi : x ∈ P i) : 0 < countAt P x := by
  classical
  unfold countAt
  apply Finset.card_pos.mpr
  refine ⟨i, ?_⟩
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩

/-- The indicator identity forces exact pointwise covering. -/
theorem unit_count_mem_iff (P : ι → Set α) (T : Set α)
    (h : UnitCountIdentity P T) (x : α) :
    x ∈ T ↔ ∃ i, x ∈ P i := by
  constructor
  · intro hx
    have hc : countAt P x = 1 := (h x).1 hx
    have hp : 0 < countAt P x := by omega
    classical
    unfold countAt at hp
    obtain ⟨i, hi⟩ := Finset.card_pos.mp hp
    exact ⟨i, (Finset.mem_filter.mp hi).2⟩
  · rintro ⟨i, hi⟩
    by_contra hn
    have hz : countAt P x = 0 := (h x).2 hn
    have hp : 0 < countAt P x := countAt_pos_of_mem P x i hi
    omega

/-- The pieces have union exactly the target (pointwise, not a.e.). -/
theorem union_pieces_eq_target (P : ι → Set α) (T : Set α)
    (h : UnitCountIdentity P T) :
    (⋃ i, P i) = T := by
  ext x
  simpa using (unit_count_mem_iff P T h x).symm

/-- Two distinct pieces cannot contain the same point. -/
theorem no_double_membership (P : ι → Set α) (T : Set α)
    (h : UnitCountIdentity P T)
    (i j : ι) (hij : i ≠ j) (x : α)
    (hi : x ∈ P i) (hj : x ∈ P j) : False := by
  classical
  have hx : x ∈ T := (unit_count_mem_iff P T h x).mpr ⟨i, hi⟩
  have hc : countAt P x = 1 := (h x).1 hx
  let S : Finset ι := Finset.univ.filter (fun k => x ∈ P k)
  have hs : S.card ≤ 1 := by
    dsimp [S]
    unfold countAt at hc
    omega
  have hsi : i ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩
  have hsj : j ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj⟩
  exact hij ((Finset.card_le_one.mp hs) i hsi j hsj)

/-- Applied to interiors, this is the no-overlap conclusion of the
winding argument in Criterion §1, conditional only on its key identity. -/
theorem interiors_do_not_overlap
    [TopologicalSpace α] (P : ι → Set α) (T : Set α)
    (h : UnitCountIdentity (fun i => Set.interior (P i)) (Set.interior T))
    (i j : ι) (hij : i ≠ j) :
    Disjoint (Set.interior (P i)) (Set.interior (P j)) := by
  rw [Set.disjoint_left]
  intro x hi hj
  exact no_double_membership
    (fun k => Set.interior (P k)) (Set.interior T) h i j hij x hi hj

end InteriorCoverage
end Erdos634
