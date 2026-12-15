import EP634.ShapeTables

noncomputable section
namespace EP634.Structure
open Heron Code

def rescale (w : Shape) : Shape :=
  fun i => Real.sqrt (Real.sqrt (16 / H w)) * w i

def admissible (n : ℕ) (z : Shape × Shape) : Prop :=
  ∃ p : Plan n, ∃ s : Bool, DecodedShape n z.1 z.2 p (shapeR z.1 z.2 s)

end EP634.Structure
end
