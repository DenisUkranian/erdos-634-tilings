import EP634.Three

/-! A finite collection of polynomial charts for the tile with fixed area. -/
noncomputable section
namespace EP634.Two
open MvPolynomial EP634.Three
abbrev P2 := MvPolynomial (Fin 2) ℤ

variable {R : Type} [CommRing R]

def A (b : Fin 2 → R) : R := 1 + (b 0)^2
def z (b : Fin 2 → R) : R := 2 + (b 1)^2
def W (b : Fin 2 → R) : Fin 3 → R :=
  ![(z b - 1)*(A b)^2, (z b - 1)*z b, (A b)^2+z b]

def K (b : Fin 2 → R) : R := (z b-1)*z b*A b*W b 2

def vertex (σ : Equiv.Perm (Fin 3)) (b : Fin 2 → R) (i : Fin 3) : R :=
  ![W b 1+W b 2,W b 0+W b 2,W b 0+W b 1] (σ i)

def part (σ : Equiv.Perm (Fin 3)) (p : P3) (e : ℕ) : P2 :=
  ∑ d ∈ p.support, if (∑ i, d i) % 2 = e then
    C (p.coeff d) * (∏ i, (vertex σ X i) ^ d i) *
      (K X)^(p.totalDegree/2 - (∑ i, d i)/2) else 0

def q2R (σ : Equiv.Perm (Fin 3)) (p : P3) : P2 :=
  K X * (part σ p 0)^2 - (part σ p 1)^2

end EP634.Two
end
