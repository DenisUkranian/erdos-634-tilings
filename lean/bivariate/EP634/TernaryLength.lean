import EP634.TernaryCore

namespace EP634.Code
open EP634.Plane
variable {n : ℕ} {β : Type}
variable {σ : Equiv.Perm (Slot n)} {f : Option (Fin n) → β} {trans : Letter → β → β}
variable {x k vs l w}

theorem Slots.sizes (p : Slots σ f trans x k vs l w) :
    l.length + k = 3*(vs.length+1) ∧ (l.filterMap id).length = vs.length ∧
    w.length = 2*vs.length := by
  induction p with
  | done => simp
  | skip _ _ ih =>
    rw [List.filterMap_cons_none (show id (none : Option Branch) = none from rfl),List.length_cons]
    exact ⟨by omega,ih.2⟩
  | @take _ _ _ _ _ _ _ _ _ a _ _ _ _ _ ih it =>
    rw [List.filterMap_cons_some (show id (some a) = some a from rfl),
        List.filterMap_append]
    simp only [List.length_cons,List.length_append]
    omega

theorem Slots.decode_append (p : Slots σ f trans x k vs l w)
    (st : List β) (u : List (Option Letter)) :
    decodeAux trans (f x) st (w ++ u) = vs.map f ++ decodeAux trans (f x) st u := by
  induction p generalizing st u with
  | done => rfl
  | skip _ _ ih => exact ih st u
  | take _ _ he _ _ ih it =>
    rw [List.cons_append,List.append_assoc,List.cons_append,decodeAux,← he,ih,decodeAux,it]
    simp only [List.map_cons,List.map_append,List.cons_append,List.append_assoc]

theorem Slots.permute (p : Slots σ f trans x k vs l w) (hp : vs.Perm (List.ofFn some)) :
    ∃ e : Equiv.Perm (Fin n),
      ∀ i, (decode trans (f x) w)[i.val]?.getD (f x) = f (some (e i)) := by
  have hdec : decode trans (f x) w = vs.map f := by
    simpa [decode,decodeAux] using p.decode_append [] []
  have hlen := hp.length_eq.trans List.length_ofFn
  have hd := hp.symm.nodup (List.nodup_ofFn.mpr (Option.some_injective _))
  have hi : ∀ i : Fin n, i.val < vs.length := fun i => hlen.symm ▸ i.isLt
  have he (i : Fin n) : ∃ j, vs[i.val]'(hi i) = some j := by
    have hx := hp.subset (List.getElem_mem (hi i))
    obtain ⟨j,hj⟩ := List.mem_ofFn.mp hx
    exact ⟨j,hj.symm⟩
  choose e he using he
  have hinj : Function.Injective e := by
    intro i j hij
    exact Fin.ext (hd.getElem_inj_iff.mp ((he i).trans ((congrArg some hij).trans (he j).symm)))
  let E := Equiv.ofBijective e ⟨hinj,Finite.surjective_of_injective hinj⟩
  refine ⟨E,fun i => ?_⟩
  rw [hdec,List.getElem?_map,List.getElem?_eq_getElem (hi i),he i]
  rfl

end EP634.Code
