import EP634.TernaryCore

/-!
# Reading an ordered ternary traversal

An empty slot consumes one symbol. An occupied slot consumes one
symbol, records the current index and pushes a return address.
Finishing the three slots pops an address without consuming input.
-/
namespace EP634.Code
open EP634.Plane

private def readAux (k : ℕ) (stack : List ℕ) (l : List (Option Branch)) :
    List (Option Letter) :=
  if hk : k < 3 then
    match l with
    | [] => []
    | none :: rest => readAux (k+1) stack rest
    | some a :: rest => some (⟨k,hk⟩,a) :: readAux 0 ((k+1) :: stack) rest
  else
    match stack with
    | [] => []
    | j :: js => none :: readAux j js l
termination_by (l.length, stack.length)

def unroll (l : List (Option Branch)) : List (Option Letter) :=
  readAux 0 [] l

variable {n : ℕ} {β : Type} {σ : Equiv.Perm (Slot n)}
  {f : Option (Fin n) → β} {trans : Letter → β → β} {x k vs l w}

private theorem read_slot_block (h : Slots σ f trans x k vs l w)
    (stack : List ℕ) (rest : List (Option Branch)) :
    readAux k stack (l ++ rest) = w ++ readAux 3 stack rest := by
  induction h generalizing stack rest with
  | done => rfl
  | skip hk _ ih =>
    rw [List.cons_append,readAux.eq_def,dif_pos hk]
    exact ih stack rest
  | take hk _ _ _ _ ihsub ihtail =>
    rw [List.cons_append,List.append_assoc,readAux.eq_def,dif_pos hk]
    simp only [ihsub,List.cons_append,List.append_assoc]
    rw [readAux.eq_def,dif_neg (by decide : ¬ 3 < 3)]
    simp only [ihtail]

theorem unroll_eq (h : Slots σ f trans x 0 vs l w) : unroll l = w := by
  have he := read_slot_block h [] []
  have hb : readAux 3 [] [] = [] := by rw [readAux.eq_def,dif_neg (by decide : ¬ 3 < 3)]
  simpa only [unroll,hb,List.append_nil] using he

end EP634.Code
