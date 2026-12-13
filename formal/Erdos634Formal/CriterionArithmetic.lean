import Mathlib

/-!
# Erdős 634: the arithmetic part of the base-96 coefficient criterion

This module proves the literal digit encoding identities from the
"Arithmetic test" manuscript, Sections 3.2 and 3.5. It does NOT identify
which words represent valid dissections and does NOT prove the port criterion.
-/

namespace Erdos634
namespace CriterionArithmetic

/-- The alphabet encodes four bracket kinds, two port types, two cap flags,
three labels indexed 0,1,2, and two flat marks. -/
def letterCode (bracket port cap label flat : ℕ) : ℕ :=
  24 * bracket + 12 * port + 6 * cap + 2 * label + flat

theorem letterCode_lt_96
    (bracket port cap label flat : ℕ)
    (hj : bracket < 4) (hs : port < 2) (hc : cap < 2)
    (hl : label < 3) (hf : flat < 2) :
    letterCode bracket port cap label flat < 96 := by
  unfold letterCode
  omega

/-- All five fields of a valid base-96 letter are uniquely decodable. -/
theorem letterCode_injective_on_valid
    (j s c l f j' s' c' l' f' : ℕ)
    (hj : j < 4) (hs : s < 2) (hc : c < 2)
    (hl : l < 3) (hf : f < 2)
    (hj' : j' < 4) (hs' : s' < 2) (hc' : c' < 2)
    (hl' : l' < 3) (hf' : f' < 2)
    (heq : letterCode j s c l f = letterCode j' s' c' l' f') :
    j = j' ∧ s = s' ∧ c = c' ∧ l = l' ∧ f = f' := by
  unfold letterCode at heq
  omega

/-- The manuscript's number of ports, positions and digit coordinates. -/
def numDarts (N : ℕ) : ℕ := 3 * (N + 1)
def numPorts (N : ℕ) : ℕ := 2 * numDarts N
def coefficientIndex (N : ℕ) : ℕ := 96 ^ numPorts N
def coefficientBase (N : ℕ) : ℕ := coefficientIndex N + 1

theorem coefficientIndex_formula (N : ℕ) :
    coefficientIndex N = 96 ^ (6 * (N + 1)) := by
  unfold coefficientIndex numPorts numDarts
  congr 1
  unfold numPorts numDarts
  ring

/-- Seven bits per base-96 letter give 42(N+1) bits per word. -/
theorem word_bit_bound (N : ℕ) :
    7 * numPorts N = 42 * (N + 1) := by
  unfold numPorts numDarts
  ring

/-- The floor-difference in Theorem 1 is exactly a positional digit.
No assumption about geometry or polynomial coefficients is needed. -/
theorem floor_difference_eq_digit (z b k : ℕ) :
    z / b ^ k - b * (z / b ^ (k + 1)) = (z / b ^ k) % b := by
  have hdiv : z / b ^ (k + 1) = (z / b ^ k) / b := by
    simp only [pow_succ]
    exact (Nat.div_div_eq_div_mul z (b ^ k) b).symm
  rw [hdiv]
  have hrem := Nat.mod_add_div (z / b ^ k) b
  omega

theorem digit_lt_base (z b k : ℕ) (hb : 0 < b) :
    (z / b ^ k) % b < b := Nat.mod_lt _ hb

/-- Reversed-letter matching is based on a positional expansion. -/
def evalWord (b : ℕ) : List ℕ → ℕ
  | [] => 0
  | a :: rest => a + b * evalWord b rest

/-- For digits 0 ≤ a < b the complement is b-1-a. -/
def complementWord (b : ℕ) (xs : List ℕ) : List ℕ :=
  xs.map (fun a => b - 1 - a)

/-- The complementary words always sum to the all-(b-1) positional word. -/
theorem evalWord_complement (b : ℕ) (hb : 0 < b)
    (xs : List ℕ) (hxs : ∀ a ∈ xs, a < b) :
    evalWord b xs + evalWord b (complementWord b xs) + 1 =
      b ^ xs.length := by
  induction xs with
  | nil =>
      simp [evalWord, complementWord]
  | cons a rest ih =>
      have ha : a < b := hxs a (by simp)
      have hrest : ∀ x ∈ rest, x < b := by
        intro x hx
        exact hxs x (by simp [hx])
      have heq := ih hrest
      have hcomp : a + (b - 1 - a) + 1 = b := by omega
      simp only [evalWord, complementWord, List.map_cons,
        List.length_cons, pow_succ]
      calc
        a + b * evalWord b rest +
            (b - 1 - a + b * evalWord b (rest.map fun a => b - 1 - a)) + 1
            = (a + (b - 1 - a) + 1) +
                b * evalWord b rest +
                b * evalWord b (rest.map fun a => b - 1 - a) := by omega
        _ = b * (evalWord b rest +
              evalWord b (rest.map fun a => b - 1 - a) + 1) := by
              rw [hcomp]
              ring
        _ = b * b ^ rest.length := by
              change evalWord b rest +
                evalWord b (complementWord b rest) + 1 =
                b ^ rest.length at heq
              rw [heq]
        _ = b ^ rest.length * b := by ring

end CriterionArithmetic
end Erdos634
