import EP634.Plane

/-!
For a positively ordered nondegenerate triangle the closed half-plane test
is membership in the convex hull. Strict inequalities pick out precisely its
topological interior. No assumptions on the positions of other vertices occur.
-/
noncomputable section
namespace EP634.Plane
open scoped Topology
open Filter

private theorem cycle_det (a b c : Point) : det b c a = det a b c := by
  unfold det
  ring

private theorem closed_convex (t : Triangle) : Convex ℝ {p | t.Closed p} := by
  intro p hp q hq u v hu hv h
  have step (a b : Point) (x : 0 ≤ det a b p) (y : 0 ≤ det a b q) :
      0 ≤ det a b (u • p + v • q) := by
    have e : det a b (u • p + v • q) = u * det a b p + v * det a b q := by
      rw [show v = 1-u by linarith]
      simp only [det, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
      ring
    rw [e]
    exact add_nonneg (mul_nonneg hu x) (mul_nonneg hv y)
  exact ⟨step _ _ hp.1 hq.1, step _ _ hp.2.1 hq.2.1, step _ _ hp.2.2 hq.2.2⟩

theorem closed_eq_hull {t : Triangle} (ht : t.Pos) :
    {p | t.Closed p} = convexHull ℝ {t.a, t.b, t.c} := by
  change 0 < det t.a t.b t.c at ht
  apply Set.Subset.antisymm
  · intro p hp
    change t.Closed p at hp
    let D := det t.a t.b t.c
    let w : Fin 3 → ℝ := ![det t.b t.c p / D, det t.c t.a p / D, det t.a t.b p / D]
    let z : Fin 3 → Point := ![t.a, t.b, t.c]
    have h₀ : ∀ i ∈ Finset.univ, 0 ≤ w i := by
      intro i _
      fin_cases i
      · exact div_nonneg hp.2.1 ht.le
      · exact div_nonneg hp.2.2 ht.le
      · exact div_nonneg hp.1 ht.le
    have h₁ : ∑ i, w i = 1 := by
      rw [Fin.sum_univ_three]
      change det t.b t.c p / D + det t.c t.a p / D + det t.a t.b p / D = 1
      rw [← add_div, ← add_div, div_eq_iff (show D ≠ 0 from ht.ne')]
      unfold D det
      ring
    have hz : ∀ i ∈ Finset.univ, z i ∈ convexHull ℝ {t.a,t.b,t.c} := by
      intro i _
      apply subset_convexHull
      fin_cases i <;> simp [z]
    have hrep : (∑ i, w i • z i) = p := by
      rw [Fin.sum_univ_three]
      change (det t.b t.c p / D) • t.a + (det t.c t.a p / D) • t.b +
        (det t.a t.b p / D) • t.c = p
      have hn : D ≠ 0 := ht.ne'
      ext <;> simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;>
        field_simp <;> unfold D det <;> ring
    exact hrep ▸ (convex_convexHull ℝ _).sum_mem h₀ h₁ hz
  · apply convexHull_min _ (closed_convex t)
    have h₁ := ht.le
    have h₂ : 0 ≤ det t.b t.c t.a := (cycle_det _ _ _).symm ▸ h₁
    have h₃ : 0 ≤ det t.c t.a t.b := (cycle_det _ _ _).symm ▸ h₂
    have left (a b : Point) : det a b a = 0 := by simp [det]
    have right (a b : Point) : det a b b = 0 := by simp [det,mul_comm]
    simp [Set.insert_subset_iff, Triangle.Closed, left, right, h₁, h₂, h₃]


/-- Move away from the opposite vertex. A zero edge determinant cannot
    survive this movement in any open neighbourhood of the point. -/
private theorem strict_in_open {U : Set Point} (ho : IsOpen U)
    {p a b c : Point} (hp : p ∈ U) (h : 0 < det a b c)
    (hU : ∀ q ∈ U, 0 ≤ det a b q) : 0 < det a b p := by
  let f : ℝ → Point := fun x => p + x • (p-c)
  have hc : Continuous f := by unfold f; fun_prop
  have hf : Tendsto f (𝓝[>] (0 : ℝ)) (𝓝 p) := by
    simpa [f] using (hc.continuousWithinAt (x := 0) (s := Set.Ioi 0)).tendsto
  obtain ⟨x, hx, hm⟩ := ((show ∀ᶠ x in 𝓝[>] (0 : ℝ), 0 < x from self_mem_nhdsWithin).and
    (hf.eventually (ho.eventually_mem hp))).exists
  have he : det a b (f x) = (1+x)*det a b p - x*det a b c := by
    simp only [det, f, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      Prod.fst_sub, Prod.snd_sub, smul_eq_mul]
    ring
  have hg := hU (f x) hm
  rw [he] at hg
  by_contra! hn
  linarith only [mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 1 + x by linarith) hn,
    mul_pos hx h,hg]

theorem inside_eq_interior {t : Triangle} (ht : t.Pos) :
    {p | t.Inside p} = interior (convexHull ℝ {t.a, t.b, t.c}) := by
  rw [← closed_eq_hull ht]
  apply Set.Subset.antisymm
  · have he (a b : Point) : IsOpen {p | 0 < det a b p} :=
      isOpen_lt continuous_const (by unfold det; fun_prop)
    exact interior_maximal (fun _ h => ⟨h.1.le, h.2.1.le, h.2.2.le⟩)
      ((he t.a t.b).inter ((he t.b t.c).inter (he t.c t.a)))
  · intro p hp
    have h₂ : 0 < det t.b t.c t.a := by rw [cycle_det]; exact ht
    have h₃ : 0 < det t.c t.a t.b := by rw [cycle_det]; exact h₂
    have hU (q : Point) (hq : q ∈ interior {r | t.Closed r}) : t.Closed q :=
      show q ∈ {r | t.Closed r} from interior_subset hq
    change 0 < det t.a t.b t.c at ht
    exact ⟨strict_in_open isOpen_interior hp ht (fun q hq => (hU q hq).1),
      strict_in_open isOpen_interior hp h₂ (fun q hq => (hU q hq).2.1),
      strict_in_open isOpen_interior hp h₃ (fun q hq => (hU q hq).2.2)⟩

end EP634.Plane
end

