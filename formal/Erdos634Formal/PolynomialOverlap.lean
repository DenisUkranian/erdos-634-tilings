import Erdos634Formal.CriterionSupport

/-!
# Erdős 634, Criterion §3.5: polynomial coefficient counts common words

For any two FINITE sets of correctly bounded base-b words, form
polynomials by summing the monomials indexed by their direct and
complemented positional exponents. This module proves that the target
coefficient in their product is precisely the number of common words.

The proof is independent of any particular P/Q grammar, recursion,
geometry or undecided tile count. The missing problem-specific task is
to show that the manuscript's dynamic programs compute exactly the
sets of *geometrically valid* P/Q accepted words.
-/

namespace Erdos634
namespace PolynomialOverlap

open CriterionArithmetic CriterionSupport

/-- Formal generating polynomial for the words accepted by the first test. -/
noncomputable def directPolynomial (b : ℕ) (P : Finset (List ℕ)) : Polynomial ℕ :=
  ∑ p ∈ P, (Polynomial.X : Polynomial ℕ) ^ (evalWord b p)

/-- The second test uses the digitwise complements. -/
noncomputable def complementaryPolynomial (b : ℕ) (Q : Finset (List ℕ)) : Polynomial ℕ :=
  ∑ q ∈ Q, (Polynomial.X : Polynomial ℕ) ^
    (evalWord b (complementWord b q))

/-- The coefficient of X^(b^m-1) in the product is the number of
coinciding exponent pairs; no carrying or positivity argument is used. -/
theorem product_coefficient_eq_collision_count
    (b m : ℕ) (hb : 0 < b)
    (P Q : Finset (List ℕ)) :
    ((directPolynomial b P * complementaryPolynomial b Q).coeff
      (b ^ m - 1)) = collisionCount b m P Q := by
  classical
  unfold directPolynomial complementaryPolynomial collisionCount
  calc
    (((∑ p ∈ P, (Polynomial.X : Polynomial ℕ) ^ (evalWord b p)) *
        (∑ q ∈ Q, (Polynomial.X : Polynomial ℕ) ^
          evalWord b (complementWord b q))).coeff (b ^ m - 1))
      = ∑ q ∈ Q, ∑ p ∈ P,
          (((Polynomial.X : Polynomial ℕ) ^ evalWord b p) *
            (Polynomial.X : Polynomial ℕ) ^
                evalWord b (complementWord b q)).coeff (b ^ m - 1) := by
          simp only [Finset.sum_mul, Finset.mul_sum, Polynomial.finsetSum_coeff]
    _ = ∑ p ∈ P, ∑ q ∈ Q,
          (((Polynomial.X : Polynomial ℕ) ^ evalWord b p) *
            (Polynomial.X : Polynomial ℕ) ^
                evalWord b (complementWord b q)).coeff (b ^ m - 1) := by
          rw [Finset.sum_comm]
    _ = ∑ p ∈ P, ∑ q ∈ Q,
          if ExponentsCoincide b m p q then 1 else 0 := by
          apply Finset.sum_congr rfl
          intro p hp
          apply Finset.sum_congr rfl
          intro q hq
          rw [← pow_add, Polynomial.coeff_X_pow]
          have hpositive : 0 < b ^ m := pow_pos hb _
          have hiff :
              b ^ m - 1 =
                evalWord b p + evalWord b (complementWord b q) ↔
                  ExponentsCoincide b m p q := by
            unfold ExponentsCoincide
            omega
          by_cases h : ExponentsCoincide b m p q
          · have heq := hiff.mpr h
            simp [heq, h]
          · have hne : b ^ m - 1 ≠
                evalWord b p + evalWord b (complementWord b q) :=
              fun hx => h (hiff.mp hx)
            simp [hne, h]
    _ = ∑ p ∈ P, ∑ q ∈ Q,
          if ExponentsCoincide b m p q then 1 else 0 := rfl

/-- Exact coefficient formula from the arithmetic layer of Criterion:
there is one contributing pair for each word accepted by BOTH tests. -/
theorem product_coefficient_eq_common_words
    (b m : ℕ) (hb : 0 < b)
    (P Q : Finset (List ℕ))
    (hP : BoundedWords b m P) (hQ : BoundedWords b m Q) :
    ((directPolynomial b P * complementaryPolynomial b Q).coeff
      (b ^ m - 1)) = (P ∩ Q).card := by
  rw [product_coefficient_eq_collision_count b m hb P Q]
  exact collision_count_eq_inter_card b m hb P Q hP hQ

/-- Exact existence version, leaving just the geometry-specific
interpretation of accepted words unresolved. -/
theorem positive_product_coefficient_iff_common_word
    (b m : ℕ) (hb : 0 < b)
    (P Q : Finset (List ℕ))
    (hP : BoundedWords b m P) (hQ : BoundedWords b m Q) :
    0 < ((directPolynomial b P * complementaryPolynomial b Q).coeff
      (b ^ m - 1)) ↔
      ∃ w, w ∈ P ∧ w ∈ Q := by
  rw [product_coefficient_eq_collision_count b m hb P Q]
  exact positive_collision_iff_common_accepted_word b m hb P Q hP hQ


/-- Criterion §3.5, the bound preventing carries in a base-(K+1)
integer product. The coefficient of X^n in a product of two 0/1
polynomials has at most n+1 contributing pairs. -/
theorem binary_polynomials_product_coeff_le
    (p q : Polynomial ℕ)
    (hp : ∀ n, p.coeff n ≤ 1) (hq : ∀ n, q.coeff n ≤ 1)
    (n : ℕ) :
    (p * q).coeff n ≤ n + 1 := by
  rw [Polynomial.coeff_mul]
  calc
    (∑ ij ∈ (Finset.HasAntidiagonal.antidiagonal n),
        p.coeff ij.1 * q.coeff ij.2)
      ≤ ∑ _ij ∈ (Finset.HasAntidiagonal.antidiagonal n), (1 : ℕ) := by
          apply Finset.sum_le_sum
          intro ij hij
          exact (Nat.mul_le_mul (hp ij.1) (hq ij.2)).trans_eq (by norm_num)
    _ = n + 1 := by simp

/-- Every coefficient below the requested position K is strictly
smaller than the chosen base K+1, so ordinary integer evaluation
has no carry into these positions. This is the arithmetic reason the
two floor divisions in Criterion Theorem 1 work. -/
theorem binary_product_coeff_lt_encoding_base
    (K : ℕ) (p q : Polynomial ℕ)
    (hp : ∀ n, p.coeff n ≤ 1) (hq : ∀ n, q.coeff n ≤ 1)
    (n : ℕ) (hn : n < K) :
    (p*q).coeff n < K + 1 := by
  have h := binary_polynomials_product_coeff_le p q hp hq n
  omega

end PolynomialOverlap
end Erdos634
