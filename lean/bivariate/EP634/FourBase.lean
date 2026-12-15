import EP634.HeronBase
import EP634.Executable

/-! Four-variable integer polynomial, in standard algebraic notation. -/
noncomputable section
namespace EP634.Four
open MvPolynomial
abbrev Mat := Fin 3 → Fin 3 → ℤ
abbrev P4 := MvPolynomial (Fin 4) ℤ
abbrev P7 := MvPolynomial (Fin 7) ℤ

variable {R : Type} [CommRing R]

def sides (y : Fin 4 → R) (i : Fin 3) : R := y (Fin.castAdd 1 i)

def heron (x : Fin 3 → R) : R :=
  (x 0 + x 1 + x 2) * (-x 0 + x 1 + x 2) * (x 0 - x 1 + x 2) * (x 0 + x 1 - x 2)

def action (M : Mat) (x : Fin 3 → R) (i : Fin 3) : R := ∑ j, (M i j : R) * x j

def vals (M : Mat) (y : Fin 4 → R) : Fin 6 → R :=
  Fin.append (sides y) (action M (sides y))

def lift (M : Mat) (y : Fin 4 → R) (i : Fin 7) : R :=
  let v := vals M y
  let P := ∏ j, v j
  if h : i.val < 6 then 2 * (y 3)^2 * P * ∏ j ∈ Finset.univ.erase (⟨i.val,h⟩ : Fin 6), v j
  else y 3 * P^2

def qR (n : ℕ) (M : Mat) (p : P7) : P4 :=
  (bind₁ (lift M X) p)^2 + (2 * (X 3)^2 * (∏ i, vals M X i)^2 - 1)^2 +
    (heron (sides X) - 16)^2 + (heron (action M (sides X)) - 16 * (n:P4)^2)^2

end EP634.Four
end
