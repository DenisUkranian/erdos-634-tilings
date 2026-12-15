import EP634.Seven
import EP634.ShortPoly
import EP634.WordWeight
import EP634.CodeDegree
import EP634.SparseSize

/-!
# Quantitative bounds for the seven-parameter substitution

The twelve coordinates use monomials, a signed sum of three monomials,
and a monomial with scalar factor 2n. We bound degree and weight together.
-/
namespace EP634.Code
open EP634.Box MvPolynomial

private abbrev PolySevenSize := MvPolynomial (Fin 7) ℤ

private def Size (p : PolySevenSize) (d b : ℕ) : Prop := p.totalDegree ≤ d ∧ weight p ≤ b

private theorem Size.mul {p q : PolySevenSize} {d e b c : ℕ} (hp : Size p d b) (hq : Size q e c) :
    Size (p*q) (d+e) (b*c) :=
  ⟨(totalDegree_mul _ _).trans (Nat.add_le_add hp.1 hq.1),
   (weight_mul _ _).trans (Nat.mul_le_mul hp.2 hq.2)⟩

private theorem Size.add {p q : PolySevenSize} {d b c : ℕ} (hp : Size p d b) (hq : Size q d c) :
    Size (p+q) d (b+c) :=
  ⟨(totalDegree_add _ _).trans (max_le hp.1 hq.1),
   (weight_add _ _).trans (Nat.add_le_add hp.2 hq.2)⟩

private theorem Size.sub {p q : PolySevenSize} {d b c : ℕ} (hp : Size p d b) (hq : Size q d c) :
    Size (p-q) d (b+c) :=
  ⟨(totalDegree_sub _ _).trans (max_le hp.1 hq.1),
   (weight_sub _ _).trans (Nat.add_le_add hp.2 hq.2)⟩

private theorem Size.sq {p : PolySevenSize} {d b : ℕ} (hp : Size p d b) : Size (p^2) (2*d) (b^2) :=
  ⟨(totalDegree_pow _ _).trans (Nat.mul_le_mul_left _ hp.1),
   (weight_pow _ _).trans (Nat.pow_le_pow_left hp.2 _)⟩

private theorem Size.mono {p : PolySevenSize} {d e b c : ℕ} (hp : Size p d b) (hd : d ≤ e) (hb : b ≤ c) :
    Size p e c := ⟨hp.1.trans hd,hp.2.trans hb⟩

private theorem sizeX (i : Fin 7) : Size (X i) 1 1 :=
  ⟨(totalDegree_X _).le,(weight_X _).le⟩

private theorem sizeNat (n : ℕ) : Size (n : PolySevenSize) 0 n := by
  exact ⟨by simpa using (totalDegree_C (σ := Fin 7) (n : ℤ)).le, (weight_natCast n).le⟩

private theorem size_six (a b c d e f : Fin 7) :
    Size (X a * X b * X c * X d * X e * X f) 6 1 :=
  (((((sizeX a).mul (sizeX b)).mul (sizeX c)).mul (sizeX d)).mul (sizeX e)).mul (sizeX f)

private theorem size_sevenX : Size (sevenX X) 6 1 := size_six 6 0 1 2 3 4

private theorem size_sevenSq (i : Fin 5) : Size (sevenSq X i) 12 1 := by
  fin_cases i
  · exact (size_six 6 5 1 2 3 4).sq
  · exact (size_six 6 5 0 2 3 4).sq
  · exact (size_six 6 5 0 1 3 4).sq
  · exact (size_six 6 5 0 1 2 4).sq
  · exact (size_six 6 5 0 1 2 3).sq

private theorem coord_bounds (n : ℕ) (i : Key) : Size (seven n X i) 20 (2*n+3) := by
  rcases i with i | (i|i)
  · fin_cases i
    · exact size_sevenX.mono (by decide) (by omega)
    · have hv := (size_sevenX.sq.add (size_sevenSq 4)).sub (size_sevenSq 3)
      exact ((hv.mul (sizeX 5).sq).mul size_sevenX).mono (by decide) (by omega)
    · have two : Size (2 : PolySevenSize) 0 2 := by simpa using sizeNat 2
      exact (((two.mul (sizeNat n)).mul (sizeX 5).sq).mul size_sevenX).mono
        (by decide) (by simp)
  · exact (size_sevenSq (Fin.castAdd 2 i)).mono (by decide) (by omega)
  · exact (sizeX (Fin.castAdd 1 i)).mono (by decide) (by omega)

theorem degree_seven (n : ℕ) (i : Key) :
    (seven n (X : Fin 7 → MvPolynomial (Fin 7) ℤ) i).totalDegree ≤ 20 :=
  (coord_bounds n i).1

theorem weight_seven_linear (n : ℕ) (i : Key) :
    weight (seven n (X : Fin 7 → MvPolynomial (Fin 7) ℤ) i) ≤ 2*n+3 :=
  (coord_bounds n i).2

theorem weight_seven_exp (n : ℕ) (i : Key) :
    weight (seven n (X : Fin 7 → MvPolynomial (Fin 7) ℤ) i) ≤ 2^(n+2) := by
  apply (weight_seven_linear n i).trans
  have h : n < 2^n := Nat.lt_two_pow_self
  rw [pow_add]
  omega

theorem weight_seven (n : ℕ) (i : Key) :
    weight (seven n (X : Fin 7 → MvPolynomial (Fin 7) ℤ) i) ≤ 2^(20*(n+1)) :=
  (weight_seven_exp n i).trans (Nat.pow_le_pow_right (by decide) (by omega))

theorem degree_seven_poly {n : ℕ} (w : Word n) :
    (sevenPoly w).totalDegree ≤ 20 * ((3*n+1)*(18*(n+1))) :=
  degree_bind (degree_seven n) (degree_poly_sharp w)

end EP634.Code
