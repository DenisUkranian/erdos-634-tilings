import EP634.Seven

namespace EP634.Code

noncomputable def sevenPoly {n : ℕ} (w : Word n) : MvPolynomial (Fin 7) ℤ :=
  MvPolynomial.bind₁ (seven n (MvPolynomial.X : Fin 7 → MvPolynomial (Fin 7) ℤ)) (poly w)

end EP634.Code
