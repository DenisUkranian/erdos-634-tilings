import EP634.Bounded
import EP634.UniformMesh
import EP634.UniformGap
import EP634.UniformCoeff
import EP634.Threshold

/-! A single translation-independent finite grid. -/
namespace EP634.Box
open EP634.Opt EP634.Exec MvPolynomial
variable {ι : Type} [Fintype ι] [DecidableEq ι]

def extent (q : MvPolynomial ι ℤ) :=
  Fintype.card (Option (Option ι)) * width (system q)

def bound (q : MvPolynomial ι ℤ) (A : ℕ) :=
  let w := width (system q)
  2 + w * mass (Fintype.card ι) w A (extent q)

def ceiling (q : MvPolynomial ι ℤ) (A : ℕ) :=
  let B := bound q A
  let D := extent q
  2*(B+D) + Fintype.card ι * (B+2*D)^2

def scale (q : MvPolynomial ι ℤ) (A : ℕ) :=
  let w := width (system q)
  let H := mass (Fintype.card ι) w A (extent q)
  1 + w * ((w+1) * H * (ceiling q A+1)^w)

def scaled (q : MvPolynomial ι ℤ) (S : ℕ) : MvPolynomial ι ℤ :=
  times (con (S : ℤ)) (times (con 2) (powE q 2))

def oneGrid (q : MvPolynomial ι ℤ) (A : ℕ) : Bool :=
  gridTest (scaled q (scale q A)) (bound q A + extent q)

private theorem digit_bound {κ : Type} [Fintype κ] [DecidableEq κ]
    (g : Option κ → MvPolynomial κ ℤ) (c : Vector g) (j : Col g) :
    (signed g c j).natAbs ≤ limit g := by
  have := (c j).isLt
  unfold signed
  omega

theorem translate_scaled (q : MvPolynomial ι ℤ) (S : ℕ) (u : ι → ℤ) (x : ι → ℝ) :
    around (scaled q S) (fun i => (u i : ℝ)) x = (S : ℝ) * shifted (q^2) u x := by
  change aeval (fun i => x i + (u i : ℝ)) (scaled q S) = _
  simp [scaled,shifted]

private theorem centre_bound (q : MvPolynomial ι ℤ) {A : ℕ} (ha : limit (system q) ≤ A) :
    ∃ (u : ι → ℤ) (Q : Rel ι), Valid q u Q ∧ (∀ i, |(u i : ℝ)| ≤ extent q) ∧
      gapB (specialize u Q) ≤ bound q A ∧
      1 + ∑ i ∈ Finset.range (specialize u Q).natDegree,
        gapWeight ((specialize u Q).coeff i) (ceiling q A) ≤ scale q A := by
  obtain ⟨c,a,h⟩ := bounded_valid q
  let u := vec q a
  have hu (i : ι) : (u i).natAbs ≤ extent q := by
    simp only [u, vec, Int.natAbs_natCast]
    exact Nat.le_of_lt_succ (a i).isLt
  have hc (j : Col (system q)) : (signed (system q) c j).natAbs ≤ A :=
    (digit_bound _ _ j).trans ha
  obtain ⟨hd,he,hf⟩ := coeff_uniform (signed (system q) c) u hc hu
  refine ⟨u,relation q c,h,?_,uniform_gap hd he hf (ceiling q A)⟩
  intro i
  have hh : ((u i).natAbs : ℝ) ≤ extent q := by exact_mod_cast hu i
  simpa only [Int.cast_natAbs,Int.cast_abs] using hh

theorem oneGrid_iff (q : MvPolynomial ι ℤ) {A : ℕ} (ha : limit (system q) ≤ A) :
    oneGrid q A = true ↔ ∃ x : ι → ℝ, eval₂ (Int.castRingHom ℝ) x q = 0 := by
  obtain ⟨u,Q,h,hu,hb,hs⟩ := centre_bound q ha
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
