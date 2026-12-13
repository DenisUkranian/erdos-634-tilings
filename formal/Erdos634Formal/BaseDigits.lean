import Erdos634Formal.CriterionArithmetic

/-!
# Erdős 634 Criterion Theorem 1: positional digits without carry

The theorem below proves that interpreting a valid list of digits as
a natural number in base b, dividing by b^k and taking remainder b
recovers its k-th digit (or zero after the list ends).

This is the elementary "no carry" part of the coefficient formula.
It does not prove the generating-function recurrences, the entire
coefficient positivity criterion or geometric completeness.
-/

namespace Erdos634
namespace BaseDigits

open CriterionArithmetic

/-- The local encoding used in Criterion is exactly Nat.ofDigits. -/
theorem evalWord_eq_ofDigits (b : ℕ) (xs : List ℕ) :
    evalWord b xs = Nat.ofDigits b xs := by
  induction xs with
  | nil => rfl
  | cons d xs ih =>
      simp [evalWord, Nat.ofDigits, ih]

/-- Removing the first k digits corresponds to division by b^k. -/
theorem evalWord_div_pow (b k : ℕ) (xs : List ℕ)
    (hb : 0 < b) (hxs : ∀ d ∈ xs, d < b) :
    evalWord b xs / b ^ k = evalWord b (xs.drop k) := by
  simpa only [evalWord_eq_ofDigits] using
    (Nat.ofDigits_div_pow_eq_ofDigits_drop k hb xs hxs)

/-- A corrected coefficient-list digit formula, valid for any
positive integer base, including the manuscript's base K+1. -/
theorem evalWord_extract_digit (b k : ℕ) (xs : List ℕ)
    (hb : 0 < b) (hxs : ∀ d ∈ xs, d < b) :
    (evalWord b xs / b ^ k) % b =
      match xs.drop k with
      | [] => 0
      | d :: _ => d := by
  rw [evalWord_div_pow b k xs hb hxs]
  cases h : xs.drop k with
  | nil =>
      simp [evalWord]
  | cons d rest =>
      have hd : d < b := hxs d (List.mem_of_mem_drop (by
        rw [h]
        simp))
      simpa [h] using (evalWord_mod b d rest hd)

/-- The low-order digit recovered by two floor divisions is
exactly the least significant coefficient, when it is < b. -/
theorem evalWord_first_digit (b d : ℕ) (xs : List ℕ)
    (hd : d < b) :
    (evalWord b (d :: xs)) % b = d :=
  evalWord_mod b d xs hd

end BaseDigits
end Erdos634
