import EP634.Metric
import Mathlib.Analysis.Normed.Affine.MazurUlam

/-!
# Congruence of filled Euclidean triangles

A linear functional strictly greater at one vertex than at the other
two exposes that vertex. Every generating set for a nondegenerate
triangular convex hull must therefore contain all three vertices.
Mazur–Ulam allows this observation to be used with an arbitrary ambient
Euclidean isometry equivalence.
-/

noncomputable section
namespace EP634.Plane

/-- Congruence defined only by the two filled Euclidean sets. -/
def Triangle.HullRigid (s t : Triangle) : Prop :=
  ∃ e : EPlane ≃ᵢ EPlane, e '' (convexHull ℝ s.vertices) = convexHull ℝ t.vertices

private theorem exposed_mem {a b c : EPlane} (f : EPlane →ₗ[ℝ] ℝ)
    (hb : f b < f a) (hc : f c < f a)
    {S : Set EPlane} (hS : convexHull ℝ S = convexHull ℝ {a,b,c}) : a ∈ S := by
  let V := {p : EPlane | f p < f a ∨ p = a}
  have hv : Convex ℝ V := by
    rw [convex_iff_forall_pos]
    intro x hx y hy u v hu hv huv
    change f (u • x + v • y) < f a ∨ u • x + v • y = a
    simp only [map_add, map_smul, smul_eq_mul]
    have he : u * f a + v * f a = f a := by rw [← add_mul, huv, one_mul]
    rcases hx with hx | rfl <;> rcases hy with hy | rfl
    · exact .inl ((add_lt_add (mul_lt_mul_of_pos_left hx hu)
        (mul_lt_mul_of_pos_left hy hv)).trans_eq he)
    · exact .inl ((add_lt_add_right (mul_lt_mul_of_pos_left hx hu) _).trans_eq he)
    · exact .inl ((add_lt_add_left (mul_lt_mul_of_pos_left hy hv) _).trans_eq he)
    · exact .inr (by rw [← add_smul, huv, one_smul])
  have hv' : ({a,b,c} : Set EPlane) ⊆ V := by
    intro x hx
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
    rcases hx with rfl|rfl|rfl
    · exact .inr rfl
    · exact .inl hb
    · exact .inl hc
  have hs : S ⊆ V :=
    (subset_convexHull ℝ S).trans (hS ▸ convexHull_min hv' hv)
  by_contra ha
  have sub : S ⊆ {p | f p < f a} := by
    intro p hp
    exact (hs hp).resolve_right (fun h => ha (h ▸ hp))
  have ha' : a ∈ convexHull ℝ S := by
    rw [hS]
    exact subset_convexHull ℝ _ (by simp)
  exact (lt_irrefl (f a)) (convexHull_min sub (convex_halfSpace_lt f.isLinear (f a)) ha')

private def face (b c : Point) : EPlane →ₗ[ℝ] ℝ where
  toFun p := (b.2 - c.2) * p 0 + (c.1 - b.1) * p 1
  map_add' p q := by simp only [PiLp.add_apply]; ring
  map_smul' r p := by simp only [PiLp.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

private theorem corner_mem {a b c : Point} (h : 0 < det a b c) {S : Set EPlane}
    (hS : convexHull ℝ S = convexHull ℝ {euclid a,euclid b,euclid c}) : euclid a ∈ S := by
  refine exposed_mem (face b c) ?_ ?_ hS
  · change (b.2-c.2) * b.1 + (c.1-b.1) * b.2 < (b.2-c.2) * a.1 + (c.1-b.1) * a.2
    unfold det at h
    linarith
  · change (b.2-c.2) * c.1 + (c.1-b.1) * c.2 < (b.2-c.2) * a.1 + (c.1-b.1) * a.2
    unfold det at h
    linarith

/-- Every generating set of a nondegenerate triangular hull contains its vertices. -/
theorem vertices_subset_of_hull_eq {t : Triangle} (ht : t.Pos) {S : Set EPlane}
    (hS : convexHull ℝ S = convexHull ℝ t.vertices) : t.vertices ⊆ S := by
  intro p hp
  simp only [Triangle.vertices, Set.mem_insert_iff, Set.mem_singleton_iff] at hp
  rcases hp with rfl|rfl|rfl
  · exact corner_mem ht hS
  · have h : 0 < det t.b t.c t.a := by unfold Triangle.Pos det at ht; unfold det; linarith
    apply corner_mem h
    rw [hS]
    congr 1
    ext p
    simp only [Triangle.vertices, Set.mem_insert_iff, Set.mem_singleton_iff]
    tauto
  · have h : 0 < det t.c t.a t.b := by unfold Triangle.Pos det at ht; unfold det; linarith
    apply corner_mem h
    rw [hS]
    congr 1
    ext p
    simp only [Triangle.vertices, Set.mem_insert_iff, Set.mem_singleton_iff]
    tauto

theorem isometry_image_hull (e : EPlane ≃ᵢ EPlane) (S : Set EPlane) :
    e '' (convexHull ℝ S) = convexHull ℝ (e '' S) :=
  e.toRealAffineIsometryEquiv.toAffineEquiv.toAffineMap.image_convexHull S

/-- An isometry takes one nondegenerate triangular hull to another iff it
takes the vertex sets to one another. The same isometry works in both directions. -/
theorem isometry_vertices_iff_hull {s t : Triangle} (hs : s.Pos) (ht : t.Pos)
    (e : EPlane ≃ᵢ EPlane) :
    e '' s.vertices = t.vertices ↔ e '' (convexHull ℝ s.vertices) = convexHull ℝ t.vertices := by
  constructor
  · intro he
    rw [isometry_image_hull, he]
  · intro he
    have he' : e.symm '' convexHull ℝ t.vertices = convexHull ℝ s.vertices := by
      rw [← he, Set.image_image]
      simp
    rw [isometry_image_hull] at he he'
    apply Set.Subset.antisymm _ (vertices_subset_of_hull_eq ht he)
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨y,hy,h⟩ := vertices_subset_of_hull_eq hs he' hx
    rw [← h, e.apply_symm_apply]
    exact hy

/-- The metric formulation refers to the whole filled Euclidean triangles
and allows rotations, translations and reflections. -/
theorem congruent_iff_hullRigid {s t : Triangle} (hs : s.Pos) (ht : t.Pos) :
    s.Congruent t ↔ s.HullRigid t := by
  rw [congruent_iff_rigid hs ht]
  exact exists_congr (isometry_vertices_iff_hull hs ht)

end EP634.Plane
end
