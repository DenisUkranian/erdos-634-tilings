import EP634.SmallBase

/-!
# Correctness of context-dependent tag recovery

The decoder on pairs (triangle, handedness) agrees with the geometry
decoder on the reconstructed tags, including every return to an ancestor.
-/

namespace EP634.Code
open EP634.Plane
variable {n : ℕ}

namespace Small

private theorem fill_length (ms : List Bool) (ts : List Letter) :
    (fill ms ts).length = ms.length := by
  induction ms generalizing ts with
  | nil => rfl
  | cons m ms ih =>
    cases m <;> cases ts <;> simp [fill,ih]

private theorem ofFn_vectorize {γ : Type} {l : List γ} (d : γ) {k : ℕ} (h : l.length = k) :
    List.ofFn (vectorize l d k) = l := by
  apply List.ext_getElem (by rw [List.length_ofFn,h])
  intro i _ hi
  simp [vectorize,List.getElem?_eq_getElem hi]

def pack (l : List (Option Letter)) (n : ℕ) : Ticket n :=
  (vectorize (l.map Option.isSome) false (2*n),vectorize (l.filterMap id) default n)

private theorem preserve {β : Type} (trans : Letter → β → β) (l : List (Option Letter))
    (x : β) (s : List β) (ts : List Letter) (i : ℕ)
    (ht : ∀ j ≤ i, ∀ a, (l.filterMap id)[j]? = some a → ts[j]? = some a) :
    (decodeAux trans x s (fill (l.map Option.isSome) ts))[i]? = (decodeAux trans x s l)[i]? := by
  induction l generalizing x s ts i with
  | nil => rfl
  | cons a l ih =>
    cases a with
    | none =>
      rw [List.filterMap_cons_none (show id (none : Option Letter) = none from rfl)] at ht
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

private theorem pack_read {β : Type} (trans : Letter → β → β) (x : β) (l : List (Option Letter))
    (hl : l.length = 2*n) (i : Fin n) :
    (decode trans x (moves (pack l n)))[i.val]? = (decode trans x l)[i.val]? := by
  unfold moves pack decode
  dsimp only
  rw [ofFn_vectorize false (by rw [List.length_map,hl])]
  apply preserve
  intro j hj a ha
  have hjn := lt_of_le_of_lt hj i.isLt
  rw [List.getElem?_ofFn,dif_pos hjn]
  simp only [vectorize,ha,Option.getD_some]

private theorem emit_length (makeTag : Option Bool → Letter → Tag) (x : Option Bool)
    (s : List (Option Bool)) (l : List (Option Letter)) :
    (emit makeTag x s l).length = l.length := by
  induction l generalizing x s with
  | nil => rfl
  | cons a l ih =>
    cases a with
    | some a => simp [emit,ih]
    | none => cases s <;> simp [emit,ih]

private theorem expand_eq (makeTag : Option Bool → Letter → Tag) (w : Ticket n) :
    List.ofFn (expand makeTag w) = emit makeTag none [] (moves w) := by
  apply ofFn_vectorize
  rw [emit_length,moves,fill_length,List.length_ofFn]

def advance {β : Type} (makeTag : Option Bool → Letter → Tag)
    (trans : Tag → β → β) (a : Letter) (p : β × Option Bool) : β × Option Bool :=
  (trans (makeTag p.2 a) p.1, some a.2.1)

private theorem emit_decode {β : Type} (makeTag : Option Bool → Letter → Tag)
    (trans : Tag → β → β) (p : β × Option Bool) (s : List (β × Option Bool))
    (l : List (Option Letter)) :
    decodeAux trans p.1 (s.map Prod.fst) (emit makeTag p.2 (s.map Prod.snd) l) =
      (decodeAux (advance makeTag trans) p s l).map Prod.fst := by
  induction l generalizing p s with
  | nil => rfl
  | cons a l ih =>
    cases a with
    | some a =>
      simp only [emit,decodeAux,List.map_cons]
      exact congrArg (List.cons (trans (makeTag p.2 a) p.1)) (ih (advance makeTag trans a p) (p :: s))
    | none =>
      cases s with
      | nil => exact ih p []
      | cons q qs => exact ih q qs

theorem read_pair {β : Type} (makeTag : Option Bool → Letter → Tag)
    (trans : Tag → β → β) (p : β × Option Bool) (hp : p.2 = none)
    (l : List (Option Letter)) (hl : l.length = 2*n) (i : Fin n) :
    (decode trans p.1 (List.ofFn (expand makeTag (pack l n))))[i.val]?.getD p.1 =
      ((decode (advance makeTag trans) p l)[i.val]?.getD p).1 := by
  have h := emit_decode makeTag trans p [] (moves (pack l n))
  simp only [hp,List.map_nil] at h
  rw [expand_eq]
  change (decodeAux trans p.1 [] _)[i.val]?.getD p.1 = _
  rw [h,List.getElem?_map]
  change ((decode (advance makeTag trans) p (moves (pack l n)))[i.val]?.map Prod.fst).getD p.1 = _
  rw [pack_read _ _ _ hl i,Option.getD_map]

end Small

open Small in
theorem walk_ticket (σ : Equiv.Perm (Slot n))
    (h : ∀ S : Finset (Option (Fin n)), none ∈ S →
      (∀ i : Slot n, i.1 ∈ S → (σ i).1 ∈ S) → S = Finset.univ)
    (f : Option (Fin n) → Tri ℝ) (flags : Option (Fin n) → Option Bool)
    (hf : flags none = none) (makeTag : Option Bool → Letter → Tag)
    (trans : Tag → Tri ℝ → Tri ℝ)
    (htrans : ∀ i : Slot n, (σ i).1 ≠ none → ∃ t : Letter,
      flags (σ i).1 = some t.2.1 ∧ f (σ i).1 = trans (makeTag (flags i.1) t) (f i.1)) :
    ∃ w : Ticket n, ∃ e : Equiv.Perm (Fin n),
      ∀ i, (decode trans (f none) (List.ofFn (expand makeTag w)))[i.val]?.getD (f none) = f (some (e i)) := by
  let pair := fun j => (f j,flags j)
  have hpair (i : Slot n) (hne : (σ i).1 ≠ none) :
      ∃ t : Letter, pair (σ i).1 = advance makeTag trans t (pair i.1) := by
    obtain ⟨t,ht,hg⟩ := htrans i hne
    exact ⟨t,Prod.ext hg ht⟩
  obtain ⟨l,hl,e,he⟩ := walk_all σ h pair (advance makeTag trans) hpair
  refine ⟨Small.pack l n,e,fun i => ?_⟩
  exact (read_pair makeTag trans (pair none) hf l hl i).trans (congrArg Prod.fst (he i))

theorem ticket_packed_ratio (n : ℕ) :
    243^n * Fintype.card (Ticket n) = Fintype.card (Packed n) := by
  rw [card_ticket,card_packed,← mul_pow]
  rfl

theorem ticket_savings {n : ℕ} (hn : 0 < n) :
    531562^n * Fintype.card (Ticket n) < Fintype.card (Word n) := by
  have hc : Fintype.card (Word n) = 76545001 ^ n := by
    simp only [Word,Tag,Fintype.card_fun,Fintype.card_fin,Fintype.card_option,
      Fintype.card_prod,Fintype.card_bool]
    rw [pow_mul]
    rfl
  rw [card_ticket,hc,← mul_pow]
  exact Nat.pow_lt_pow_left (by decide) (by omega)

end EP634.Code
