import EP634.Plane
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Congruence as an ambient Euclidean isometry

The metric here is that of the Euclidean plane, including reflections.
For a nondegenerate ordered triple, the affine chart from two barycentric
coordinates is a bijection onto the whole plane. Its distance formula
involves only the three squared side lengths.
-/

noncomputable section
namespace EP634.Plane

abbrev EPlane := EuclideanSpace ℝ (Fin 2)

def euclid (p : Point) : EPlane := !₂[p.1, p.2]

def Triangle.vertices (t : Triangle) : Set EPlane := {euclid t.a, euclid t.b, euclid t.c}

def Triangle.Rigid (s t : Triangle) : Prop :=
  ∃ e : EPlane ≃ᵢ EPlane, e '' s.vertices = t.vertices

theorem euclid_dist_sq (p q : Point) : dist (euclid p) (euclid q) ^ 2 = dist2 p q := by
  rw [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.sq_sqrt (by positivity)]
  simp only [Real.dist_eq, sq_abs]
  rfl

private def coords : Point ≃ EPlane where
  toFun := euclid
  invFun p := (p 0, p 1)
  left_inv _ := rfl
  right_inv p := by ext i; fin_cases i <;> rfl

private def param (t : Triangle) (u : Point) : Point :=
  (t.a.1 + u.1 * (t.b.1 - t.a.1) + u.2 * (t.c.1 - t.a.1),
   t.a.2 + u.1 * (t.b.2 - t.a.2) + u.2 * (t.c.2 - t.a.2))

private def chart (t : Triangle) (h : det t.a t.b t.c ≠ 0) : Point ≃ Point where
  toFun := param t
  invFun p := (det t.a p t.c / det t.a t.b t.c, det t.a t.b p / det t.a t.b t.c)
  left_inv u := by
    ext <;> simp only [param] <;> field_simp <;> unfold det <;> ring
  right_inv p := by
    ext <;> simp only [param] <;> field_simp <;> unfold det <;> ring

private def frame (t : Triangle) (h : det t.a t.b t.c ≠ 0) : Point ≃ EPlane :=
  (chart t h).trans coords

private theorem frame_dist (t : Triangle) (h : det t.a t.b t.c ≠ 0) (u v : Point) :
    dist (frame t h u) (frame t h v) ^ 2 =
      (u.1-v.1) * (u.1-v.1 + (u.2-v.2)) * t.sides.2.2 +
      (u.2-v.2) * (u.1-v.1 + (u.2-v.2)) * t.sides.2.1 -
      (u.1-v.1) * (u.2-v.2) * t.sides.1 := by
  change dist (euclid (param t u)) (euclid (param t v)) ^ 2 = _
  rw [euclid_dist_sq]
  simp only [Triangle.sides, dist2, param]
  ring

private theorem ordered_rigid {s t : Triangle} (hs : det s.a s.b s.c ≠ 0)
    (ht : det t.a t.b t.c ≠ 0) (he : t.sides = s.sides) : s.Rigid t := by
  let f := (frame s hs).symm.trans (frame t ht)
  have hf (u : Point) : f (frame s hs u) = frame t ht u := by simp [f]
  have hi : Isometry f := by
    rw [isometry_iff_dist_eq]
    intro x y
    obtain ⟨u,rfl⟩ := (frame s hs).surjective x
    obtain ⟨v,rfl⟩ := (frame s hs).surjective y
    rw [hf, hf, ← sq_eq_sq₀ dist_nonneg dist_nonneg, frame_dist, frame_dist, he]
  refine ⟨⟨f,hi⟩, ?_⟩
  change f '' s.vertices = t.vertices
  have ha : f (euclid s.a) = euclid t.a := by
    have h := hf (0,0)
    change f (euclid (param s (0,0))) = euclid (param t (0,0)) at h
    simpa [param] using h
  have hb : f (euclid s.b) = euclid t.b := by
    have h := hf (1,0)
    change f (euclid (param s (1,0))) = euclid (param t (1,0)) at h
    simpa [param] using h
  have hc : f (euclid s.c) = euclid t.c := by
    have h := hf (0,1)
    change f (euclid (param s (0,1))) = euclid (param t (0,1)) at h
    simpa [param] using h
  simp only [Triangle.vertices, Set.image_insert_eq, Set.image_singleton, ha, hb, hc]

private theorem dist2_comm (p q : Point) : dist2 p q = dist2 q p := by
  rw [← euclid_dist_sq, ← euclid_dist_sq, dist_comm]

