import Erdos634Formal.InteriorCoverage

/-!
# Erdős 634: coverage and disjointness away from internal seams

For a genuine triangle dissection, the sum of indicators of *open*
tile interiors equals the indicator of the open target only AWAY
from the tile edges. At a point on an internal seam both sides
of the purported pointwise equality differ: the target interior has
indicator 1 and every open tile interior has indicator 0.

The earlier `InteriorCoverage.UnitCountIdentity` is therefore too
strong as a geometric premise. This module proves the correct
finite-family result: the unit-count identity on ANY DENSE subset
implies exact CLOSED covering and disjoint OPEN interiors, provided
the regions are regular closed.

No claim is made that a port certificate yields the indicator
identity on a dense set: that is still the missing winding theorem.
-/

namespace Erdos634
namespace BoundaryFreeCoverage

open InteriorCoverage

universe u v

variable {ι : Type u} {α : Type v}
variable [Fintype ι] [DecidableEq ι]

/-- Correct formulation of the winding indicator statement: only
the good points, away from the finite union of seam segments,
are required to satisfy the unit-count identity. -/
def UnitCountIdentityOn (P : ι → Set α) (T good : Set α) : Prop :=
  ∀ x ∈ good, (x ∈ T → countAt P x = 1) ∧
    (x ∉ T → countAt P x = 0)

theorem mem_iff_of_unit_count_on
    (P : ι → Set α) (T good : Set α)
    (h : UnitCountIdentityOn P T good)
    (x : α) (hx : x ∈ good) :
    x ∈ T ↔ ∃ i, x ∈ P i := by
  constructor
  · intro ht
    have hc : countAt P x = 1 := (h x hx).1 ht
    have hpos : 0 < countAt P x := by omega
    classical
    unfold countAt at hpos
    obtain ⟨i, hi⟩ := Finset.card_pos.mp hpos
    exact ⟨i, (Finset.mem_filter.mp hi).2⟩
  · rintro ⟨i, hi⟩
    by_contra hn
    have hz : countAt P x = 0 := (h x hx).2 hn
    have hp : 0 < countAt P x := countAt_pos_of_mem P x i hi
    omega

theorem no_double_of_unit_count_on
    (P : ι → Set α) (T good : Set α)
    (h : UnitCountIdentityOn P T good)
    (x : α) (hx : x ∈ good)
    (i j : ι) (hij : i ≠ j)
    (hi : x ∈ P i) (hj : x ∈ P j) : False := by
  classical
  have ht : x ∈ T :=
    (mem_iff_of_unit_count_on P T good h x hx).mpr ⟨i, hi⟩
  have hc : countAt P x = 1 := (h x hx).1 ht
  let S : Finset ι := Finset.univ.filter (fun k => x ∈ P k)
  have hs : S.card ≤ 1 := by
    dsimp [S]
    unfold countAt at hc
    omega
  have hsi : i ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩
  have hsj : j ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj⟩
  exact hij ((Finset.card_le_one.mp hs) i hsi j hsj)

section Topology
variable [TopologicalSpace α]

