import EP634.WalkBase

/-!
# A traversal word of length exactly twice the number of tiles

Each time a new tile can be reached from an already visited vertex, insert
a one-edge excursion at that vertex in the existing rooted traversal.
A blank restores the parent after each excursion. Distinct vertices are
kept separate throughout, even if their decoded labels coincide.
-/

namespace EP634.Plane
variable {α β V : Type}

private inductive Tour (f : V → β) (trans : α → β → β) :
    V → List V → List (Option α) → Prop
  | nil (x) : Tour f trans x [] []
  | step {x y : V} {a : α} {children rest : List V} {s t : List (Option α)}
      (he : f y = trans a (f x))
      (sub : Tour f trans y children s) (tail : Tour f trans x rest t) :
      Tour f trans x (y :: (children ++ rest)) (some a :: (s ++ none :: t))

namespace Tour
variable {f : V → β} {trans : α → β → β}
variable {v x y : V} {vs : List V} {w : List (Option α)}

private theorem len (p : Tour f trans v vs w) : w.length = 2 * vs.length := by
  induction p with
  | nil => rfl
  | step _ _ _ ih it =>
    simp only [List.length_cons,List.length_append]
    omega

private theorem read (p : Tour f trans v vs w) (st : List β) (u : List (Option α)) :
    decodeAux trans (f v) st (w ++ u) = vs.map f ++ decodeAux trans (f v) st u := by
  induction p generalizing st u with
  | nil => rfl
  | step he _ _ ih it =>
    rw [List.cons_append,List.append_assoc,List.cons_append,decodeAux,← he,ih,decodeAux,it]
    simp only [List.map_cons,List.map_append,List.cons_append,List.append_assoc]

private theorem add_at (p : Tour f trans v vs w) (hx : x ∈ v :: vs)
    (a : α) (ha : f y = trans a (f x)) :
    ∃ vs' w', Tour f trans v vs' w' ∧ vs'.Perm (y :: vs) := by
  induction p with
  | nil z =>
    have h : x = z := by simpa using hx
    subst z
    exact ⟨_,_,.step ha (.nil _) (.nil _),List.Perm.refl _⟩
  | @step z c b ch rest s t he sub tail ih it =>
    rcases List.mem_cons.mp hx with h | h
    · subst z
      exact ⟨_,_,.step ha (.nil _) (.step he sub tail),List.Perm.refl _⟩
    rw [← List.cons_append,List.mem_append] at h
    rcases h with h | h
    · obtain ⟨ch',s',sub',hp⟩ := ih h
      refine ⟨_,_,.step he sub' tail,?_⟩
      exact ((hp.append_right rest).cons c).trans (List.Perm.swap _ _ _)
    · obtain ⟨rest',t',tail',hp⟩ := it (List.mem_cons_of_mem _ h)
      refine ⟨_,_,.step he sub tail',?_⟩
      exact (((hp.append_left ch).trans List.perm_middle).cons c).trans (List.Perm.swap _ _ _)

end Tour

