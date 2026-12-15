import EP634.InventoryBase

/-! Angle relations determined by the inventory of the three outside corners. -/
namespace EP634.Fan

inductive Family where
  | sixty
  | oneTwenty
  | double
  | group
  | right
  | iso
deriving DecidableEq, Repr

def relation (k : Family) (a b c : ℝ) : Prop :=
  match k with
  | .sixty => 3*c = Real.pi
  | .oneTwenty => 3*(a+b) = Real.pi
  | .double => 3*a+b = Real.pi
  | .group => 3*a+2*b = Real.pi
  | .right => 2*(a+b) = Real.pi
  | .iso => a=b

end EP634.Fan
