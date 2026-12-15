import EP634.Packed

/-!
# A four-field traversal letter

A forward move records a slot of the parent, the handedness of the child,
a slot of the child and a sign. A stack remembers the handedness of each
ancestor so the corresponding full geometric tag can be reconstructed.
-/

namespace EP634.Code
abbrev Letter := Fin 3 × Bool × Fin 3 × Bool
abbrev Ticket (n : ℕ) := (Fin (2*n) → Bool) × (Fin n → Letter)

theorem card_ticket (n : ℕ) : Fintype.card (Ticket n) = 144 ^ n := by
  simp only [Ticket,Letter,Fintype.card_prod,Fintype.card_fun,Fintype.card_fin,Fintype.card_bool]
  rw [pow_mul,← mul_pow]
  rfl

namespace Small

def fill : List Bool → List Letter → List (Option Letter)
  | [],_ => []
  | false :: ms,ts => none :: fill ms ts
  | true :: ms,[] => none :: fill ms []
  | true :: ms,t :: ts => some t :: fill ms ts

def emit (makeTag : Option Bool → Letter → Tag) (x : Option Bool)
    (stack : List (Option Bool)) : List (Option Letter) → List (Option Tag)
  | [] => []
  | some a :: l => some (makeTag x a) :: emit makeTag (some a.2.1) (x :: stack) l
  | none :: l =>
    match stack with
    | [] => none :: emit makeTag x [] l
    | y :: ys => none :: emit makeTag y ys l

def vectorize {γ : Type} (l : List γ) (d : γ) (k : ℕ) : Fin k → γ :=
  fun i => l[i.val]?.getD d

def moves {n : ℕ} (t : Ticket n) : List (Option Letter) :=
  fill (List.ofFn t.1) (List.ofFn t.2)

end Small

def expand {n : ℕ} (makeTag : Option Bool → Letter → Tag) (t : Ticket n) : Word n :=
  Small.vectorize (Small.emit makeTag none [] (Small.moves t)) none (2*n)

end EP634.Code
