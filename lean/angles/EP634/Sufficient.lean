import EP634.Plane

/-!
A signed horizontal ray encodes the interior indicator of one triangle.
Endpoint equality then implies equality of interior counts at every
generic point.
-/

noncomputable section
namespace EP634.Plane
open scoped Classical

private def crossing (a b x : ℝ) : ℤ :=
  if a < 0 ∧ 0 < b then (if 0 < x then 1 else 0)
  else if b < 0 ∧ 0 < a then (if x < 0 then -1 else 0)
  else 0

private theorem straddle {a b c x y z : ℝ}
    (ha : a < 0) (hb : b < 0) (hc : 0 < c)
    (hy : y ≠ 0) (hz : z ≠ 0)
    (area : 0 < x + y + z) (moment : c*x + a*y + b*z = 0) :
    (if 0 < y then (1:ℤ) else 0) + (if z < 0 then -1 else 0) =
      if 0 < x ∧ 0 < y ∧ 0 < z then 1 else 0 := by
  rcases lt_or_gt_of_ne hy with yn|yp <;> rcases lt_or_gt_of_ne hz with zn|zp
  · have xn : x < 0 := by
      by_contra! xp
      linarith only [mul_nonneg hc.le xp, mul_pos_of_neg_of_neg ha yn,
        mul_pos_of_neg_of_neg hb zn,moment]
    linarith
  · simp [not_lt_of_ge yn.le,not_lt_of_ge zp.le]
  · simp [yp,zn,not_lt_of_ge zn.le]
  · have xp : 0 < x := by
      by_contra! xn
      linarith only [mul_nonpos_of_nonneg_of_nonpos hc.le xn, mul_neg_of_neg_of_pos ha yp,
        mul_neg_of_neg_of_pos hb zp,moment]
    simp [xp,yp,zp,not_lt_of_ge zp.le]

private def crossSum (a b c x y z : ℝ) : Prop :=
  crossing a b x + crossing b c y + crossing c a z =
    if 0 < x ∧ 0 < y ∧ 0 < z then 1 else 0

private theorem crossSum_rotate {a b c x y z : ℝ} :
    crossSum b c a y z x → crossSum a b c x y z := by
  simp only [crossSum,add_assoc,add_left_comm,add_comm,and_assoc,and_left_comm,and_comm]
  exact id

private theorem split_sum {a b c x y z : ℝ}
    (hy : y ≠ 0) (hz : z ≠ 0)
    (area : 0 < x + y + z) (moment : c*x + a*y + b*z = 0)
    (hs : (a < 0 ∧ b < 0 ∧ 0 < c) ∨ (0 < a ∧ 0 < b ∧ c < 0)) :
    crossSum a b c x y z := by
  rcases hs with ⟨ha,hb,hc⟩ | ⟨ha,hb,hc⟩
  · simpa [crossSum,crossing,ha,hb,hc,not_lt_of_ge ha.le,not_lt_of_ge hb.le,
      not_lt_of_ge hc.le] using (straddle ha hb hc hy hz area moment)
  · have he := straddle (neg_neg_of_pos ha) (neg_neg_of_pos hb) (neg_pos.mpr hc)
      hy hz area (by linarith)
    simp only [crossSum,crossing,ha,hb,hc,not_lt_of_ge ha.le,not_lt_of_ge hb.le,
      not_lt_of_ge hc.le, and_true, true_and, false_and,and_false, if_false,if_true,zero_add]
    rw [← he]
    rcases lt_or_gt_of_ne hy with yn|yp <;> rcases lt_or_gt_of_ne hz with zn|zp
    · simp [yn,zn,not_lt_of_ge yn.le,not_lt_of_ge zn.le]
    · simp [yn,zp,not_lt_of_ge yn.le,not_lt_of_ge zp.le]
    · simp [yp,zn,not_lt_of_ge yp.le,not_lt_of_ge zn.le]
    · simp [yp,zp,not_lt_of_ge yp.le,not_lt_of_ge zp.le]

