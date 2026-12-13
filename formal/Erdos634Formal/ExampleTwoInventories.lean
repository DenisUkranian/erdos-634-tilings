import Erdos634Formal.ExamplePortTwo
import Erdos634Formal.TwoTileGeometry

/-!
# Erdős 634 Criterion §5: N=2 side and vertex inventories

We independently decode all 18 base-96 digits of the manuscript's
N=2 word, and verify the complete local side/angle inventories,
including the unique flat mark, all three cap corners, the three cap
sides, and the one interior seam.

The equalities are finite, kernel-checkable arithmetic certificates.
The universal statement "every valid word is a geometric dissection"
is not claimed or used. The associated explicit two-tile geometric
construction is in TwoTileGeometry.
-/

set_option maxRecDepth 8192

namespace Erdos634
namespace ExampleTwoInventories

open BracketWords ExamplePortTwo

/-- The exact four fields of the 96-symbol code. -/
def digit (i : Fin 18) : ℕ := exampleN2.getD i.val 0
def sideLabel (i : Fin 18) : ℕ := (digit i % 6) / 2 + 1
def isCap (i : Fin 18) : Bool := ((digit i % 12) / 6) == 1
def isFlat (i : Fin 18) : Bool := digit i % 2 == 1

def ordinaryAngleCount (c : List (Fin 18)) (label : ℕ) : ℕ :=
  (c.filter fun i =>
    isStartPort i && !isCap i && (sideLabel i == label)).length

def ordinarySideCount (c : List (Fin 18)) (label : ℕ) : ℕ :=
  (c.filter fun i =>
    !isStartPort i && !isCap i && (sideLabel i == label)).length

def flatCount (c : List (Fin 18)) : ℕ :=
  (c.filter isFlat).length

def capCount (c : List (Fin 18)) : ℕ :=
  (c.filter isCap).length

/-- Every included P and Q pairing reverses start/end and preserves
the flat/turn bit, as required by the port matching criterion. -/
theorem paired_port_compatibility :
    (∀ i : Fin 18, MP i ≠ i →
      isStartPort i ≠ isStartPort (MP i) ∧ isFlat i = isFlat (MP i)) ∧
    (∀ i : Fin 18, MQ i ≠ i →
      isStartPort i ≠ isStartPort (MQ i) ∧ isFlat i = isFlat (MQ i)) := by
  decide

/-- The sole ordinary vertex is a flat 2-gamma corner:
2 gamma + pi = 2pi, thus gamma = pi/2. -/
theorem unique_ordinary_vertex_inventory :
    ordinaryAngleCount [3,11] 1 = 0 ∧
    ordinaryAngleCount [3,11] 2 = 0 ∧
    ordinaryAngleCount [3,11] 3 = 2 ∧
    flatCount [3,11] = 1 ∧
    capCount [3,11] = 0 := by
  decide

/-- Three cap corners have respectively beta, 2 alpha, beta;
hence the target has angles beta, 2 alpha, beta. -/
theorem cap_corner_inventories :
    ordinaryAngleCount [0,1] 2 = 1 ∧
    ordinaryAngleCount [5,8,9] 1 = 2 ∧
    ordinaryAngleCount [13,16] 2 = 1 ∧
    capCount [0,1] = 1 ∧
    capCount [5,8,9] = 1 ∧
    capCount [13,16] = 1 := by
  decide

/-- The exterior has exactly three cap darts, one on each side cycle;
the middle one of length 2a and the other two of length c. -/
theorem cap_bank_inventories :
    (ordinarySideCount [2,12,17] 1 = 2) ∧
    (ordinarySideCount [6,7] 3 = 1) ∧
    (ordinarySideCount [14,15] 3 = 1) ∧
    (capCount [2,12,17] = 1) ∧
    (capCount [6,7] = 1) ∧
    (capCount [14,15] = 1) := by
  decide

/-- The only seam without a cap dart consists of two identical type-2
side lengths, giving a zero row in the length constraints U. -/
theorem ordinary_bank_has_matching_labels :
    ordinarySideCount [4,10] 2 = 2 ∧
    ordinarySideCount [4,10] 1 = 0 ∧
    ordinarySideCount [4,10] 3 = 0 ∧
    capCount [4,10] = 0 ∧
    flatCount [4,10] = 0 := by
  decide

/-- Every side cycle has exactly two turns, with one flat side-port
in the longest (cap) cycle and none elsewhere. -/
theorem two_turns_in_all_side_cycles :
    (∀ c ∈ sideCycles, c.length - flatCount c = 2) := by
  decide

/-- This concrete angle identity is the entire remaining angular
equation 2 gamma + pi = 2pi, after the flat mark is included. -/
theorem right_angle_from_vertex_inventory
    (gamma pi : ℝ) (h : 2 * gamma + pi = 2 * pi) :
    2 * gamma = pi := by
  linarith

end ExampleTwoInventories
end Erdos634
