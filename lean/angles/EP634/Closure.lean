import EP634.Sufficient
import EP634.Probe

/-!
From a multiplicity identity on generic open cells to exact closed coverage.
A parabolic perturbation avoids any finite list of edge and height lines.
A segment to a centroid approximates every closed triangle point by
interior points.
-/
noncomputable section
namespace EP634.Plane
open scoped Classical Topology
open Filter

private def arc (p : Point) (t : ℝ) : Point := (p.1+t,p.2+t^2)

private theorem arc_tends (p : Point) :
    Tendsto (arc p) (𝓝[>] (0 : ℝ)) (𝓝 p) := by
  have hc : Continuous (arc p) := by unfold arc; fun_prop
  simpa [arc] using (hc.continuousWithinAt (x := 0) (s := Set.Ioi 0)).tendsto

private theorem arc_good {T : Triangle} (ht : T.Pos) (p : Point) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), Good T (arc p t) := by
  have hn (c : ℝ) : ∀ᶠ t in 𝓝[>] (0 : ℝ), c ≠ (arc p t).2 := by
    filter_upwards [off_edge (a := (0,c)) (b := (1,c)) (by simp) p] with t h
    intro h'
    apply h
    simp only [arc] at h'
    simp [det,h']
  have hab : T.a ≠ T.b := by
    intro h; simp [Triangle.Pos,det,h] at ht
  have hbc : T.b ≠ T.c := by
    intro h; simp [Triangle.Pos,det,h,mul_comm] at ht
  have hca : T.c ≠ T.a := by
    intro h; simp [Triangle.Pos,det,h] at ht
  filter_upwards [hn T.a.2,hn T.b.2,hn T.c.2,off_edge hab p,off_edge hbc p,off_edge hca p]
    with t ha hb hc he hf hg
  exact ⟨ha,hb,hc,he,hf,hg⟩

private theorem open_inside (T : Triangle) : IsOpen {p | T.Inside p} := by
  have h (a b : Point) : IsOpen {p | 0 < det a b p} :=
    isOpen_lt continuous_const (by unfold det; fun_prop)
  exact (h T.a T.b).inter ((h T.b T.c).inter (h T.c T.a))

private theorem closed_triangle (T : Triangle) : IsClosed {p | T.Closed p} := by
  have h (a b : Point) : IsClosed {p | 0 ≤ det a b p} :=
    isClosed_le continuous_const (by unfold det; fun_prop)
  exact (h T.a T.b).inter ((h T.b T.c).inter (h T.c T.a))

private theorem inside_closed {T : Triangle} {p : Point} (h : T.Inside p) :
    T.Closed p := ⟨h.1.le,h.2.1.le,h.2.2.le⟩

private theorem arc_inside {T : Triangle} {p : Point} (h : T.Inside p) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), T.Inside (arc p t) :=
  (arc_tends p).eventually ((open_inside T).eventually_mem h)

private def centroid (T : Triangle) : Point :=
  ((T.a.1 + T.b.1 + T.c.1) / 3, (T.a.2 + T.b.2 + T.c.2) / 3)

private theorem centroid_inside {T : Triangle} (ht : T.Pos) : T.Inside (centroid T) := by
  unfold Triangle.Pos det at ht
  simp only [Triangle.Inside,centroid,det]
  constructor
  · linarith
  constructor <;> linarith

private def segment (p q : Point) (t : ℝ) : Point :=
  ((1-t)*p.1+t*q.1,(1-t)*p.2+t*q.2)

private theorem closes {T : Triangle} (ht : T.Pos) {C : Set Point} (hc : IsClosed C)
    (h : ∀ p, T.Inside p → p ∈ C) (p : Point) (hp : T.Closed p) : p ∈ C := by
  let q := centroid T
  have hq : T.Inside q := centroid_inside ht
  have hs : Continuous (segment p q) := by unfold segment; fun_prop
  have hh : Tendsto (segment p q) (𝓝[>] (0 : ℝ)) (𝓝 p) := by
    simpa [segment] using (hs.continuousWithinAt (x := 0) (s := Set.Ioi 0)).tendsto
  apply hc.mem_of_tendsto hh
  filter_upwards [self_mem_nhdsWithin, Ioo_mem_nhdsGT (show (0 : ℝ) < 1 by norm_num)]
    with t _ ht'
  have step (a b : Point) (ha : 0 ≤ det a b p) (hb : 0 < det a b q) :
      0 < det a b (segment p q t) := by
    have eq : det a b (segment p q t) = (1-t)*det a b p + t*det a b q := by
      unfold det segment; ring
    rw [eq]
    exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr ht'.2.le) ha) (mul_pos ht'.1 hb)
  exact h _ ⟨step _ _ hp.1 hq.1, step _ _ hp.2.1 hq.2.1, step _ _ hp.2.2 hq.2.2⟩

