import Mathlib.Tactic

/-!
# Quadratic regularization

A uniform bound for the regularized minima is equivalent to an actual
zero of a continuous nonnegative residual, even on an unbounded domain.
-/
noncomputable section
namespace EP634.Opt

variable {ι : Type} [Fintype ι] {f : (ι → ℝ) → ℝ}

def energy (f : (ι → ℝ) → ℝ) (s : ℝ) (x : ι → ℝ) : ℝ :=
  s * f x + ∑ i, (x i)^2

def minimum (f : (ι → ℝ) → ℝ) (s : ℝ) : ℝ := ⨅ x, energy f s x

theorem energy_continuous (hc : Continuous f) (s : ℝ) : Continuous (energy f s) := by
  unfold energy
  fun_prop

theorem scaled_le_energy (f : (ι → ℝ) → ℝ) (s : ℝ) (x : ι → ℝ) :
    s * f x ≤ energy f s x :=
  le_add_of_nonneg_right (Finset.sum_nonneg fun i _ => sq_nonneg (x i))

theorem energy_nonneg (hf : ∀ x, 0 ≤ f x) {s : ℝ} (hs : 0 < s) (x : ι → ℝ) :
    0 ≤ energy f s x :=
  (mul_nonneg hs.le (hf x)).trans (scaled_le_energy f s x)

theorem minimum_nonneg (hf : ∀ x, 0 ≤ f x) {s : ℝ} (hs : 0 < s) :
    0 ≤ minimum f s :=
  le_ciInf (energy_nonneg hf hs)

theorem minimum_le (_hc : Continuous f) (hf : ∀ x, 0 ≤ f x)
    {s : ℝ} (hs : 0 < s) (x : ι → ℝ) : minimum f s ≤ energy f s x := by
  apply ciInf_le
  exact ⟨0, by rintro _ ⟨y,rfl⟩; exact energy_nonneg hf hs y⟩

private def box (ι : Type) (B : ℝ) :=
  Set.Icc (fun _ : ι => -(B+1)) (fun _ : ι => B+1)

private theorem in_box (hf : ∀ x, 0 ≤ f x) {s : ℝ} (hs : 0 < s)
    {B : ℝ} {x : ι → ℝ} (hx : energy f s x ≤ B) : x ∈ box ι B := by
  have h (i : ι) : (x i)^2 ≤ B :=
    (Finset.single_le_sum (f := fun j => (x j)^2)
      (fun j _ => sq_nonneg (x j)) (Finset.mem_univ i)).trans
      ((le_add_of_nonneg_left (mul_nonneg hs.le (hf x))).trans hx)
  constructor
  · intro i
    change -(B+1) ≤ x i
    nlinarith [h i,sq_nonneg (x i + 1)]
  · intro i
    change x i ≤ B+1
    nlinarith [h i,sq_nonneg (x i - 1)]

theorem min_attained (hc : Continuous f) (hf : ∀ x, 0 ≤ f x) {s : ℝ} (hs : 0 < s) :
    ∃ x, energy f s x = minimum f s := by
  let B := energy f s 0
  have h0 : (0 : ι → ℝ) ∈ box ι B := in_box hf hs le_rfl
  have hk : IsCompact (box ι B) := isCompact_Icc
  obtain ⟨x,_,hx⟩ := hk.exists_isMinOn ⟨0,h0⟩ (energy_continuous hc s).continuousOn
  refine ⟨x,le_antisymm (le_ciInf ?_) (minimum_le hc hf hs x)⟩
  intro y
  by_cases hy : energy f s y ≤ B
  · exact hx (in_box hf hs hy)
  · exact (hx h0).trans (le_of_not_ge hy)

theorem mono_minimum (hc : Continuous f) (hf : ∀ x, 0 ≤ f x) :
    MonotoneOn (minimum f) (Set.Ioi 0) := by
  intro s hs t ht hst
  obtain ⟨x,hx⟩ := min_attained hc hf ht
  rw [← hx]
  exact (minimum_le hc hf hs x).trans (add_le_add_right (mul_le_mul_of_nonneg_right hst (hf x)) _)

