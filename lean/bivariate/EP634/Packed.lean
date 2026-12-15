import EP634.Raw
import EP634.Walk

/-!
# Separating the traversal shape from its labels

The shape uses two bits per tile. Only the first n discoveries are read
by the polynomial, so n labels suffice even for a malformed traversal.
This reduces the finite family to 34992^n words before any further tests.
-/

namespace EP634.Code
open EP634.Plane
variable {n : ℕ}

abbrev Packed (n : ℕ) := (Fin (2*n) → Bool) × (Fin n → Tag)

theorem card_packed (n : ℕ) : Fintype.card (Packed n) = 34992 ^ n := by
  simp only [Packed,Tag,Fintype.card_prod,Fintype.card_fun,Fintype.card_fin,Fintype.card_bool]
  rw [pow_mul,← mul_pow]
  rfl

private def fill : List Bool → List Tag → List (Option Tag)
  | [],_ => []
  | false :: ms,ts => none :: fill ms ts
  | true :: ms,[] => none :: fill ms []
  | true :: ms,t :: ts => some t :: fill ms ts

private theorem fill_length (ms : List Bool) (ts : List Tag) :
    (fill ms ts).length = ms.length := by
  induction ms generalizing ts with
  | nil => rfl
  | cons m ms ih =>
    cases m <;> cases ts <;> simp [fill,ih]

private def vectorize {γ : Type} (l : List γ) (d : γ) (k : ℕ) : Fin k → γ :=
  fun i => l[i.val]?.getD d

private theorem ofFn_vectorize {γ : Type} {l : List γ} (d : γ) {k : ℕ} (h : l.length = k) :
    List.ofFn (vectorize l d k) = l := by
  apply List.ext_getElem (by rw [List.length_ofFn,h])
  intro i _ hi
  simp [vectorize,List.getElem?_eq_getElem hi]

def unpack (p : Packed n) : Word n :=
  vectorize (fill (List.ofFn p.1) (List.ofFn p.2)) none (2*n)

private def pack (l : List (Option Tag)) (n : ℕ) : Packed n :=
  (vectorize (l.map Option.isSome) false (2*n),vectorize (l.filterMap id) default n)

private theorem preserve {β : Type} (trans : Tag → β → β) (l : List (Option Tag))
    (x : β) (s : List β) (ts : List Tag) (i : ℕ)
    (ht : ∀ j ≤ i, ∀ a, (l.filterMap id)[j]? = some a → ts[j]? = some a) :
    (decodeAux trans x s (fill (l.map Option.isSome) ts))[i]? = (decodeAux trans x s l)[i]? := by
  induction l generalizing x s ts i with
  | nil => rfl
  | cons a l ih =>
    cases a with
    | none =>
      rw [List.filterMap_cons_none (show id (none : Option Tag) = none from rfl)] at ht
      cases s <;> simp only [List.map_cons,Option.isSome_none,fill,decodeAux] <;> exact ih _ _ _ _ ht
    | some a =>
      rw [List.filterMap_cons_some (show id (some a) = some a from rfl)] at ht
      have h0 := ht 0 (Nat.zero_le _) a rfl
      cases ts with
      | nil => simp at h0
      | cons b ts =>
        simp only [List.getElem?_cons_zero,Option.some.injEq] at h0
        subst b
        cases i with
        | zero => rfl
        | succ i =>
          simp only [List.map_cons,Option.isSome_some,fill,decodeAux,List.getElem?_cons_succ]
          apply ih
          exact fun j hj a ha => ht (j+1) (Nat.succ_le_succ hj) a ha

private theorem pack_read {β : Type} (trans : Tag → β → β) (x : β) (l : List (Option Tag))
    (hl : l.length = 2*n) (i : Fin n) :
    (decode trans x (List.ofFn (unpack (pack l n))))[i.val]? = (decode trans x l)[i.val]? := by
  unfold unpack pack decode
  dsimp only
  rw [ofFn_vectorize none (by rw [fill_length,List.length_ofFn]),
      ofFn_vectorize false (by rw [List.length_map,hl])]
  apply preserve
  intro j hj a ha
  have hjn := lt_of_le_of_lt hj i.isLt
  rw [List.getElem?_ofFn,dif_pos hjn]
  simp only [vectorize,ha,Option.getD_some]

theorem exists_packed (w : Word n) : ∃ p : Packed n, poly (unpack p) = poly w := by
  refine ⟨pack (List.ofFn w) n,?_⟩
  unfold poly
  congr 2
  funext k
  rcases k with i | ⟨i,j⟩
  · rfl
  · simp only [raw_tile,recover,pack_read _ _ (List.ofFn w) List.length_ofFn i]

theorem walk_packed {β : Type} (σ : Equiv.Perm (Slot n))
    (h : ∀ S : Finset (Option (Fin n)), none ∈ S →
      (∀ i : Slot n, i.1 ∈ S → (σ i).1 ∈ S) → S = Finset.univ)
    (f : Option (Fin n) → β) (trans : Tag → β → β)
    (htrans : ∀ i : Slot n, (σ i).1 ≠ none → ∃ t : Tag, f (σ i).1 = trans t (f i.1)) :
    ∃ w : Packed n, ∃ e : Equiv.Perm (Fin n),
      ∀ i, (decode trans (f none) (List.ofFn (unpack w)))[i.val]?.getD (f none) = f (some (e i)) := by
  obtain ⟨l,hl,e,he⟩ := walk_all σ h f trans htrans
  refine ⟨pack l n,e,fun i => ?_⟩
  rw [pack_read _ _ _ hl i,he]

end EP634.Code
