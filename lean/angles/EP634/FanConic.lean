import EP634.FanFamily

/-! Relations on side lengths of the six angle families. -/
namespace EP634.Fan

def conic (k : Family) (A B C : ℝ) : Prop :=
  match k with
  | .sixty => C^2 = A^2+B^2-A*B
  | .oneTwenty => C^2 = A^2+B^2+A*B
  | .double => C^2 = A*(A+B)
  | .group => A^2 = C*(C-B)
  | .right => C^2 = A^2+B^2
  | .iso => A = B

end EP634.Fan
