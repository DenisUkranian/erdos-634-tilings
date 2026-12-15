import EP634.Equivalence
import EP634.EqualArea

/-!
# A Euclidean normal form for triangular tilings

Translate the first outer vertex to the origin, rotate its outgoing edge
to the horizontal axis and rescale so every tile determinant is one.
The coordinate map is bijective on the entire plane. Consequently the
argument preserves exact coverage, also at non-edge-to-edge junctions.
-/

noncomputable section
namespace EP634.Plane
namespace Normalization

variable (o : Point) (u v : ℝ)

/-- Translation followed by complex multiplication by u - iv. -/
private def coord (p : Point) : Point :=
  (u * (p.1 - o.1) + v * (p.2 - o.2), u * (p.2 - o.2) - v * (p.1 - o.1))

private def image (T : Triangle) : Triangle :=
  ⟨coord o u v T.a, coord o u v T.b, coord o u v T.c⟩

private theorem bijective (h : 0 < u^2 + v^2) :
    Function.Bijective (coord o u v) := by
  let back (p : Point) : Point :=
    (o.1 + (u*p.1 - v*p.2) / (u^2 + v^2), o.2 + (u*p.2 + v*p.1) / (u^2 + v^2))
  have hl : Function.LeftInverse back (coord o u v) := by
    intro p
    ext <;> simp only [back,coord] <;> field_simp [h.ne'] <;> ring
  have hr : Function.RightInverse back (coord o u v) := by
    intro p
    ext <;> simp only [back,coord] <;> field_simp [h.ne'] <;> ring
  exact ⟨hl.injective,hr.surjective⟩

private theorem coord_det (a b c : Point) :
    det (coord o u v a) (coord o u v b) (coord o u v c) =
      (u^2 + v^2) * det a b c := by
  simp only [det,coord]
  ring

private theorem coord_dist (a b : Point) :
    dist2 (coord o u v a) (coord o u v b) = (u^2 + v^2) * dist2 a b := by
  simp only [dist2,coord]
  ring

private theorem congruent {s t : Triangle} (h : s.Congruent t) :
    (image o u v s).Congruent (image o u v t) := by
  simp only [Triangle.Congruent,Triangle.sides,image,coord_dist,Prod.mk.injEq] at h ⊢
  rcases h with ⟨h,k,l⟩|⟨h,k,l⟩|⟨h,k,l⟩|⟨h,k,l⟩|⟨h,k,l⟩|⟨h,k,l⟩ <;> simp [h,k,l]

private theorem covers {n : ℕ} {T : Triangle} {ts : Fin n → Triangle}
    (hp : 0 < u^2 + v^2) (h : Covers T ts) :
    Covers (image o u v T) (fun i => image o u v (ts i)) := by
  have surj := (bijective o u v hp).surjective
  constructor
  · intro q
    obtain ⟨p,rfl⟩ := surj q
    simp only [Triangle.Closed,image,coord_det,mul_nonneg_iff_of_pos_left hp]
    exact h.1 p
  · intro i j q
    obtain ⟨p,rfl⟩ := surj q
    simp only [Triangle.Inside,image,coord_det,mul_pos_iff_of_pos_left hp]
    exact h.2 i j p

private theorem base_pos {T : Triangle} (h : T.Pos) :
    0 < (T.b.1 - T.a.1)^2 + (T.b.2 - T.a.2)^2 := by
  by_cases hx : T.b.1 - T.a.1 = 0
  · have hy : T.b.2 - T.a.2 ≠ 0 := by
      intro he
      simp [Triangle.Pos,det,hx,he] at h
    exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero hy)
  · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero hx) (sq_nonneg _)

private theorem coefficients {T : Triangle} (ht : T.Pos) {d : ℝ} (hd : 0 < d) :
    ∃ u v : ℝ, 0 < u^2 + v^2 ∧ (u^2 + v^2) * d = 1 ∧
      (coord T.a u v T.b).2 = 0 := by
  let x := T.b.1 - T.a.1
  let y := T.b.2 - T.a.2
  have hb : 0 < x^2 + y^2 := base_pos ht
  have hm := mul_pos hb hd
  let c := Real.sqrt ((x^2 + y^2) * d)⁻¹
  have hc : c^2 = ((x^2 + y^2) * d)⁻¹ := Real.sq_sqrt (inv_nonneg.mpr hm.le)
  have h : ((c*x)^2 + (c*y)^2) * d = 1 := by
    calc
      _ = c^2 * ((x^2 + y^2) * d) := by ring
      _ = 1 := by rw [hc,inv_mul_cancel₀ hm.ne']
  refine ⟨c*x,c*y,?_,h,?_⟩
  · exact (mul_pos_iff_of_pos_right hd).mp (by rw [h]; norm_num)
  · change c*x*y - c*y*x = 0
    ring

end Normalization
open Normalization

theorem normal_form {n : ℕ} (h : Tileable n) :
    ∃ (T : Triangle) (ts : Fin n → Triangle),
      T.a = (0,0) ∧ T.b.2 = 0 ∧ det T.a T.b T.c = (n:ℝ) ∧
      (∀ i, det (ts i).a (ts i).b (ts i).c = 1) ∧
      (∀ i j, (ts i).Congruent (ts j)) ∧ Matched T ts := by
  obtain ⟨hn,T,ts,ht,hs,hc,hcov⟩ := h
  let z : Fin n := ⟨0,hn⟩
  obtain ⟨u,v,hp,hu,hb⟩ := coefficients ht (d := det (ts z).a (ts z).b (ts z).c) (hs z)
  let f := image T.a u v
  have hpos (t : Triangle) (h : t.Pos) : (f t).Pos := by
    simp only [Triangle.Pos,f,image,coord_det]
    exact mul_pos hp h
  have hm : Matched (f T) (fun i => f (ts i)) :=
    (covers_iff_matched (hpos T ht) (fun i => hpos (ts i) (hs i))).mp (covers T.a u v hp hcov)
  have hunit (i : Fin n) : det (f (ts i)).a (f (ts i)).b (f (ts i)).c = 1 := by
    simp only [f,image,coord_det]
    rw [equal_det (hs i) (hs z) (hc i z)]
    exact hu
  refine ⟨f T,fun i => f (ts i),?_,hb,?_,hunit,fun i j => congruent T.a u v (hc i j),hm⟩
  · simp [f,image,coord]
  · rw [matched_det hm]
    simp [hunit]

end EP634.Plane
end
