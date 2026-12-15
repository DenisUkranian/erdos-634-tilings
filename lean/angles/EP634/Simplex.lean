import Mathlib.Tactic
import Mathlib.Data.Sym.Card

namespace EP634.Box
variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem simplex_count (s : Finset (ι →₀ ℕ)) (b : ℕ) (hs : ∀ e ∈ s, (∑ i, e i) ≤ b) :
    s.card ≤ (Fintype.card ι + b).choose (Fintype.card ι) := by
  let f : s → Sym (Option ι) b := fun e =>
    Sym.mk (e.val.toMultiset.map some + Multiset.replicate (b - ∑ i, e.val i) none) (by
      rw [Multiset.card_add,Multiset.card_map,Multiset.card_replicate,Finsupp.card_toMultiset,
        Finsupp.sum_fintype _ _ (fun _ => rfl)]
      exact Nat.add_sub_of_le (hs _ e.property))
  have count (e : s) (i : ι) : Multiset.count (some i) (f e : Multiset (Option ι)) = e.val i := by
    dsimp only [f]
    rw [Sym.coe_mk,Multiset.count_add,Multiset.count_map_eq_count' _ _ (Option.some_injective ι),
      Finsupp.count_toMultiset,Multiset.count_replicate]
    simp
  have hf : Function.Injective f := by
    intro e e' h
    refine Subtype.ext (Finsupp.ext fun i => ?_)
    rw [← count e i,h,count]
  have h := Fintype.card_le_of_injective f hf
  rw [Fintype.card_coe,Sym.card_sym_eq_choose,Fintype.card_option,
    show Fintype.card ι + 1 + b - 1 = Fintype.card ι + b by omega,← Nat.choose_symm_add] at h
  exact h

end EP634.Box
