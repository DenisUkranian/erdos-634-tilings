import Erdos634Formal.BracketWords

/-!
# Criterion §5: finite port-map certificate for N=2

The manuscript gives an 18-letter base-96 word. In this file the two
noncrossing bracket matchings are expanded to explicit involutions MP,MQ,
and the polygon/side-corner permutations are R=δMP, D=δMQ.

The Lean kernel checks that:
* the two maps are involutions;
* the stated polygon and side/corner cycle lists exhaust all 18 ports
  without duplicates and have the claimed successor relation;
* all cycles of D have uniform start/end port type;
* there are exactly three polygon cycles and eight dual cycles,
  with four side cycles and four vertex cycles, so s+v=8=2·2+4.

The geometric interpretation (and the angle, bank length and cap tests)
remains a separate task. This is only an EXACT FINITE COMBINATORIAL
CERTIFICATE for the manuscript's illustrative N=2 instance.
-/

set_option maxRecDepth 4096

namespace Erdos634
namespace ExamplePortTwo

open BracketWords

/-- Matching on the P family, fixing all Q ports. -/
def MP : Fin 18 → Fin 18 :=
  ![6,1,2,3,4,5,0,7,14,9,10,11,12,13,8,15,16,17]

/-- Matching on the Q family, fixing all P ports. -/
def MQ : Fin 18 → Fin 18 :=
  ![0,17,11,10,9,7,6,5,8,4,3,2,16,15,14,13,12,1]

def delta (i : Fin 18) : Fin 18 := i + 1

/-- R cycles are polygons; D cycles are the seams and corners. -/
def R (i : Fin 18) : Fin 18 := delta (MP i)
def D (i : Fin 18) : Fin 18 := delta (MQ i)

theorem pair_involutions :
    (∀ i : Fin 18, MP (MP i) = i) ∧
    (∀ i : Fin 18, MQ (MQ i) = i) := by
  decide

def polygons : List (List (Fin 18)) :=
  [[0,7,8,15,16,17],
   [1,2,3,4,5,6],
   [9,10,11,12,13,14]]

def dualCycles : List (List (Fin 18)) :=
  [[0,1], [2,12,17], [3,11], [4,10],
   [5,8,9], [6,7], [13,16], [14,15]]

/-- Explicit directed edges of a cyclic word, including its last-to-first edge. -/
def cycleEdges (c : List (Fin 18)) : List (Fin 18 × Fin 18) :=
  c.zip (c.drop 1 ++ [c.getD 0 0])

abbrev cyclesValid (f : Fin 18 → Fin 18)
    (cycles : List (List (Fin 18))) : Prop :=
  ∀ c ∈ cycles, ∀ ij ∈ cycleEdges c, f ij.1 = ij.2

abbrev cyclesCover (cycles : List (List (Fin 18))) : Prop :=
  cycles.flatten.Nodup ∧ cycles.flatten.toFinset = (Finset.univ : Finset (Fin 18))

theorem polygon_cycles_exact :
    cyclesValid R polygons ∧ cyclesCover polygons := by
  decide

theorem side_and_corner_cycles_exact :
    cyclesValid D dualCycles ∧ cyclesCover dualCycles := by
  decide

def isStartPort (i : Fin 18) : Bool :=
  (exampleN2.getD i.val 0 % 24) / 12 == 1

theorem dual_cycles_have_uniform_port_type :
    ∀ c ∈ dualCycles,
      (∀ i ∈ c, isStartPort i = true) ∨
      (∀ i ∈ c, isStartPort i = false) := by
  decide

/-- The D-cycles split into four vertex cycles and four side cycles. -/
def vertexCycles : List (List (Fin 18)) :=
  [[0,1], [3,11], [5,8,9], [13,16]]

def sideCycles : List (List (Fin 18)) :=
  [[2,12,17], [4,10], [6,7], [14,15]]

theorem dual_cycles_split_exact :
    dualCycles.toFinset = (vertexCycles ++ sideCycles).toFinset := by
  decide

/-- For N=2: m=3 polygons, s=4 side cycles and v=4 vertex cycles.
The Euler test concerns s+v, NOT polygonCount+dualCycleCount. -/
theorem euler_counts_at_two :
    polygons.length = 3 ∧
    sideCycles.length = 4 ∧ vertexCycles.length = 4 ∧
    sideCycles.length + vertexCycles.length = 2 * 2 + 4 := by
  decide

end ExamplePortTwo
end Erdos634