theorem covers_of_hit {n : ℕ} {T : Triangle} {tiles : Fin n → Triangle}
    (ht : T.Pos) (ho : ∀ i, (tiles i).Pos)
    (h : ∀ p : Point, Good T p → (∀ i, Good (tiles i) p) →
      (∑ i, indicator (tiles i) p) = indicator T p) : Covers T tiles := by
  have nn (p : Point) (i : Fin n) : 0 ≤ indicator (tiles i) p := by
    unfold indicator
    split <;> norm_num
  have eqv (p : Point) : ∀ᶠ t in 𝓝[>] (0 : ℝ),
      (∑ i, indicator (tiles i) (arc p t)) = indicator T (arc p t) := by
    have hg : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ i, Good (tiles i) (arc p t) :=
      eventually_all.mpr fun i => arc_good (ho i) p
    filter_upwards [arc_good ht p,hg] with t h₁ h₂
    exact h _ h₁ h₂
  have incl (i : Fin n) (p : Point) (hp : (tiles i).Inside p) : T.Closed p := by
    apply (closed_triangle T).mem_of_tendsto (arc_tends p)
    filter_upwards [arc_inside hp,eqv p] with t hi heq
    have hle := Finset.single_le_sum (f := fun j => indicator (tiles j) (arc p t))
      (fun j _ => nn _ j) (Finset.mem_univ i)
    rw [heq] at hle
    apply inside_closed
    by_contra hno
    simp [indicator,hi,hno] at hle
  have complete (p : Point) (hp : T.Inside p) : ∃ i, (tiles i).Closed p := by
    have hu : IsClosed {q | ∃ i, (tiles i).Closed q} := by
      rw [show {q | ∃ i, (tiles i).Closed q} = ⋃ i, {q | (tiles i).Closed q} by ext; simp]
      exact isClosed_iUnion_of_finite fun i => closed_triangle (tiles i)
    apply hu.mem_of_tendsto (arc_tends p)
    filter_upwards [arc_inside hp,eqv p] with t hi heq
    by_contra! hno
    have hx (i) : ¬(tiles i).Inside (arc p t) := fun h' => hno i (inside_closed h')
    simp [indicator,hi,hx] at heq
  constructor
  · intro p
    constructor
    · have hu : IsClosed {q | ∃ i, (tiles i).Closed q} := by
        rw [show {q | ∃ i, (tiles i).Closed q} = ⋃ i, {q | (tiles i).Closed q} by ext; simp]
        exact isClosed_iUnion_of_finite fun i => closed_triangle (tiles i)
      exact closes ht hu complete p
    · rintro ⟨i,hp⟩
      exact closes (ho i) (closed_triangle T) (incl i) p hp
  · intro i j p hi hj
    by_contra hij
    obtain ⟨t,hit,hjt,heq⟩ := ((arc_inside hi).and ((arc_inside hj).and (eqv p))).exists
    have hi' : indicator (tiles i) (arc p t) = 1 := by simp [indicator,hit]
    have hj' : indicator (tiles j) (arc p t) = 1 := by simp [indicator,hjt]
    have hl : indicator T (arc p t) ≤ 1 := by unfold indicator; split <;> norm_num
    have hle := Finset.single_le_sum (f := fun k => indicator (tiles k) (arc p t))
      (fun k _ => nn _ k) (Finset.mem_erase.mpr ⟨Ne.symm hij,Finset.mem_univ j⟩)
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i)] at heq
    linarith

theorem covers_of_matched {n : ℕ} {T : Triangle} {tiles : Fin n → Triangle}
    (ht : T.Pos) (ho : ∀ i, (tiles i).Pos) (h : Matched T tiles) : Covers T tiles :=
  covers_of_hit ht ho (hit_of_matched ht ho h)

end EP634.Plane
end
