import Mathlib

/-!
# Erdős 634 Criterion §2.4: sharp rank-two angle denominator bound 33

The paper reduces a rank-two balanced angle system to
p = (-a,-b,c) with 0≤b≤a≤2, 1≤c≤3, and a positive primitive
kernel vector w=(w1,w2,w3). Balanced rows and the two opposing
cross-product signs yield
  w1 ≤ 2(b+c),   w2 ≤ 2(a+c),   c*w3=a*w1+b*w2.
The arithmetic proof below derives w1+w2+w3 ≤ 33, including
the exceptional (a,b,c)=(2,2,1) case excluded by primitivity.

IMPORTANT: deriving these numeric hypotheses from an arbitrary
geometric tiling is a separate, unformalized proof obligation.
-/

namespace Erdos634
namespace RankTwoDenominator

/-- A positive primitive integer angle vector has sum at most 33
under the precise row/cross-product inequalities of Criterion §2.4. -/
theorem denominator_le_thirty_three
    (a b c w₁ w₂ w₃ : ℕ)
    (ha : a ≤ 2) (hb : b ≤ a)
    (hc1 : 1 ≤ c) (hc3 : c ≤ 3)
    (hw₁ : 0 < w₁) (hw₂ : 0 < w₂) (hw₃ : 0 < w₃)
    (hfirst : w₁ ≤ 2 * (b+c))
    (hsecond : w₂ ≤ 2 * (a+c))
    (hrel : c*w₃ = a*w₁ + b*w₂)
    (hprim : Nat.gcd w₁ (Nat.gcd w₂ w₃) = 1) :
    w₁+w₂+w₃ ≤ 33 := by
  have hnot : ¬(a=2 ∧ b=2 ∧ c=1 ∧ w₁=6 ∧ w₂=6) := by
    rintro ⟨rfl,rfl,rfl,rfl,rfl⟩
    have hlast : w₃ = 24 := by omega
    subst w₃
    norm_num at hprim
  interval_cases a <;> interval_cases b <;> interval_cases c <;> omega

/-- The bound 33 cannot be improved using only these abstract input
inequalities: (a,b,c,w1,w2,w3)=(2,2,1,5,6,22) attains it. -/
theorem denominator_bound_is_sharp :
    ∃ a b c w₁ w₂ w₃ : ℕ,
      a ≤ 2 ∧ b ≤ a ∧ 1 ≤ c ∧ c ≤ 3 ∧
      0 < w₁ ∧ 0 < w₂ ∧ 0 < w₃ ∧
      w₁ ≤ 2*(b+c) ∧ w₂ ≤ 2*(a+c) ∧
      c*w₃ = a*w₁+b*w₂ ∧
      Nat.gcd w₁ (Nat.gcd w₂ w₃) = 1 ∧
      w₁+w₂+w₃ = 33 := by
  refine ⟨2,2,1,5,6,22, ?_⟩
  norm_num

end RankTwoDenominator
end Erdos634
