import Mathlib

/-!
# Erdős 634, Criterion §2.2: seven primitive rank-one relations

Assume the generator p of a nonzero balanced rank-one integer row space
has each coordinate in [-2,2], has both positive and negative entries,
and is primitive (gcd of absolute coordinates is 1).

This file independently checks the COMPLETE finite catalogue of the
seven primitive representatives up to coordinate permutation and
overall sign. All 5^3=125 bounded triples are checked by the Lean kernel.

Still open: the general combinatorial argument that every geometric
port certificate has a balanced rank-one row family with those bounds;
also the equivalence between these relations and the seven analytic
side parametrizations.
-/

namespace Erdos634
namespace RankOneCatalogue

abbrev Triple := ℤ × ℤ × ℤ

/-- All six coordinate permutations of one signed triple. -/
def permutations (a b c : ℤ) : List Triple :=
  [(a,b,c), (a,c,b), (b,a,c), (b,c,a), (c,a,b), (c,b,a)]

def signedOrbit (a b c : ℤ) : List Triple :=
  permutations a b c ++ permutations (-a) (-b) (-c)

/-- The seven primitive generator types from Criterion §2.2. -/
def sevenOrbits : List Triple :=
    signedOrbit (-2) (-2) 1 ++
    signedOrbit (-2) (-1) 1 ++
    signedOrbit (-2) (-1) 2 ++
    signedOrbit (-2) 0 1 ++
    signedOrbit (-1) (-1) 1 ++
    signedOrbit (-1) 0 1 ++
    signedOrbit (-1) (-1) 2

/-- A Fin 5 coordinate represents an integer in [-2,2]. -/
def signedCoord (i : Fin 5) : ℤ := (i.val : ℤ) - 2

abbrev PrimitiveMixed (a b c : ℤ) : Prop :=
  (a < 0 ∨ b < 0 ∨ c < 0) ∧
  (0 < a ∨ 0 < b ∨ 0 < c) ∧
  Nat.gcd a.natAbs (Nat.gcd b.natAbs c.natAbs) = 1

/-- Fully exhaustive, kernel-reducible finite classification. -/
theorem bounded_primitive_mixed_seven_orbits :
    ∀ i j k : Fin 5,
      PrimitiveMixed (signedCoord i) (signedCoord j) (signedCoord k) →
        (signedCoord i, signedCoord j, signedCoord k) ∈ sevenOrbits := by
  decide

end RankOneCatalogue
end Erdos634