private theorem to_rigid {s t : Triangle} (hs : s.Pos) (ht : t.Pos)
    (h : s.Congruent t) : s.Rigid t := by
  unfold Triangle.Pos at hs ht
  have perm (x y z : Point) (hd : det x y z ≠ 0)
      (hv : {euclid x, euclid y, euclid z} = s.vertices)
      (he : t.sides = (dist2 y z, dist2 z x, dist2 x y)) : s.Rigid t := by
    obtain ⟨e,he'⟩ := ordered_rigid (s := ⟨x,y,z⟩) hd ht.ne' he
    exact ⟨e, by rw [← hv]; exact he'⟩
  unfold Triangle.Congruent Triangle.sides at h
  rcases h with h|h|h|h|h|h <;>
    [ exact ordered_rigid hs.ne' ht.ne' h
    ; refine perm s.b s.c s.a ?_ ?_ h
    ; refine perm s.c s.a s.b ?_ ?_ h
    ; refine perm s.a s.c s.b ?_ ?_ ?_
    ; refine perm s.b s.a s.c ?_ ?_ ?_
    ; refine perm s.c s.b s.a ?_ ?_ ?_ ]
  all_goals first
    | solve | unfold det at hs ⊢; intro h0; linarith
    | solve | unfold Triangle.vertices; ext p; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto
    | solve | simpa only [Triangle.sides, dist2_comm] using h

private theorem order_three {α : Type} {x y z a b c : α}
    (hx : x = a ∨ x = b ∨ x = c)
    (hy : y = a ∨ y = b ∨ y = c)
    (hz : z = a ∨ z = b ∨ z = c)
    (hxy : x ≠ y) (hyz : y ≠ z) (hzx : z ≠ x) :
    (x = a ∧ y = b ∧ z = c) ∨ (x = b ∧ y = c ∧ z = a) ∨
    (x = c ∧ y = a ∧ z = b) ∨ (x = a ∧ y = c ∧ z = b) ∨
    (x = b ∧ y = a ∧ z = c) ∨ (x = c ∧ y = b ∧ z = a) := by
  rcases hx with rfl|rfl|rfl <;> rcases hy with rfl|rfl|rfl <;> rcases hz with rfl|rfl|rfl
  all_goals first | contradiction | simp

private theorem of_rigid {s t : Triangle} (ht : t.Pos) (h : s.Rigid t) :
    s.Congruent t := by
  obtain ⟨e,he⟩ := h
  let f (p : Point) := e.symm (euclid p)
  have hf : Function.Injective f := e.symm.injective.comp coords.injective
  have mem (p : Point) (hp : euclid p ∈ t.vertices) :
      f p = euclid s.a ∨ f p = euclid s.b ∨ f p = euclid s.c := by
    rw [← he] at hp
    obtain ⟨x,hx,hxe⟩ := hp
    change e.symm (euclid p) = _ ∨ e.symm (euclid p) = _ ∨ e.symm (euclid p) = _
    rw [← hxe, e.symm_apply_apply]
    exact hx
  have hn : t.a ≠ t.b ∧ t.b ≠ t.c ∧ t.c ≠ t.a := by
    unfold Triangle.Pos det at ht
    refine ⟨?_,?_,?_⟩ <;> intro h0 <;> rw [h0] at ht <;> linarith
  have ho := order_three (mem t.a (by simp [Triangle.vertices]))
    (mem t.b (by simp [Triangle.vertices])) (mem t.c (by simp [Triangle.vertices]))
    (hf.ne hn.1) (hf.ne hn.2.1) (hf.ne hn.2.2)
  have heq : t.sides = (dist (f t.b) (f t.c)^2, dist (f t.c) (f t.a)^2,
      dist (f t.a) (f t.b)^2) := by
    simp only [f, e.symm.dist_eq, euclid_dist_sq, Triangle.sides]
  rw [Triangle.Congruent, heq]
  rcases ho with ⟨ha,hb,hc⟩|⟨ha,hb,hc⟩|⟨ha,hb,hc⟩|⟨ha,hb,hc⟩|⟨ha,hb,hc⟩|⟨ha,hb,hc⟩
  all_goals simp [ha, hb, hc, euclid_dist_sq, Triangle.sides, dist2_comm]

/-- Equality of the three sides up to permutation is equivalent to
an ambient Euclidean isometry taking one vertex set onto the other. -/
theorem congruent_iff_rigid {s t : Triangle} (hs : s.Pos) (ht : t.Pos) :
    s.Congruent t ↔ s.Rigid t :=
  ⟨to_rigid hs ht, of_rigid ht⟩

end EP634.Plane
end
