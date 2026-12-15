import EP634.Hinge
import EP634.Finite

namespace EP634.Code
open EP634.Plane
abbrev Key := Fin 3 ⊕ (Fin 3 ⊕ Fin 6)
abbrev Tag := (Fin 3 × Fin 3) × Fin 6 × Fin 3 × Fin 3 × Fin 3 × Bool × Fin 3
abbrev Tri (R : Type) := (R × R) × (R × R) × (R × R)

variable {R : Type} [CommRing R]

def vertex (t : Tri R) (i : Fin 3) := ![t.1,t.2.1,t.2.2] i

def root (x : Key → R) : Tri R := ((0,0),(x (.inl 0),0),(x (.inl 1),x (.inl 2)))

def turn (i : Fin 3) (c a d : R × R) : Tri R := ![(c,a,d),(d,c,a),(a,d,c)] i

def step (x : Key → R) (l : Tag) (t : Tri R) : Tri R :=
  let a := vertex t l.1.1
  let b := vertex t l.1.2
  let P := x (.inr (.inr l.2.1))
  let U := x (.inr (.inr (Fin.castAdd 3 l.2.2.1)))
  let u := x (.inr (.inl l.2.2.1))
  let v := x (.inr (.inl l.2.2.2.1))
  let w := x (.inr (.inl l.2.2.2.2.1))
  let sign := l.2.2.2.2.2.1
  turn l.2.2.2.2.2.2 (hinge a b P U (2*u) 0 sign) a (hinge a b P U (u+v-w) (-2) sign)

def trip (t : Triangle) : Tri ℝ := (t.a,t.b,t.c)

def faces {n : ℕ} (T : Triangle) (ts : Fin n → Triangle) : Option (Fin n) → Tri ℝ
  | none => trip T
  | some i => trip (ts i)

end EP634.Code