/-- Two open sets agreeing on a dense subset can differ on the
exceptional set, but their CLOSURES must coincide. This is the
appropriate statement for tile interiors meeting on seams. -/
theorem closure_union_eq_of_dense_agreement
    (P : ι → Set α) (T good : Set α)
    (hgood : Dense good)
    (hopen : ∀ i, IsOpen (P i))
    (htopen : IsOpen T)
    (hagree : ∀ x ∈ good, (x ∈ T ↔ ∃ i, x ∈ P i)) :
    (⋃ i, closure (P i)) = closure T := by
  let U : Set α := ⋃ i, P i
  have hUopen : IsOpen U := isOpen_iUnion hopen
  have hUG : U ∩ good = T ∩ good := by
    ext x
    constructor
    · rintro ⟨hu, hg⟩
      exact ⟨(hagree x hg).mpr (Set.mem_iUnion.mp hu), hg⟩
    · rintro ⟨ht, hg⟩
      exact ⟨Set.mem_iUnion.mpr ((hagree x hg).mp ht), hg⟩
  have hUT : U ⊆ closure T := by
    calc
      U ⊆ closure (U ∩ good) := hgood.open_subset_closure_inter hUopen
      _ = closure (T ∩ good) := by rw [hUG]
      _ ⊆ closure T := closure_mono Set.inter_subset_left
  have hTU : T ⊆ closure U := by
    calc
      T ⊆ closure (T ∩ good) := hgood.open_subset_closure_inter htopen
      _ = closure (U ∩ good) := by rw [← hUG]
      _ ⊆ closure U := closure_mono Set.inter_subset_left
  have hclosures : closure U = closure T :=
    Set.Subset.antisymm
      (closure_minimal hUT isClosed_closure)
      (closure_minimal hTU isClosed_closure)
  have hclosed : IsClosed (⋃ i, closure (P i)) :=
    isClosed_iUnion_of_finite (fun i => isClosed_closure)
  have hfinite : closure U = ⋃ i, closure (P i) := by
    apply Set.Subset.antisymm
    · apply closure_minimal
      · intro x hx
        obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hx
        exact Set.mem_iUnion.mpr ⟨i, subset_closure hi⟩
      · exact hclosed
    · apply Set.iUnion_subset
      intro i
      have hi : P i ⊆ U := by
        intro x hx
        exact Set.mem_iUnion.mpr ⟨i, hx⟩
      exact closure_mono hi
  exact hfinite.symm.trans hclosures

/-- Disjointness holds even ON the excluded seams, as an assertion
about the open interiors: any nonempty overlap would itself be open,
and would intersect the dense good set. -/
theorem disjoint_of_dense_uniqueness
    (P : ι → Set α) (good : Set α)
    (hgood : Dense good)
    (hopen : ∀ i, IsOpen (P i))
    (hunique : ∀ x ∈ good, ∀ i j, i ≠ j →
      x ∈ P i → x ∈ P j → False)
    (i j : ι) (hij : i ≠ j) :
    Disjoint (P i) (P j) := by
  apply Set.disjoint_left.mpr
  intro x hi hj
  have hop : IsOpen (P i ∩ P j) := (hopen i).inter (hopen j)
  obtain ⟨y, hyg, hyij⟩ :=
    hgood.exists_mem_open hop ⟨x, ⟨hi, hj⟩⟩
  exact hunique y hyg i j hij hyij.1 hyij.2

/-- The mathematical replacement for the too-strong
`exact_dissection_from_indicator` hypothesis: an equality of
indicator counts away from closed seams is enough for a finite
regular-closed dissection. -/
theorem exact_dissection_from_dense_indicator
    (P : ι → Set α) (T good : Set α)
    (hgood : Dense good)
    (hindicator : UnitCountIdentityOn
      (fun i => interior (P i)) (interior T) good)
    (hPregular : ∀ i, closure (interior (P i)) = P i)
    (hTregular : closure (interior T) = T) :
    (⋃ i, P i) = T ∧
    ∀ i j : ι, i ≠ j →
      Disjoint (interior (P i)) (interior (P j)) := by
  have hcover : (⋃ i, closure (interior (P i))) =
      closure (interior T) :=
    closure_union_eq_of_dense_agreement
      (fun i => interior (P i)) (interior T) good
      hgood (fun i => isOpen_interior) isOpen_interior
      (fun x hx =>
        mem_iff_of_unit_count_on
          (fun i => interior (P i)) (interior T) good
          hindicator x hx)
  constructor
  · simpa only [hPregular, hTregular] using hcover
  · intro i j hij
    exact disjoint_of_dense_uniqueness
      (fun i => interior (P i)) good hgood
      (fun i => isOpen_interior)
      (fun x hx i j hne hi hj =>
        no_double_of_unit_count_on
          (fun i => interior (P i)) (interior T) good
          hindicator x hx i j hne hi hj)
      i j hij

end Topology
end BoundaryFreeCoverage
end Erdos634
