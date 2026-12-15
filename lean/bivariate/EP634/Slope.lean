import Mathlib.Tactic
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Algebra.MvPolynomial.PDeriv

/-!
# Stationarity at an actual global minimizer
-/
namespace EP634.Opt
open MvPolynomial

variable {ι : Type} [DecidableEq ι]

private noncomputable def shift (x : ι → ℝ) (i : ι) (t : ℝ) (j : ι) : ℝ :=
  x j + if j = i then t else 0

private theorem shift_zero (x : ι → ℝ) (i : ι) : shift x i 0 = x := by
  funext j
  simp [shift]

private theorem slope_X (x : ι → ℝ) (i j : ι) :
    HasDerivAt (fun t => shift x i t j) (if j = i then 1 else 0) 0 := by
  by_cases hj : j = i
  · simpa only [shift, if_pos hj] using (hasDerivAt_id' (0 : ℝ)).const_add (x j)
  · simpa only [shift, if_neg hj, add_zero] using hasDerivAt_const (0 : ℝ) (x j)

private theorem coordinate_slope (p : MvPolynomial ι ℤ) (x : ι → ℝ) (i : ι) :
    HasDerivAt (fun t => eval₂ (Int.castRingHom ℝ) (shift x i t) p)
      (eval₂ (Int.castRingHom ℝ) x (pderiv i p)) 0 := by
  induction p using MvPolynomial.induction_on with
  | C a =>
    simp only [pderiv_C,eval₂_zero,eval₂_C]
    exact hasDerivAt_const _ _
  | add p q ih jh =>
    simp only [map_add,eval₂_add]
    exact ih.add jh
  | mul_X p j ih =>
    have h := ih.mul (slope_X x i j)
    rw [shift_zero] at h
    by_cases hj : j = i
    · subst j
      simpa only [pderiv_mul,pderiv_X_self,eval₂_mul,eval₂_add,eval₂_X,eval₂_one,
        if_pos rfl] using h
    · simpa only [pderiv_mul,pderiv_X_of_ne hj,eval₂_mul,eval₂_add,eval₂_X,eval₂_zero,
        if_neg hj] using h

variable [Fintype ι]

private theorem penalty_slope (x u : ι → ℝ) (i : ι) :
    HasDerivAt (fun t => ∑ j, (shift x i t j - u j)^2) (2*(x i-u i)) 0 := by
  let J (j : ι) := if j = i then 2*(x j-u j) else 0
  have hj (j : ι) (_ : j ∈ Finset.univ) :
      HasDerivAt (fun t => (shift x i t j - u j)^2) (J j) 0 := by
    have h := ((slope_X x i j).sub_const (u j)).pow 2
    by_cases e : j = i
    · simpa [J,e,shift_zero] using h
    · simpa [J,e,shift_zero] using h
  have he : ∑ j, J j = 2*(x i-u i) := by simp [J]
  rw [← he]
  exact HasDerivAt.sum hj

theorem critical (p : MvPolynomial ι ℤ) (s : ℝ) (u x : ι → ℝ)
    (h : ∀ y : ι → ℝ, s * (2 * eval₂ (Int.castRingHom ℝ) x p) + ∑ i, (x i - u i)^2 ≤
      s * (2 * eval₂ (Int.castRingHom ℝ) y p) + ∑ i, (y i - u i)^2) (i : ι) :
    u i = x i + s * eval₂ (Int.castRingHom ℝ) x (pderiv i p) := by
  let E (t : ℝ) := s * (2 * eval₂ (Int.castRingHom ℝ) (shift x i t) p) +
    ∑ j, (shift x i t j - u j)^2
  have hm : IsLocalMin E 0 := by
    apply Filter.Eventually.of_forall
    intro t
    change E 0 ≤ E t
    unfold E
    rw [shift_zero]
    exact h _
  have hd := (((coordinate_slope p x i).const_mul 2).const_mul s).add (penalty_slope x u i)
  have hz := hm.hasDerivAt_eq_zero hd
  linarith

end EP634.Opt
