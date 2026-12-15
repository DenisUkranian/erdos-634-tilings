import EP634.ShortPoly
import EP634.DirectCode
import EP634.CodeEval

/-!
Executable substitution of the seven shared parameters, with an evaluation
identity over any commutative ring.
-/
namespace EP634.Code
open MvPolynomial
variable {n : ℕ}

private abbrev S7 := MvPolynomial (Fin 7) ℤ

section
open EP634.Exec (times powE var plus minus con)
local infixl:70 " ⊠ " => times

private def baseE (r : Fin 7 → S7) := r 6 ⊠ r 0 ⊠ r 1 ⊠ r 2 ⊠ r 3 ⊠ r 4

private def squaresE (r : Fin 7 → S7) (i : Fin 5) : S7 :=
  ![powE (r 6 ⊠ r 5 ⊠ r 1 ⊠ r 2 ⊠ r 3 ⊠ r 4) 2,
    powE (r 6 ⊠ r 5 ⊠ r 0 ⊠ r 2 ⊠ r 3 ⊠ r 4) 2,
    powE (r 6 ⊠ r 5 ⊠ r 0 ⊠ r 1 ⊠ r 3 ⊠ r 4) 2,
    powE (r 6 ⊠ r 5 ⊠ r 0 ⊠ r 1 ⊠ r 2 ⊠ r 4) 2,
    powE (r 6 ⊠ r 5 ⊠ r 0 ⊠ r 1 ⊠ r 2 ⊠ r 3) 2] i

private def coordinatesE (n : ℕ) (r : Fin 7 → S7) : Key → S7
  | .inl i => ![baseE r,
      minus (plus (powE (baseE r) 2) (squaresE r 4)) (squaresE r 3) ⊠ powE (r 5) 2 ⊠ baseE r,
      con 2 ⊠ con n ⊠ powE (r 5) 2 ⊠ baseE r] i
  | .inr (.inl j) => squaresE r (Fin.castAdd 2 j)
  | .inr (.inr k) => r (Fin.castAdd 1 k)

private theorem coordinatesE_eq (n : ℕ) :
    coordinatesE n var = seven n (X : Fin 7 → S7) := by
  have hv : (var : Fin 7 → S7) = X := funext Exec.var_eq
  rw [hv]
  funext i
  rcases i with i | j | k <;>
    simp [coordinatesE, seven, squaresE, sevenSq, baseE, sevenX]

/-- Sparse seven-variable specialization of the direct traversal compiler. -/
def sevenDirect (w : Word n) : MvPolynomial (Fin 7) ℤ :=
  Exec.subst (coordinatesE n var) (direct w)

theorem sevenDirect_eq (w : Word n) : sevenDirect w = sevenPoly w := by
  rw [sevenDirect, Exec.subst_eq, coordinatesE_eq, direct_eq, sevenPoly]

end

section
variable {R S : Type} [CommRing R] [CommRing S]

theorem map_seven (f : R →+* S) (n : ℕ) (r : Fin 7 → R) :
    (fun i => f (seven n r i)) = seven n (fun j => f (r j)) := by
  have hs (j : Fin 5) : f (sevenSq r j) = sevenSq (fun k => f (r k)) j := by
    fin_cases j <;> simp [sevenSq]
  funext i
  rcases i with i | j | k
  · fin_cases i <;> simp [seven, sevenX, hs, map_ofNat]
  · exact hs _
  · rfl

theorem eval_sevenPoly_ring (w : Word n) (x : Fin 7 → R) :
    MvPolynomial.eval₂ (Int.castRingHom R) x (sevenPoly w) =
      Slim.form (n := n) (raw (List.ofFn w) (seven n x)) := by
  change (eval₂Hom (Int.castRingHom R) x) (sevenPoly w) = _
  rw [sevenPoly, eval₂Hom_bind₁, map_seven]
  simp only [coe_eval₂Hom, eval₂_X, eval_poly_ring]

theorem eval_sevenPoly (w : Word n) (x : Fin 7 → ℝ) :
    MvPolynomial.eval₂ (Int.castRingHom ℝ) x (sevenPoly w) =
      Slim.form (n := n) (raw (List.ofFn w) (seven n x)) :=
  eval_sevenPoly_ring w x

end
end EP634.Code
