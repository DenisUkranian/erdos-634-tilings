import EP634.Four

/-! Eliminate the fourth variable by a quadratic norm. -/
noncomputable section
namespace EP634.Three
open MvPolynomial EP634.Four

abbrev P3 := MvPolynomial (Fin 3) ℤ

def t {R : Type} [CommRing R] (M : Mat) (x : Fin 3 → R) : R :=
  2 * (∏ i, Fin.append x (action M x) i)^2

def part (M : Mat) (f : P4) (e : ℕ) : P3 :=
  ∑ d ∈ f.support, if d 3 % 2 = e then
    C (f.coeff d) * (∏ i : Fin 3, X i ^ (d (Fin.castAdd 1 i))) *
      (t M X)^(f.totalDegree/2 - d 3 / 2) else 0

def q3R (n : ℕ) (M : Mat) (p : P7) : P3 :=
  let f := q n M p
  (t M X * (part M f 0)^2 - (part M f 1)^2)^2 +
    (heron X - 16)^2 + (heron (action M X) - 16 * (n:P3)^2)^2

end EP634.Three
end
