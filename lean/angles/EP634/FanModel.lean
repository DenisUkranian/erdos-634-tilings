import EP634.FanFamily

/-! Projective side coordinates for the six angle relations. -/
namespace EP634.Fan

def model {R : Type} [CommRing R] (k : Family) (t : R) : Fin 3 → R :=
  match k with
  | .sixty => ![2*t+1,1-t^2,1+t^2+t]
  | .oneTwenty => ![2*t-1,1-t^2,1+t^2-t]
  | .right => ![2*t,1-t^2,1+t^2]
  | .double => ![1,t^2-1,t]
  | .group => ![t,1-t^2,1]
  | .iso => ![1,1,t]

end EP634.Fan
