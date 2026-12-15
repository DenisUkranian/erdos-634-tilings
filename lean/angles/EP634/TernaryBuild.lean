import EP634.TernaryCore

/-!
# A spanning traversal with three ordered slots per face

Start at the outer face. For any proper set of visited faces there
is a matched edge leaving the set. Its slot must still be blank in
the traversal, so it can be filled without rearranging the other slots.
-/

namespace EP634.Code
open EP634.Plane
variable {n : ℕ}
namespace TBuild

private theorem exit_slot (σ : Equiv.Perm (Slot n))
    (h : ∀ S : Finset (Option (Fin n)), none ∈ S →
      (∀ i : Slot n, i.1 ∈ S → (σ i).1 ∈ S) → S = Finset.univ)
    (vs : List (Option (Fin n))) (hd : (none :: vs).Nodup) (hl : vs.length < n) :
    ∃ i : Slot n, i.1 ∈ none :: vs ∧ (σ i).1 ∉ none :: vs := by
  let S := (none :: vs).toFinset
  have hroot : (none : Option (Fin n)) ∈ S := by simp [S]
  have hne : S ≠ Finset.univ := by
    intro he
    have hc := List.toFinset_card_of_nodup hd
    change S.card = _ at hc
    rw [he,Finset.card_univ,Fintype.card_option,Fintype.card_fin,List.length_cons] at hc
    omega
  by_contra! hn
  exact hne (h S hroot fun i hi => List.mem_toFinset.mpr (hn i (List.mem_toFinset.mp hi)))

private theorem visited_all {vs : List (Option (Fin n))} (hd : (none :: vs).Nodup)
    (hlen : vs.length = n) : vs.Perm (List.ofFn some) := by
  apply (List.perm_ext_iff_of_nodup (List.nodup_cons.mp hd).2
    (List.nodup_ofFn.mpr (Option.some_injective _))).mpr
  have hall : (none :: vs).toFinset = Finset.univ := by
    apply Finset.eq_univ_of_card
    rw [List.toFinset_card_of_nodup hd,List.length_cons,hlen,Fintype.card_option,Fintype.card_fin]
  intro j
  cases j with
  | none => simp [List.mem_ofFn,(List.nodup_cons.mp hd).1]
  | some i =>
    have hi : some i ∈ (none :: vs).toFinset := hall.symm ▸ Finset.mem_univ _
    simp only [List.mem_toFinset,List.mem_cons,reduceCtorEq,false_or] at hi
    simp [hi,List.mem_ofFn]

variable {β : Type} {σ : Equiv.Perm (Slot n)} {f : Option (Fin n) → β}
  {trans : Letter → β → β}

private theorem empty_slots (x : Option (Fin n)) :
    Slots σ f trans x 0 [] [none,none,none] [] :=
  .skip (by decide) (.skip (by decide) (.skip (by decide) (.done x)))

private theorem advance {i : Slot n} {x : Option (Fin n)} {k : ℕ}
    {vs : List (Option (Fin n))} {hk : k < 3}
    (h : (i.1 = x ∧ k ≤ i.2.val) ∨ i.1 ∈ vs) (hne : i ≠ (x,⟨k,hk⟩)) :
    (i.1 = x ∧ k+1 ≤ i.2.val) ∨ i.1 ∈ vs := by
  rcases h with ⟨hx,hk'⟩|hm
  · have hdiff : i.2.val ≠ k := fun he => hne (Prod.ext hx (Fin.ext he))
    exact .inl ⟨hx, by omega⟩
  · exact .inr hm

