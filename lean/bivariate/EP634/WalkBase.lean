import EP634.Finite

/-!
# Decoding a traversal

A letter moves to a child, records its label and remembers the parent.
A blank returns to the most recent parent without recording it again.
An unmatched blank at the root leaves the state unchanged.
-/

namespace EP634.Plane
variable {α β : Type}

def decodeAux (trans : α → β → β) (x : β) (stack : List β) : List (Option α) → List β
  | [] => []
  | some a :: l => trans a x :: decodeAux trans (trans a x) (x :: stack) l
  | none :: l =>
    match stack with
    | [] => decodeAux trans x [] l
    | y :: ys => decodeAux trans y ys l

def decode (trans : α → β → β) (x : β) (l : List (Option α)) : List β :=
  decodeAux trans x [] l

theorem decodeAux_length_le (trans : α → β → β) (x : β) (stack : List β) (l : List (Option α)) :
    (decodeAux trans x stack l).length ≤ l.length := by
  induction l generalizing x stack with
  | nil => simp [decodeAux]
  | cons a l ih =>
    cases a with
    | none =>
      cases stack <;> simp only [decodeAux,List.length_cons] <;> exact Nat.le_succ_of_le (ih _ _)
    | some a =>
      simp only [decodeAux,List.length_cons]
      exact Nat.succ_le_succ (ih _ _)

theorem decode_length_le (trans : α → β → β) (x : β) (l : List (Option α)) :
    (decode trans x l).length ≤ l.length := decodeAux_length_le trans x [] l

end EP634.Plane
