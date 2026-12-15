import Mathlib.Algebra.MvPolynomial.Monad
import EP634.Slope
import EP634.Dependence
import EP634.Minimum

noncomputable section
namespace EP634.Opt
open MvPolynomial
variable {ι : Type} [Fintype ι] [DecidableEq ι]

abbrev Rel (ι : Type) := MvPolynomial (Option (Option ι)) ℤ

def liftX (p : MvPolynomial ι ℤ) : MvPolynomial (Option ι) ℤ :=
  bind₁ (fun i => X (some i)) p

def centre (p : MvPolynomial ι ℤ) (i : ι) : MvPolynomial (Option ι) ℤ :=
  X (some i) + X none * liftX (pderiv i p)

def graph (p : MvPolynomial ι ℤ) : Option (Option ι) → MvPolynomial (Option ι) ℤ
  | none => X none * (C 2 * liftX p) + ∑ i, (X (some i) - centre p i)^2
  | some none => X none
  | some (some i) => centre p i

def Valid (q : MvPolynomial ι ℤ) (u : ι → ℤ) (Q : Rel ι) : Prop :=
  bind₁ (graph (q^2)) Q = 0 ∧ specialize u Q ≠ 0

def shifted (p : MvPolynomial ι ℤ) (u : ι → ℤ) (x : ι → ℝ) : ℝ :=
  2 * aeval (fun i => x i + (u i : ℝ)) p

omit [Fintype ι] [DecidableEq ι] in
theorem continuous_shifted (p : MvPolynomial ι ℤ) (u : ι → ℤ) : Continuous (shifted p u) := by
  have aux : Continuous (fun x : ι → ℝ => aeval (fun i => x i + (u i : ℝ)) p) := by
    induction p using MvPolynomial.induction_on with
    | C a => simp only [aeval_C]; exact continuous_const
    | add p q hp hq => simp only [map_add]; exact hp.add hq
    | mul_X p i hp =>
      simp only [map_mul,aeval_X]
      exact hp.mul ((continuous_apply i).add continuous_const)
  exact continuous_const.mul aux

omit [Fintype ι] [DecidableEq ι] in
theorem nonneg_shifted (q : MvPolynomial ι ℤ) (u : ι → ℤ) (x : ι → ℝ) :
    0 ≤ shifted (q^2) u x := by
  rw [shifted,map_pow]
  positivity

omit [Fintype ι] [DecidableEq ι] in
theorem zero_shifted (q : MvPolynomial ι ℤ) (u : ι → ℤ) :
    (∃ x : ι → ℝ, shifted (q^2) u x = 0) ↔
      ∃ x : ι → ℝ, eval₂ (Int.castRingHom ℝ) x q = 0 := by
  constructor
  · rintro ⟨x,hx⟩
    refine ⟨fun i => x i + (u i : ℝ), ?_⟩
    rw [shifted,map_pow] at hx
    change aeval (fun i => x i + (u i : ℝ)) q = 0
    simpa using hx
  · rintro ⟨x,hx⟩
    change aeval x q = 0 at hx
    refine ⟨fun i => x i - (u i : ℝ), ?_⟩
    simp [shifted,hx]

private def point (s : ℝ) (x : ι → ℝ) : Option ι → ℝ
  | none => s
  | some i => x i

omit [Fintype ι] [DecidableEq ι] in
private theorem eval_lift (p : MvPolynomial ι ℤ) (s : ℝ) (x : ι → ℝ) :
    aeval (point s x) (liftX p) = aeval x p := by
  rw [liftX, aeval_bind₁]
  simp only [aeval_X,point]

private theorem stationary (p : MvPolynomial ι ℤ) (u : ι → ℤ) (s : ℝ) (x : ι → ℝ)
    (h : ∀ y, energy (shifted p u) s x ≤ energy (shifted p u) s y) :
    (fun j => aeval (point s (fun i => x i + (u i : ℝ))) (graph p j)) =
      evalPoint u s (energy (shifted p u) s x) := by
  let a : ι → ℝ := fun i => x i + (u i : ℝ)
  have hc (i : ι) : aeval (point s a) (centre p i) = (u i : ℝ) := by
    rw [centre,map_add,map_mul,aeval_X,aeval_X,eval_lift]
    symm
    apply critical p s (fun j => (u j : ℝ)) a _ i
    intro y
    have hy := h (fun j => y j - (u j : ℝ))
    simp only [energy,shifted,sub_add_cancel] at hy
    simp only [a,add_sub_cancel_right]
    exact hy
  funext j
  change aeval (point s a) (graph p j) = _
  rcases j with _ | (_ | i)
  · simp only [graph,map_add,map_mul,map_sum,map_pow,map_sub,aeval_X,aeval_C,eval_lift,
      hc,evalPoint]
    simp [point, a, energy, shifted]
  · simp [graph,evalPoint,point]
  · exact hc i

theorem minimum_relation {q : MvPolynomial ι ℤ} {u : ι → ℤ} {Q : Rel ι} (h : Valid q u Q)
    (s : ℝ) (hs : 0 < s) :
    ((specialize u Q).map (Polynomial.eval₂RingHom (Int.castRingHom ℝ)
      (minimum (shifted (q^2) u) s))).eval s = 0 := by
  have hc := continuous_shifted (q^2) u
  have hf := nonneg_shifted q u
  obtain ⟨x,hx⟩ := min_attained hc hf hs
  have hst := stationary (q^2) u s x (fun y => hx.le.trans (minimum_le hc hf hs y))
  rw [eval_specialize, ← hx, ← hst, ← aeval_bind₁, h.1, map_zero]

end EP634.Opt
end
