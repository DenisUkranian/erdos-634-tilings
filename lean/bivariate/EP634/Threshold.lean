import EP634.Minimum
import EP634.Gap

/-!
# A fixed scale suffices
-/
namespace EP634.Opt

theorem uniform_threshold {ι : Type} [Fintype ι] {f : (ι → ℝ) → ℝ}
    (hc : Continuous f) (hf : ∀ x, 0 ≤ f x)
    {P : Polynomial (Polynomial ℤ)} (hp : P ≠ 0)
    (hrel : ∀ s : ℝ, 0 < s →
      (P.map (Polynomial.eval₂RingHom (Int.castRingHom ℝ) (minimum f s))).eval s = 0)
    {B S R : ℕ} (hb : gapB P ≤ B)
    (hs : 1 + ∑ i ∈ Finset.range P.natDegree, gapWeight (P.coeff i) R ≤ S)
    (hr : B ≤ R) :
    ((∃ x, f x = 0) → minimum f S ≤ (B : ℝ)) ∧
    (minimum f S < (R : ℝ) → ∃ x, f x = 0) := by
  have hS : 0 < (S : ℝ) := by exact_mod_cast (show 0 < S by omega)
  have hh : (gapB P : ℝ) ≤ B := by exact_mod_cast hb
  have hx {s : ℝ} (h0 : 0 < s) {U : ℕ}
      (h1 : ((1 + ∑ i ∈ Finset.range P.natDegree, gapWeight (P.coeff i) U : ℕ) : ℝ) ≤ s)
      (h2 : (B : ℝ) ≤ minimum f s) (h3 : minimum f s ≤ U) : False := by
    have h := gap_abs_ge_for hp h1 (hh.trans h2) h3
    rw [hrel s h0, abs_zero] at h
    norm_num at h
  constructor
  · intro h
    obtain ⟨C,hC⟩ := (bounded_iff_zero hc hf).mpr h
    obtain ⟨U,hU⟩ := exists_nat_ge C
    by_contra! hne
    let s := max (S:ℝ)
      ((1 + ∑ i ∈ Finset.range P.natDegree, gapWeight (P.coeff i) U : ℕ) : ℝ)
    have hle : (S:ℝ) ≤ s := le_max_left _ _
    have hpos := hS.trans_le hle
    exact hx hpos (U:=U) (le_max_right _ _)
      (hne.le.trans (mono_minimum hc hf hS hpos hle)) ((hC s hpos).trans hU)
  · intro h
    apply (bounded_iff_zero hc hf).mp
    refine ⟨R, ?_⟩
    intro s hpos
    rcases le_total s S with hle|hle
    · exact (mono_minimum hc hf hpos hS hle).trans h.le
    by_contra! hne
    have hcont := (continuousOn_minimum hc hf).mono
      (show Set.Icc (S : ℝ) s ⊆ Set.Ioi 0 from fun _ h' => hS.trans_le h'.1)
    obtain ⟨t,ht,he⟩ := intermediate_value_Icc hle hcont
      (show (R:ℝ) ∈ Set.Icc (minimum f S) (minimum f s) from ⟨h.le,hne.le⟩)
    exact hx (hS.trans_le ht.1) (U:=R)
      ((Nat.cast_le.mpr hs).trans ht.1) ((Nat.cast_le.mpr hr).trans he.ge) he.le

end EP634.Opt
