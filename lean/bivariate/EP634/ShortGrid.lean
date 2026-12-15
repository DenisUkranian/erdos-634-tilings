import EP634.Uniform
import EP634.Thin

/-! The smaller relation bound still suffices for exact real feasibility. -/
namespace EP634.Box
open EP634.Opt EP634.Exec MvPolynomial
variable {ι : Type} [Fintype ι] [DecidableEq ι]

private theorem short_centre (q : MvPolynomial ι ℤ)
    (hm : 2 ≤ Fintype.card ι) {A : ℕ} (ha : shortCap (system q) ≤ A) :
    ∃ (u : ι → ℤ) (Q : Rel ι), Valid q u Q ∧ (∀ i, |(u i : ℝ)| ≤ extent q) ∧
      gapB (specialize u Q) ≤ bound q A ∧
      1 + ∑ i ∈ Finset.range (specialize u Q).natDegree,
        gapWeight ((specialize u Q).coeff i) (ceiling q A) ≤ scale q A := by
  have hdim : 3 ≤ Fintype.card (Option ι) := by rw [Fintype.card_option]; omega
  obtain ⟨v,hv,hc,hzero⟩ := short_relation (system q) hdim
  obtain ⟨a,ha'⟩ := bounded_specialize_of_le _ hc (degree_combine v)
  let u : ι → ℤ := fun i => ((a i).val : ℤ)
  have h : Valid q u (combine v) := by
    have he : system q = graph (q^2) := by rw [system,graphE_eq,powE_eq]
    exact ⟨(congrArg (fun g => bind₁ g (combine v)) he).symm.trans hzero, ha'⟩
  have hu (i : ι) : (u i).natAbs ≤ extent q := by
    simp only [u,Int.natAbs_natCast]
    exact Nat.le_of_lt_succ (a i).isLt
  obtain ⟨hd,he,hf⟩ := coeff_uniform v u (C := A) (fun j => (hv j).trans ha) hu
  refine ⟨u,combine v,h,?_,uniform_gap hd he hf (ceiling q A)⟩
  intro i
  have hh : ((u i).natAbs : ℝ) ≤ extent q := by exact_mod_cast hu i
  simpa only [Int.cast_natAbs,Int.cast_abs] using hh

theorem shortGrid_iff (q : MvPolynomial ι ℤ)
    (hm : 2 ≤ Fintype.card ι) {A : ℕ} (ha : shortCap (system q) ≤ A) :
    oneGrid q A = true ↔ ∃ x : ι → ℝ, eval₂ (Int.castRingHom ℝ) x q = 0 := by
  obtain ⟨u,Q,h,hu,hb,hs⟩ := short_centre q hm ha
  let B := bound q A
  let S := scale q A
  have hB : 2 ≤ B := Nat.le_add_right _ _
  have hR : B ≤ ceiling q A := by simp only [ceiling,B]; omega
  have hS : 0 < (S : ℝ) := by exact_mod_cast Nat.lt_of_succ_le (show 1 ≤ S from Nat.le_add_right _ _)
  have hc := continuous_shifted (q^2) u
  have hf := nonneg_shifted q u
  obtain ⟨hy,hn⟩ := uniform_threshold hc hf h.2 (minimum_relation h) hb hs hR
  have hid (x : ι → ℝ) : energy (around (scaled q S) (fun i => (u i : ℝ))) 1 x =
      energy (shifted (q^2) u) S x := by rw [energy,one_mul,translate_scaled]; rfl
  rw [← zero_shifted q u]
  constructor
  · intro ht
    obtain ⟨x,hx⟩ := uniform_mesh_sound (p := scaled q S) (B := B) hu ht
    rw [hid] at hx
    exact hn (lt_of_le_of_lt (minimum_le hc hf hS x) hx)
  · intro hz
    obtain ⟨x,hx⟩ := min_attained hc hf hS
    apply uniform_mesh_complete hB hu
    · exact ⟨x,(hid x).le.trans (hx.le.trans (hy hz))⟩
    · intro y
      rw [translate_scaled]
      exact mul_nonneg hS.le (hf y)

end EP634.Box
