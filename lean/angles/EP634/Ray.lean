import EP634.Plane
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-! Interior angles via the cosine rule and a directed line potential. -/
noncomputable section
open scoped Classical
namespace EP634.Plane.Ray
open Real

def θ (a b c : Point) : ℝ :=
  Real.arccos ((dist2 c a + dist2 a b - dist2 b c) /
    (2 * Real.sqrt (dist2 c a) * Real.sqrt (dist2 a b)))

def upper (x : Point) : Prop := 0 < x.2 ∨ x.2 = 0 ∧ x.1 < 0

def z (x : Point) : ℂ := ⟨x.1,x.2⟩

def A (x : Point) : ℝ := Complex.arg (if upper x then z x else -(z x))

end EP634.Plane.Ray
end
