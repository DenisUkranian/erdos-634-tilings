import Mathlib.Tactic
import Mathlib.Algebra.MvPolynomial.Funext
namespace EP634.Opt
open MvPolynomial
variable {ι : Type}

noncomputable def specialVar (u : ι → ℤ) :
    Option (Option ι) → Polynomial (Polynomial ℤ)
  | none => Polynomial.C Polynomial.X
  | some none => Polynomial.X
  | some (some i) => Polynomial.C (Polynomial.C (u i))

noncomputable def specialize (u : ι → ℤ) (P : MvPolynomial (Option (Option ι)) ℤ) :
    Polynomial (Polynomial ℤ) :=
  MvPolynomial.eval₂ (Polynomial.C.comp Polynomial.C) (specialVar u) P

def evalPoint {R : Type} [CommRing R] (u : ι → ℤ) (s z : R) :
    Option (Option ι) → R
  | none => z
  | some none => s
  | some (some i) => (u i : R)

theorem eval_specialize {R : Type} [CommRing R] (u : ι → ℤ)
    (P : MvPolynomial (Option (Option ι)) ℤ) (s z : R) :
    ((specialize u P).map (Polynomial.eval₂RingHom (Int.castRingHom R) z)).eval s =
      MvPolynomial.aeval (evalPoint u s z) P := by
  rw [Polynomial.eval_map, ← Polynomial.coe_eval₂RingHom, specialize, eval₂_comp_left,
      MvPolynomial.aeval_def]
  refine MvPolynomial.eval₂Hom_congr (RingHom.ext_int _ _) ?_ rfl
  funext i
  rcases i with _ | (_ | i) <;>
    simp [evalPoint, specialVar, Polynomial.coe_eval₂RingHom]
  exact map_intCast (Polynomial.eval₂RingHom (Polynomial.eval₂RingHom (Int.castRingHom R) z) s) (u i)

end EP634.Opt
