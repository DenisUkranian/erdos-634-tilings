import EP634.Metric
import EP634.Nonsingular

/-!
Coordinate pairs carry the product topology. The linear homeomorphism below
transports convex hulls, their interiors and the covering predicate to the
Euclidean plane used to define isometries.
-/
noncomputable section
namespace EP634.Plane

private def euclidLinear : Point ≃ₗ[ℝ] EPlane where
  toFun := euclid
  invFun p := (p 0, p 1)
  left_inv _ := rfl
  right_inv p := by ext i; fin_cases i <;> rfl
  map_add' p q := by ext i; fin_cases i <;> rfl
  map_smul' c p := by ext i; fin_cases i <;> rfl

theorem bijective_euclid : Function.Bijective euclid := euclidLinear.bijective

theorem hull_euclid (t : Triangle) :
    euclid '' convexHull ℝ {t.a,t.b,t.c} = convexHull ℝ t.vertices := by
  have he : IsLinearMap ℝ euclid := euclidLinear.toLinearMap.isLinear
  rw [he.image_convexHull]
  simp only [Set.image_insert_eq, Set.image_singleton, Triangle.vertices]

theorem interior_hull_euclid (t : Triangle) :
    euclid '' interior (convexHull ℝ {t.a,t.b,t.c}) = interior (convexHull ℝ t.vertices) := by
  rw [← hull_euclid]
  exact euclidLinear.toContinuousLinearEquiv.toHomeomorph.image_interior _

theorem euclid_nonempty_iff (t : Triangle) :
    (interior (convexHull ℝ t.vertices)).Nonempty ↔ det t.a t.b t.c ≠ 0 := by
  rw [← interior_hull_euclid, Set.image_nonempty, interior_nonempty_iff]

theorem covers_iff_euclid {n : ℕ} {T : Triangle} {tiles : Fin n → Triangle}
    (ht : T.Pos) (ho : ∀ i, (tiles i).Pos) :
    Covers T tiles ↔
    (convexHull ℝ T.vertices = ⋃ i, convexHull ℝ (tiles i).vertices) ∧
    Pairwise (fun i j => Disjoint (interior (convexHull ℝ (tiles i).vertices))
      (interior (convexHull ℝ (tiles j).vertices))) := by
  have hc {s : Triangle} (hs : s.Pos) :
      convexHull ℝ s.vertices = euclid '' {p | s.Closed p} := by
    rw [closed_eq_hull hs, hull_euclid]
  have hi {s : Triangle} (hs : s.Pos) :
      interior (convexHull ℝ s.vertices) = euclid '' {p | s.Inside p} := by
    rw [inside_eq_interior hs, interior_hull_euclid]
  unfold Covers
  apply and_congr
  · simp only [hc ht, hc (ho _), ← Set.image_iUnion, Set.image_eq_image bijective_euclid.1]
    rw [Set.ext_iff]
    simp only [Set.mem_iUnion, Set.mem_setOf_eq]
  · simp only [Pairwise, hi (ho _), Set.disjoint_image_iff bijective_euclid.1,
      Set.disjoint_left, Set.mem_setOf_eq]
    constructor
    · intro h i j hij p hpi hpj
      exact hij (h i j p hpi hpj)
    · intro h i j p hi' hj'
      by_contra hij
      exact h hij hi' hj'

end EP634.Plane
end