private theorem all_sum {a b c x y z : ℝ}
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0)
    (area : 0 < x + y + z) (moment : c*x + a*y + b*z = 0) :
    crossSum a b c x y z := by
  have ca := split_sum hy hz area moment
  have ab := split_sum hz hx (show 0 < y+z+x by linarith) (show a*y+b*z+c*x = 0 by linarith)
  have bc := split_sum hx hy (show 0 < z+x+y by linarith) (show b*z+c*x+a*y = 0 by linarith)
  rcases lt_or_gt_of_ne ha with an|ap <;> rcases lt_or_gt_of_ne hb with bn|bp <;>
    rcases lt_or_gt_of_ne hc with cn|cp
  · have hh : ¬(0 < x ∧ 0 < y ∧ 0 < z) := by
      rintro ⟨xx,yy,zz⟩
      linarith only [mul_neg_of_neg_of_pos cn xx,mul_neg_of_neg_of_pos an yy,
        mul_neg_of_neg_of_pos bn zz,moment]
    simp [crossSum,crossing,hh,not_lt_of_ge an.le,not_lt_of_ge bn.le,not_lt_of_ge cn.le]
  · exact ca (.inl ⟨an,bn,cp⟩)
  · exact crossSum_rotate (crossSum_rotate (bc (.inl ⟨cn,an,bp⟩)))
  · exact crossSum_rotate (ab (.inr ⟨bp,cp,an⟩))
  · exact crossSum_rotate (ab (.inl ⟨bn,cn,ap⟩))
  · exact crossSum_rotate (crossSum_rotate (bc (.inr ⟨cp,ap,bn⟩)))
  · exact ca (.inr ⟨ap,bp,cn⟩)
  · have hh : ¬(0 < x ∧ 0 < y ∧ 0 < z) := by
      rintro ⟨xx,yy,zz⟩
      linarith only [mul_pos cp xx,mul_pos ap yy,mul_pos bp zz,moment]
    simp [crossSum,crossing,hh,not_lt_of_ge ap.le,not_lt_of_ge bp.le,not_lt_of_ge cp.le]

private def right (p : Point) (L : Line) := ∃ t : ℝ, 0 < t ∧ (p.1+t,p.2) ∈ L

private theorem right_iff (a b p : Point) (hy : a.2 < b.2) :
    right p (line a b) ↔ 0 < det a b p := by
  have eq (t : ℝ) : det a b (p.1+t,p.2) = det a b p - t*(b.2-a.2) := by unfold det; ring
  have hp : 0 < b.2-a.2 := sub_pos.mpr hy
  constructor
  · rintro ⟨t,ht,hh⟩
    change det a b (p.1+t,p.2) = 0 at hh
    rw [eq] at hh
    exact (sub_eq_zero.mp hh).symm ▸ mul_pos ht hp
  · intro h
    refine ⟨_,div_pos h hp,?_⟩
    change det a b (p.1+_,p.2) = 0
    rw [eq,div_mul_cancel₀ _ hp.ne', sub_self]

private theorem left_iff (a b p : Point) (hy : b.2 < a.2) :
    right p (line a b) ↔ det a b p < 0 := by
  have eq (q : Point) : det b a q = -det a b q := by unfold det; ring
  have he : line a b = line b a := by
    ext q
    change det a b q = 0 ↔ det b a q = 0
    rw [eq,neg_eq_zero]
  rw [he,right_iff _ _ _ hy,eq,neg_pos]

private def ray (p : Point) (L : Line) (a : Point) : ℤ :=
  if a.2 < p.2 ∧ right p L then 1 else 0

private theorem ray_cross {a b p : Point} (ha : a.2 ≠ p.2) (hb : b.2 ≠ p.2) :
    edge (ray p) a b = crossing (a.2-p.2) (b.2-p.2) (det a b p) := by
  simp only [edge,ray,crossing,sub_neg,sub_pos]
  rcases lt_or_gt_of_ne ha with an|ap <;> rcases lt_or_gt_of_ne hb with bn|bp
  · simp [an,bn,not_lt_of_ge an.le,not_lt_of_ge bn.le]
  · simp [an,bp,not_lt_of_ge bp.le,right_iff a b p (an.trans bp)]
  · simp [ap,bn,not_lt_of_ge ap.le,left_iff a b p (bn.trans ap)]
    split <;> simp
  · simp [not_lt_of_ge ap.le,not_lt_of_ge bp.le]

private theorem triangle_ray {T : Triangle} (ht : T.Pos) {p : Point} (hg : Good T p) :
    boundary (ray p) T = indicator T p := by
  obtain ⟨ha,hb,hc,hx,hy,hz⟩ := hg
  rw [boundary, ray_cross ha hb,ray_cross hb hc,ray_cross hc ha]
  have h := all_sum (sub_ne_zero.mpr ha) (sub_ne_zero.mpr hb) (sub_ne_zero.mpr hc) hx hy hz
  specialize h (by unfold Triangle.Pos det at ht; unfold det; linarith) (by unfold det; ring)
  unfold crossSum at h
  rw [h,indicator]
  by_cases he : T.Inside p
  · rw [if_pos he]; unfold Triangle.Inside at he; rw [if_pos he]
  · rw [if_neg he]; unfold Triangle.Inside at he; rw [if_neg he]

theorem hit_of_matched {n : ℕ} {T : Triangle} {tiles : Fin n → Triangle}
    (ht : T.Pos) (ho : ∀ i, (tiles i).Pos) (hm : Matched T tiles)
    (p : Point) (hg : Good T p) (hi : ∀ i, Good (tiles i) p) :
    (∑ i, indicator (tiles i) p) = indicator T p := by
  calc
    _ = ∑ i, boundary (ray p) (tiles i) :=
      Finset.sum_congr rfl fun i _ => (triangle_ray (ho i) (hi i)).symm
    _ = boundary (ray p) T := hm _
    _ = _ := triangle_ray ht hg

end EP634.Plane
end