private theorem scale_le (hc : Continuous f) (hf : ∀ x, 0 ≤ f x)
    {s t : ℝ} (hs : 0 < s) (ht : 0 < t) (hle : s ≤ t) :
    s * minimum f t ≤ t * minimum f s := by
  obtain ⟨x,hx⟩ := min_attained hc hf hs
  rw [← hx]
  apply (mul_le_mul_of_nonneg_left (minimum_le hc hf ht x) hs.le).trans
  unfold energy
  have hn := mul_le_mul_of_nonneg_right hle
    (show 0 ≤ ∑ i, (x i)^2 from Finset.sum_nonneg fun i _ => sq_nonneg _)
  linarith

theorem continuousOn_minimum (hc : Continuous f) (hf : ∀ x, 0 ≤ f x) :
    ContinuousOn (minimum f) (Set.Ioi 0) := by
  intro s hs
  change 0 < s at hs
  have hm := minimum_nonneg hf hs
  rw [Metric.continuousWithinAt_iff]
  intro ε hε
  refine ⟨ε * s / (minimum f s + 1), by positivity, ?_⟩
  intro t ht hts
  change 0 < t at ht
  rw [Real.dist_eq, lt_div_iff₀ (by positivity)] at hts
  rw [Real.dist_eq]
  have hlt : |t-s| * minimum f s < ε*s := by nlinarith [abs_nonneg (t-s)]
  apply lt_of_mul_lt_mul_right _ hs.le
  rcases le_total s t with h|h
  · rw [abs_of_nonneg (sub_nonneg.mpr (mono_minimum hc hf hs ht h))]
    rw [abs_of_nonneg (sub_nonneg.mpr h)] at hlt
    nlinarith only [scale_le hc hf hs ht h,hlt]
  · rw [abs_of_nonpos (sub_nonpos.mpr (mono_minimum hc hf ht hs h))]
    rw [abs_of_nonpos (sub_nonpos.mpr h)] at hlt
    nlinarith only [scale_le hc hf ht hs h,hlt]

theorem bounded_iff_zero (hc : Continuous f) (hf : ∀ x, 0 ≤ f x) :
    (∃ B : ℝ, ∀ s : ℝ, 0 < s → minimum f s ≤ B) ↔ ∃ x, f x = 0 := by
  constructor
  · rintro ⟨B,hB⟩
    have hb := (minimum_nonneg hf zero_lt_one).trans (hB _ zero_lt_one)
    obtain ⟨z,hz⟩ := min_attained hc hf zero_lt_one
    have hk : IsCompact (box ι B) := isCompact_Icc
    obtain ⟨x,_,hx⟩ := hk.exists_isMinOn
      ⟨z,in_box hf zero_lt_one (hz.le.trans (hB _ zero_lt_one))⟩ hc.continuousOn
    refine ⟨x, ?_⟩
    by_contra h
    have hp := lt_of_le_of_ne (hf x) (Ne.symm h)
    let s := (B+1) / f x
    have hs : 0 < s := by unfold s; positivity
    obtain ⟨y,hy⟩ := min_attained hc hf hs
    have hyB := hy.le.trans (hB _ hs)
    have hl := mul_le_mul_of_nonneg_left (hx (in_box hf hs hyB)) hs.le
    have he : s * f x ≤ B := hl.trans ((scaled_le_energy f s y).trans hyB)
    rw [show s = (B+1) / f x from rfl, div_mul_cancel₀ _ hp.ne'] at he
    linarith
  · rintro ⟨x,hx⟩
    refine ⟨∑ i, (x i)^2, fun s hs => ?_⟩
    simpa [energy,hx] using minimum_le hc hf hs x

end EP634.Opt
end