private theorem add_at {x : Option (Fin n)} {k : ℕ} {vs l w}
    (p : Slots σ f trans x k vs l w) (i : Slot n) (a : Branch)
    (ha : f (σ i).1 = trans (i.2,a) (f i.1))
    (hx : (i.1 = x ∧ k ≤ i.2.val) ∨ i.1 ∈ vs) (hn : (σ i).1 ∉ vs) :
    ∃ vs' l' w', Slots σ f trans x k vs' l' w' ∧ vs'.Perm ((σ i).1 :: vs) := by
  induction p with
  | done x =>
    rcases hx with ⟨_,h⟩ | hm
    · exact (Nat.not_le.mpr i.2.isLt h).elim
    · exact (List.not_mem_nil hm).elim
  | @skip x k vs l w hk tail ih =>
    by_cases he : i = (x,⟨k,hk⟩)
    · subst i
      exact ⟨_,_,_,.take hk rfl ha (empty_slots _) tail,List.Perm.refl _⟩
    · obtain ⟨vs',l',w',p',hp⟩ := ih (advance hx he) hn
      exact ⟨_,_,_,.skip hk p',hp⟩
  | @take x y k ch rest s t u v b hk hy he sub tail ih it =>
    have hne : i ≠ (x,⟨k,hk⟩) := by
      intro h
      apply hn
      rw [h,hy]
      exact List.mem_cons_self
    simp only [List.mem_cons,List.mem_append,not_or] at hn
    by_cases hchild : i.1 ∈ y :: ch
    · have hc : (i.1 = y ∧ 0 ≤ i.2.val) ∨ i.1 ∈ ch := by simpa using hchild
      obtain ⟨ch',s',u',sub',hp⟩ := ih hc hn.2.1
      refine ⟨_,_,_,.take hk hy he sub' tail,?_⟩
      exact ((hp.append_right rest).cons y).trans (List.Perm.swap _ _ _)
    · rw [← List.cons_append,List.mem_append] at hx
      have ht := advance (hx.imp_right (fun hm => hm.resolve_left hchild)) hne
      obtain ⟨rest',t',v',tail',hp⟩ := it ht hn.2.2
      refine ⟨_,_,_,.take hk hy he sub tail',?_⟩
      exact (((hp.append_left ch).trans List.perm_middle).cons y).trans (List.Perm.swap _ _ _)

end TBuild

open TBuild in
theorem slots_build {β : Type} (σ : Equiv.Perm (Slot n))
    (h : ∀ S : Finset (Option (Fin n)), none ∈ S →
      (∀ i : Slot n, i.1 ∈ S → (σ i).1 ∈ S) → S = Finset.univ)
    (f : Option (Fin n) → β) (trans : Letter → β → β)
    (htrans : ∀ i : Slot n, (σ i).1 ≠ none → ∃ a : Branch,
      f (σ i).1 = trans (i.2,a) (f i.1)) :
    ∃ vs l w, Slots σ f trans none 0 vs l w ∧ vs.Perm (List.ofFn some) := by
  have build (k : ℕ) (hk : k ≤ n) :
      ∃ vs l w, Slots σ f trans none 0 vs l w ∧ (none :: vs).Nodup ∧ vs.length = k := by
    induction k with
    | zero => exact ⟨_,_,_,empty_slots _,by simp,rfl⟩
    | succ k ih =>
      obtain ⟨vs,l,w,p,hd,hlen⟩ := ih (by omega)
      obtain ⟨i,hi,hnew⟩ := exit_slot σ h vs hd (by omega)
      have hn := mt List.mem_cons.mpr hnew
      obtain ⟨a,ha⟩ := htrans i (fun he => hn (.inl he))
      obtain ⟨vs',l',w',p',hp⟩ :=
        add_at p i a ha (by simpa using hi) (fun hmem => hn (.inr hmem))
      refine ⟨vs',l',w',p',?_,?_⟩
      · have hnd : ((σ i).1 :: none :: vs).Nodup := List.nodup_cons.mpr ⟨hnew,hd⟩
        exact ((hp.cons none).trans (List.Perm.swap _ _ _)).symm.nodup hnd
      · rw [hp.length_eq,List.length_cons,hlen]
  obtain ⟨vs,l,w,p,hd,hlen⟩ := build n le_rfl
  exact ⟨vs,l,w,p,visited_all hd hlen⟩

end EP634.Code
