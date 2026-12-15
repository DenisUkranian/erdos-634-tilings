import EP634.FanModel
namespace EP634.Fan

inductive Kind where
  | e60 | e120 | f1 | i120 | f2 | f3 | f4 | w | beta | theta | alpha | other | dbl | fold
deriving DecidableEq, Repr, Fintype

def family (k : Kind) : Family := match k with
  | .e60 => .sixty
  | .e120 | .f1 | .i120 | .f2 | .f3 | .f4 => .oneTwenty
  | .w | .beta | .theta | .alpha | .other => .group
  | .dbl => .double
  | .fold => .right

def target (k : Kind) (a b c : ℝ) : Fin 3 → ℝ := match k with
  | .e60 => ![c,c,c]
  | .e120 => ![a+b,a+b,a+b]
  | .f1 => ![2*a+b,b,a+b]
  | .i120 => ![3*a+b,b,b]
  | .f2 => ![2*a,2*b,a+b]
  | .f3 => ![3*a,b,2*b]
  | .f4 => ![2*a,b,a+2*b]
  | .w => ![a+b,b,2*a]
  | .beta => ![b,b,3*a]
  | .theta => ![a+b,a+b,a]
  | .alpha => ![a,a,a+2*b]
  | .other => ![2*a,a,2*b]
  | .dbl => ![a,a,a+b]
  | .fold => ![a,a,2*b]

def gh {R : Type} [CommRing R] (k : Kind) (t : R) : R × R :=
  let u := 2*t-1
  let v := 1-t^2
  let d := 2*u+v
  let e := 2*v+u
  match k with
  | .e60 => ((2*t+1)*v,1)
  | .e120 => (u*v,1)
  | .f1 => (u*(u+v),1)
  | .i120 => (u*d,1)
  | .f2 => (u^2*e,d)
  | .f3 => (3*u^2*(u+v),d)
  | .f4 => (u^2*e,u+v)
  | .w => (1,2-t^2)
  | .beta => (1,3-t^2)
  | .theta => (v,1)
  | .alpha => (v,2-t^2)
  | .other => (2-t^2,3-t^2)
  | .dbl => (t^2-1,1)
  | .fold => ((1+t^2)^2,2)

end EP634.Fan