variable {n : ℕ}
private theorem walk_details (σ : Equiv.Perm (Slot n))
    (h : ∀ S : Finset (Option (Fin n)), none ∈ S →
      (∀ i : Slot n, i.1 ∈ S → (σ i).1 ∈ S) → S = Finset.univ)
    (f : Option (Fin n) → β) (trans : α → β → β)
    (htrans : ∀ i : Slot n, (σ i).1 ≠ none → ∃ t : α, f (σ i).1 = trans t (f i.1)) :
    ∃ l : List (Option α), l.length = 2*n ∧
      ∃ vs : List (Option (Fin n)), vs.Perm (List.ofFn some) ∧ decode trans (f none) l = vs.map f := by
  have build (k : ℕ) (hk : k ≤ n) : ∃ vs w, Tour f trans none vs w ∧
      (none :: vs).Nodup ∧ vs.length = k := by
    induction k with
    | zero => exact ⟨[],[],.nil _,by simp,rfl⟩
    | succ k ih =>
      obtain ⟨vs,w,p,hd,hlen⟩ := ih (by omega)
      let S := (none :: vs).toFinset
      have hroot : (none : Option (Fin n)) ∈ S := by simp [S]
      have hne : S ≠ Finset.univ := by
        intro he
        have hc := List.toFinset_card_of_nodup hd
        change S.card = _ at hc
        rw [he,Finset.card_univ,Fintype.card_option,Fintype.card_fin,List.length_cons,hlen] at hc
        omega
      have hex : ∃ i : Slot n, i.1 ∈ S ∧ (σ i).1 ∉ S := by
        by_contra! hn
        exact hne (h S hroot hn)
      obtain ⟨i,hi,hnew⟩ := hex
      obtain ⟨a,ha⟩ := htrans i (by intro he; exact hnew (he.symm ▸ hroot))
      obtain ⟨vs',w',p',hp⟩ := p.add_at (List.mem_toFinset.mp hi) a ha
      refine ⟨vs',w',p',?_,?_⟩
      · have hnd : ((σ i).1 :: none :: vs).Nodup :=
          List.nodup_cons.mpr ⟨fun e => hnew (List.mem_toFinset.mpr e),hd⟩
        exact ((hp.cons none).trans (List.Perm.swap _ _ _)).symm.nodup hnd
      · rw [hp.length_eq,List.length_cons,hlen]
  obtain ⟨vs,w,p,hd,hlen⟩ := build n le_rfl
  refine ⟨w,p.len.trans (by rw [hlen]),vs,?_,?_⟩
  · apply (List.perm_ext_iff_of_nodup (List.nodup_cons.mp hd).2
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
  · simpa [decode,decodeAux] using p.read [] []

theorem walk_perm (σ : Equiv.Perm (Slot n))
    (h : ∀ S : Finset (Option (Fin n)), none ∈ S →
      (∀ i : Slot n, i.1 ∈ S → (σ i).1 ∈ S) → S = Finset.univ)
    (f : Option (Fin n) → β) (trans : α → β → β)
    (htrans : ∀ i : Slot n, (σ i).1 ≠ none → ∃ t : α, f (σ i).1 = trans t (f i.1)) :
    ∃ l : List (Option α), l.length = 2*n ∧
      (decode trans (f none) l).Perm (List.ofFn (fun j : Fin n => f (some j))) := by
  obtain ⟨l,hl,vs,hp,hdec⟩ := walk_details σ h f trans htrans
  refine ⟨l,hl,?_⟩
  rw [hdec]
  simpa only [List.map_ofFn,Function.comp_def] using hp.map f

theorem walk_all (σ : Equiv.Perm (Slot n))
    (h : ∀ S : Finset (Option (Fin n)), none ∈ S →
      (∀ i : Slot n, i.1 ∈ S → (σ i).1 ∈ S) → S = Finset.univ)
    (f : Option (Fin n) → β) (trans : α → β → β)
    (htrans : ∀ i : Slot n, (σ i).1 ≠ none → ∃ t : α, f (σ i).1 = trans t (f i.1)) :
    ∃ l : List (Option α), l.length = 2*n ∧ ∃ e : Equiv.Perm (Fin n),
      ∀ i, (decode trans (f none) l)[i.val]?.getD (f none) = f (some (e i)) := by
  obtain ⟨l,hl,vs,hp,hdec⟩ := walk_details σ h f trans htrans
  have hlen := hp.length_eq.trans List.length_ofFn
  have hd := hp.symm.nodup (List.nodup_ofFn.mpr (Option.some_injective _))
  have hi (i : Fin n) : i.val < vs.length := hlen.symm ▸ i.isLt
  have he (i : Fin n) : ∃ j, vs[i.val]'(hi i) = some j := by
    have hx := hp.subset (List.getElem_mem (hi i))
    obtain ⟨j,hj⟩ := List.mem_ofFn.mp hx
    exact ⟨j,hj.symm⟩
  choose e he using he
  have hinj : Function.Injective e := by
    intro i j hij
    exact Fin.ext (hd.getElem_inj_iff.mp ((he i).trans ((congrArg some hij).trans (he j).symm)))
  let E := Equiv.ofBijective e ⟨hinj,Finite.surjective_of_injective hinj⟩
  refine ⟨l,hl,E,fun i => ?_⟩
  rw [hdec,List.getElem?_map,List.getElem?_eq_getElem (hi i),he i]
  rfl

end EP634.Plane
