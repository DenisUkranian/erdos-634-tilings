import EP634.Alphabet
import EP634.WalkBase
import EP634.Slim

namespace EP634.Code
open EP634.Plane
variable {n : ℕ} {R : Type} [CommRing R]

abbrev Word (n : ℕ) := Fin (2*n) → Option Tag
def flatten (t : Tri R) : Fin 6 → R := ![t.1.1,t.1.2,t.2.1.1,t.2.1.2,t.2.2.1,t.2.2.2]

def recover (l : List (Option Tag)) (x : Key → R) (i : Fin n) : Tri R :=
  ((decode (step x) (root x) l)[i.val]?).getD (root x)

def raw (l : List (Option Tag)) (x : Key → R) : Slim.Key n → R
  | .inl i => x (.inl i)
  | .inr (i,j) => flatten (recover l x i) j

theorem raw_root (l : List (Option Tag)) (x : Key → R) (i : Fin 3) :
    raw (n := n) l x (.inl i) = x (.inl i) := rfl

theorem raw_tile (l : List (Option Tag)) (x : Key → R) (i : Fin n) (j : Fin 6) :
    raw l x (.inr (i,j)) = flatten (recover l x i) j := rfl

noncomputable def poly (w : Word n) : MvPolynomial Key ℤ :=
  MvPolynomial.bind₁ (raw (List.ofFn w) (MvPolynomial.X : Key → MvPolynomial Key ℤ))
    (Slim.slimPoly n)

end EP634.Code
