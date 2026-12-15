import EP634.Plane

/-!
Strict and weak membership agree on each sufficiently short parabolic
probe, and the covering hypothesis therefore gives exact multiplicity.
-/
noncomputable section
open Filter Topology
open scoped Classical
namespace EP634.Plane

private lemma transverse {a b d w : Point} (hab : a ≠ b) (hw : cross d w ≠ 0) :
    cross (b-a) d ≠ 0 ∨ cross (b-a) w ≠ 0 := by
  by_contra! hh
  obtain ⟨hd,he⟩ := hh
  have h1 : (b-a).1 * cross d w = 0 := by
    unfold cross at *
    linear_combination d.1 * he - w.1 * hd
  have h2 : (b-a).2 * cross d w = 0 := by
    unfold cross at *
    linear_combination d.2 * he - w.2 * hd
  exact (sub_ne_zero.mpr hab.symm) (Prod.ext ((mul_eq_zero.mp h1).resolve_right hw)
    ((mul_eq_zero.mp h2).resolve_right hw))

private def firstPos (x y z : ℝ) : Prop :=
  0 < x ∨ (x = 0 ∧ (0 < y ∨ (y = 0 ∧ 0 < z)))

private lemma strict_eventually {f : ℝ → ℝ} {a : ℝ}
    (hf : Continuous f) (ha : f 0 = a) (hne : a ≠ 0) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), (0 < f t ↔ 0 < a) ∧ (0 ≤ f t ↔ 0 < a) := by
  have hlim : Tendsto f (𝓝[>] (0 : ℝ)) (𝓝 a) :=
    ha ▸ (hf.tendsto (0 : ℝ)).mono_left nhdsWithin_le_nhds
  rcases lt_or_gt_of_ne hne with h | h
  · filter_upwards [hlim.eventually (gt_mem_nhds h)] with t ht
    change f t < 0 at ht
    simp [not_lt_of_ge ht.le,not_le_of_gt ht,not_lt_of_ge h.le]
  · filter_upwards [hlim.eventually (lt_mem_nhds h)] with t ht
    change 0 < f t at ht
    simp [ht,ht.le,h]

private lemma firstPos_eventually (x y z : ℝ) (hn : y ≠ 0 ∨ z ≠ 0) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ),
      (0 < x+t*(y+t*z) ↔ firstPos x y z) ∧
      (0 ≤ x+t*(y+t*z) ↔ firstPos x y z) := by
  by_cases hx : x = 0
  · subst x
    by_cases hy : y = 0
    · subst y
      have hz := hn.resolve_left (not_not.mpr rfl)
      filter_upwards [self_mem_nhdsWithin] with t ht
      change 0 < t at ht
      simp [firstPos, mul_pos_iff_of_pos_left ht, mul_nonneg_iff_of_pos_left ht, le_iff_lt_or_eq,
        Ne.symm hz]
    · have he := strict_eventually (f := fun t => y + t*z) (by fun_prop) (by simp) hy
      filter_upwards [self_mem_nhdsWithin, he] with t ht he'
      change 0 < t at ht
      simpa [firstPos, hy, mul_pos_iff_of_pos_left ht, mul_nonneg_iff_of_pos_left ht] using he'
  · have he := strict_eventually (f := fun t => x+t*(y+t*z)) (by fun_prop) (by simp) hx
    simpa [firstPos,hx] using he

private def probePt (p d w : Point) (t : ℝ) : Point :=
  (p.1 + t * (d.1 + t * w.1), p.2 + t * (d.2 + t * w.2))

private lemma edge_probe {a b d w : Point} (hab : a ≠ b) (hw : cross d w ≠ 0) (p : Point) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ),
      (0 < det a b (probePt p d w t) ↔ lex a b p d w) ∧
      (0 ≤ det a b (probePt p d w t) ↔ lex a b p d w) := by
  filter_upwards [firstPos_eventually (det a b p) _ _ (transverse hab hw)] with t ht
  rw [show det a b (probePt p d w t) =
      det a b p + t * (cross (b-a) d + t * cross (b-a) w) by
        simp only [probePt, det, cross, Prod.fst_sub, Prod.snd_sub]
        ring]
  exact ht

theorem off_edge {a b : Point} (hab : a ≠ b) (p : Point) :
    ∀ᶠ t : ℝ in 𝓝[>] (0 : ℝ), det a b (p.1+t,p.2+t^2) ≠ 0 := by
  have he := edge_probe (d := (1,0)) (w := (0,1)) hab (by norm_num [cross]) p
  filter_upwards [he] with t ht
  have hn : det a b (probePt p (1,0) (0,1) t) ≠ 0 := by
    intro hz
    have h := ht.1.mpr (ht.2.mp hz.ge)
    exact h.ne' hz
  simpa [probePt,pow_two] using hn

private lemma triangle_probe {T : Triangle} (ht : T.Pos) (p : Point) (hw : cross d w ≠ 0) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ),
      (T.Inside (probePt p d w t) ↔ sector T p d w) ∧
      (T.Closed (probePt p d w t) ↔ sector T p d w) := by
  have hab : T.a ≠ T.b := by intro h; simp [Triangle.Pos,h,det] at ht
  have hbc : T.b ≠ T.c := by intro h; simp [Triangle.Pos,h,det,mul_comm] at ht
  have hca : T.c ≠ T.a := by intro h; simp [Triangle.Pos,h,det] at ht
  filter_upwards [edge_probe hab hw p,edge_probe hbc hw p,edge_probe hca hw p] with t a b c
  simp only [Triangle.Inside,Triangle.Closed,sector,a.1,a.2,b.1,b.2,c.1,c.2,and_self]

theorem sum_val {n : ℕ} {T : Triangle} {tiles : Fin n → Triangle} (ht : T.Pos)
    (ho : ∀ i, (tiles i).Pos) (cov : Covers T tiles) (p d w : Point) (hw : cross d w ≠ 0) :
    ∑ i, val (tiles i) p d w = val T p d w := by
  have hs := triangle_probe ht p hw
  have hall := eventually_all.mpr (fun i => triangle_probe (ho i) p hw)
  obtain ⟨t,ht',hi⟩ := (hs.and hall).exists
  have eqv : sector T p d w ↔ ∃ i, sector (tiles i) p d w := by
    rw [← ht'.2, cov.1]
    exact exists_congr fun i => (hi i).2
  unfold val
  by_cases h : sector T p d w
  · obtain ⟨i, hit⟩ := eqv.mp h
    rw [Finset.sum_eq_single i]
    · simp [hit,h]
    · intro j _ hji
      have hj : ¬ sector (tiles j) p d w :=
        fun x => hji (cov.2 j i _ ((hi j).1.mpr x) ((hi i).1.mpr hit))
      simp [hj]
    · simp
  · have no : ∀ i, ¬ sector (tiles i) p d w :=
      fun i h' => h (eqv.mpr ⟨i,h'⟩)
    simp [no,h]

end EP634.Plane
end
