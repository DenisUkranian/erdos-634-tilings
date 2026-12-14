import Erdos634Formal.GeometricTarget
import Erdos634Formal.InteriorCoverage

/-!
# Erdős 634: From an indicator identity to a genuine triangular tiling

The port construction in Criterion §1 is supposed to yield a pointwise
identity between the indicators of *interiors* of Euclidean triangles.
This module packages the exact remaining consequence:

* indicator identity -> no pair of tile interiors overlaps;
* indicator identity + regular closedness -> exact closed coverage;
* with the genuine geometric congruence and cardinality hypotheses,
  the original predicate `IsTriangleTileCount N` follows.

We do NOT assume the port certificate implies the indicator identity.
That global winding/transport theorem remains an open obligation.

The equalities identifying the relative interior used by
`Affine.Triangle` with the topological interior of `closedInterior`
are explicit hypotheses, rather than quietly postulated.
-/

namespace Erdos634
namespace ActualIndicatorBridge

open GeometricTarget InteriorCoverage

/-- A rigorous bridge from a unit interior-indicator identity to the
original geometric tiling predicate. The remaining geometric tasks
are visibly named hypotheses, not axioms or `sorry` declarations. -/
theorem tile_count_of_unit_indicator
    (N : ℕ) (target : Triangle) (tiles : Finset Triangle)
    (hcard : tiles.card = N)
    (hcongruent : ∀ t₁ t₂ : tiles, Congruent t₁.1 t₂.1)
    (hidentity : UnitCountIdentity
      (fun t : tiles => interior t.1.closedInterior)
      (interior target.closedInterior))
    (hregularTiles : ∀ t : tiles,
      closure (interior t.1.closedInterior) = t.1.closedInterior)
    (hregularTarget :
      closure (interior target.closedInterior) = target.closedInterior)
    (hinterior : ∀ t : tiles,
      t.1.interior = interior t.1.closedInterior) :
    IsTriangleTileCount N := by
  classical
  let P : tiles → Set (EuclideanSpace ℝ (Fin 2)) :=
    fun t => t.1.closedInterior
  have hsplit :=
    exact_dissection_from_indicator P target.closedInterior
      hidentity hregularTiles hregularTarget
  refine ⟨target, tiles, hcard, ?_, hcongruent, ?_⟩
  · intro t₁ t₂ hne
    have hd : Disjoint (interior (P t₁)) (interior (P t₂)) :=
      hsplit.2 t₁ t₂ hne
    change Disjoint (interior t₁.1.closedInterior)
      (interior t₂.1.closedInterior) at hd
    rw [← hinterior t₁, ← hinterior t₂] at hd
    exact Set.disjoint_iff_inter_eq_empty.mp hd
  · unfold Covers
    simpa only [P, Set.iUnion_subtype] using hsplit.1

end ActualIndicatorBridge
end Erdos634
