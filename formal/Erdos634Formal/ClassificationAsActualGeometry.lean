import Erdos634Formal.ClassificationBridge
import Erdos634Formal.GeometricTarget

/-!
# Erdős 634: exact interface between the geometry and the quadratic formula

The two sides of the actual problem are now *typed*:
(1) the FormalConjectures-compatible set of counts of finite tilings by
    genuinely nondegenerate, congruent Euclidean triangles, and
(2) the arithmetic quadratic progression formula of the draft.

The theorem isolates THREE open geometric/mathematical obligations.
In particular, it does not define an artificial "tiling" in terms of
the coefficient function. A successful kernel check of this conditional
theorem is not a proof of any of the three hypotheses.
-/

namespace Erdos634
namespace ClassificationAsActualGeometry

open GeometricTarget ClassificationBridge

/-- The exact global classification follows *if and only if the
required input theorems can be independently established*. The inputs
are explicit quantified hypotheses, not axioms or skipped goals. -/
theorem actual_spectrum_eq_quadratic_formula_given_bridges
    (Base : ℕ → Prop) (C H : ℕ → ℕ)
    (hcriterion : ∀ N, IsTriangleTileCount N ↔ 0 < C N)
    (hbase : ∀ N, IsTriangleTileCount N →
      ∃ d m : ℕ, Base d ∧ 0 < m ∧ N = d * m ^ 2)
    (hthreshold : ∀ d, Base d → 0 < H d)
    (htail : ∀ d m, Base d → H d ≤ m →
      IsTriangleTileCount (d * m ^ 2)) :
    ActualSpectrum =
      {N : ℕ | SourceFormula Base C H N} := by
  ext N
  exact source_classification_from_three_inputs
    IsTriangleTileCount Base C H
    hcriterion hbase hthreshold htail N

end ClassificationAsActualGeometry
end Erdos634
