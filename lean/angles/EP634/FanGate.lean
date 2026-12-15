import EP634.FanTable

/-! One boundary row gives a univariate equation of degree at most six. -/
noncomputable section
namespace EP634.Fan
open Polynomial

def gate (n : ℕ) (k : Kind) (m : Fin 3 → ℕ) : ℤ[X] :=
  let v := model (family k) (X:ℤ[X])
  let z := gh k (X:ℤ[X])
  z.2 * (∑ j,(m j:ℤ[X])*v j)^2 - (n:ℤ[X])*z.1

end EP634.Fan
end
