import Mathlib

/-!
# Erdős 634: existence of primitive bases by finite square descent

This proves the general order-theoretic step in Classification, Section 1:
every element of the square-multiple closure of a family of *positive*
coefficients descends to a coefficient having no proper squared divisor
still belonging to the family. The particular thirteen-family coefficient
predicate is not characterized in this module.
-/

namespace Erdos634
namespace PrimitiveBases

/-- a <=square n means n=a*m² for a strictly positive integer multiplier. -/
def SquareMultiple (a n : ℕ) : Prop :=
  ∃ m : ℕ, 0 < m ∧ n = a * m ^ 2

/-- A consists of positive-square multiples of elements of D. -/
def Eligible (D : ℕ → Prop) (n : ℕ) : Prop :=
  ∃ a : ℕ, D a ∧ SquareMultiple a n

/-- This is the minimal subset B of the coefficient list D. -/
def Primitive (D : ℕ → Prop) (a : ℕ) : Prop :=
  D a ∧ ∀ j : ℕ, 2 ≤ j → j ^ 2 ∣ a → ¬ D (a / j ^ 2)

/-- A coefficient in D has a primitive square-divisor predecessor. -/
theorem coefficient_descends
    (D : ℕ → Prop) (hpositive : ∀ a, D a → 0 < a) :
    ∀ a : ℕ, D a →
      ∃ b : ℕ, Primitive D b ∧ SquareMultiple b a := by
  intro a
  induction a using Nat.strong_induction_on with
  | h a ih =>
      intro ha
      by_cases hprimitive :
          ∀ j : ℕ, 2 ≤ j → j ^ 2 ∣ a → ¬ D (a / j ^ 2)
      · refine ⟨a, ⟨ha, hprimitive⟩, 1, by norm_num, ?_⟩
        norm_num
      · push_neg at hprimitive
        obtain ⟨j, hj, hjdvd, hsmaller⟩ := hprimitive
        have hmul : (a / j ^ 2) * j ^ 2 = a :=
          Nat.div_mul_cancel hjdvd
        have haPos : 0 < a := hpositive a ha
        have hj2 : 2 ≤ j ^ 2 := by nlinarith
        have hdivpos : 0 < a / j ^ 2 := by
          by_contra hn
          have hzero : a / j ^ 2 = 0 := Nat.eq_zero_of_not_pos hn
          rw [hzero] at hmul
          simp at hmul
          omega
        have hlt : a / j ^ 2 < a := by
          nlinarith
        obtain ⟨b, hprim, ⟨k, hkPos, hEq⟩⟩ :=
          ih (a / j ^ 2) hlt hsmaller
        refine ⟨b, hprim, ⟨k * j, by positivity, ?_⟩⟩
        calc
          a = (a / j ^ 2) * j ^ 2 := hmul.symm
          _ = (b * k ^ 2) * j ^ 2 := by rw [hEq]
          _ = b * (k * j) ^ 2 := by ring

/-- In particular, every square-class element represented by D has a
representation from a primitive base in B. This does not assume any
geometry or any primality theorem. -/
theorem eligible_has_primitive
    (D : ℕ → Prop) (hpositive : ∀ a, D a → 0 < a)
    (n : ℕ) (hn : Eligible D n) :
    ∃ b : ℕ, Primitive D b ∧ SquareMultiple b n := by
  obtain ⟨a, ha, ⟨m, hmPos, hEqN⟩⟩ := hn
  obtain ⟨b, hb, ⟨k, hkPos, hEqA⟩⟩ :=
    coefficient_descends D hpositive a ha
  refine ⟨b, hb, ⟨k * m, by positivity, ?_⟩⟩
  calc
    n = a * m ^ 2 := hEqN
    _ = (b * k ^ 2) * m ^ 2 := by rw [hEqA]
    _ = b * (k * m) ^ 2 := by ring

end PrimitiveBases
end Erdos634
