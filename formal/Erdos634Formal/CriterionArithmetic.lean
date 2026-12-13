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
  unfold coefficientIndex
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
              simpa [complementWord] using
                congrArg (fun z : ℕ => b * z) heq
        _ = b ^ rest.length * b := by ring


/-- The first position of a valid positional word is its residue modulo b. -/
theorem evalWord_mod (b a : ℕ) (rest : List ℕ) (ha : a < b) :
    evalWord b (a :: rest) % b = a := by
  simp [evalWord, Nat.add_mod, Nat.mod_eq_of_lt ha]

/-- Positional encoding is injective among words of the same length with
digits strictly below the base. Equality of lengths is essential, because
trailing zeroes do not change the encoding. -/
theorem evalWord_injective_fixed_length (b : ℕ) (hb : 0 < b) :
    ∀ xs ys : List ℕ, xs.length = ys.length →
      (∀ a ∈ xs, a < b) → (∀ a ∈ ys, a < b) →
      evalWord b xs = evalWord b ys → xs = ys := by
  intro xs
  induction xs with
  | nil =>
      intro ys hlen _ _ _
      cases ys with
      | nil => rfl
      | cons y ys => simp at hlen
  | cons a xs ih =>
      intro ys hlen hxs hys heq
      cases ys with
      | nil => simp at hlen
      | cons a' ys =>
          have ha : a < b := hxs a (by simp)
          have ha' : a' < b := hys a' (by simp)
          have hmod := congrArg (fun z : ℕ => z % b) heq
          rw [evalWord_mod b a xs ha, evalWord_mod b a' ys ha'] at hmod
          have hmul : b * evalWord b xs = b * evalWord b ys := by
            simp only [evalWord] at heq
            rw [hmod] at heq
            omega
          have htail : evalWord b xs = evalWord b ys :=
            Nat.mul_left_cancel hb hmul
          have hlen' : xs.length = ys.length := by simpa using hlen
          have hxs' : ∀ x ∈ xs, x < b := by
            intro x hx
            exact hxs x (by simp [hx])
          have hys' : ∀ x ∈ ys, x < b := by
            intro x hx
            exact hys x (by simp [hx])
          have hrest := ih ys hlen' hxs' hys' htail
          simp [hmod, hrest]

/-- A pair of complementary word exponents sums to b^length - 1
if and only if the underlying valid words are identical.
This is the arithmetic heart of the two-bracketing encoding. -/
theorem complementary_exponents_match (b : ℕ) (hb : 0 < b)
    (xs ys : List ℕ) (hlen : xs.length = ys.length)
    (hx : ∀ a ∈ xs, a < b) (hy : ∀ a ∈ ys, a < b) :
    evalWord b xs + evalWord b (complementWord b ys) + 1 =
      b ^ xs.length ↔ xs = ys := by
  constructor
  · intro heq
    have hcomp := evalWord_complement b hb ys hy
    rw [← hlen] at hcomp
    have hword : evalWord b xs = evalWord b ys := by omega
    exact evalWord_injective_fixed_length b hb xs ys hlen hx hy hword
  · intro hxy
    subst ys
    exact evalWord_complement b hb xs hx

end CriterionArithmetic
end Erdos634
