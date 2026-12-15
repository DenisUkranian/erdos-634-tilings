import EP634.Letters

/-! Seven real parameters suffice for all twelve input coordinates. -/
namespace EP634.Code
open EP634.Plane

section
variable {R : Type} [CommRing R]

def sevenX (r : Fin 7 → R) : R := r 6 * r 0 * r 1 * r 2 * r 3 * r 4

def sevenSq (r : Fin 7 → R) (i : Fin 5) : R :=
  ![(r 6 * r 5 * r 1 * r 2 * r 3 * r 4)^2,
    (r 6 * r 5 * r 0 * r 2 * r 3 * r 4)^2,
    (r 6 * r 5 * r 0 * r 1 * r 3 * r 4)^2,
    (r 6 * r 5 * r 0 * r 1 * r 2 * r 4)^2,
    (r 6 * r 5 * r 0 * r 1 * r 2 * r 3)^2] i

def seven (n : ℕ) (r : Fin 7 → R) : Key → R
  | .inl i => ![sevenX r, (sevenX r ^ 2 + sevenSq r 4 - sevenSq r 3) * r 5 ^ 2 * sevenX r,
      2 * (n : R) * r 5 ^ 2 * sevenX r] i
  | .inr (.inl j) => sevenSq r (Fin.castAdd 2 j)
  | .inr (.inr k) => r (Fin.castAdd 1 k)

end

end EP634.Code
