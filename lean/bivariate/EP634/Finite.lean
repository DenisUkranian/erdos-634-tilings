import EP634.Plane

/-!
Equality of all endpoint evaluations is equivalent to a single matching
permutation even when several line-endpoint pairs coincide.
-/
noncomputable section
open scoped Classical
namespace EP634.Plane

abbrev Slot (n : ℕ) := Option (Fin n) × Fin 3

variable {n : ℕ}

def src (T : Triangle) (tiles : Fin n → Triangle) (i : Slot n) : Point :=
  match i.1 with
  | none => ![T.a,T.c,T.b] i.2
  | some j => ![(tiles j).a,(tiles j).b,(tiles j).c] i.2

def dst (T : Triangle) (tiles : Fin n → Triangle) (i : Slot n) : Point :=
  match i.1 with
  | none => ![T.c,T.b,T.a] i.2
  | some j => ![(tiles j).b,(tiles j).c,(tiles j).a] i.2

theorem fibers_iff_perm {α β : Type} [Fintype α] (f g : α → β) :
    (∀ H : β → ℤ, ∑ i, H (f i) = ∑ i, H (g i)) ↔
    ∃ σ : Equiv.Perm α, ∀ i, f i = g (σ i) := by
  constructor
  · intro h
    have hc (y : β) : Fintype.card {i // f i = y} = Fintype.card {i // g i = y} := by
      have he := h (fun x => if x = y then 1 else 0)
      rw [Fintype.card_subtype,Fintype.card_subtype]
      simp only [← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul,mul_one] at he
      exact_mod_cast he
    let e := fun y => Fintype.equivOfCardEq (hc y)
    refine ⟨(Equiv.sigmaFiberEquiv f).symm.trans
      ((Equiv.sigmaCongrRight e).trans (Equiv.sigmaFiberEquiv g)), ?_⟩
    intro i
    exact ((e (f i)) ⟨i,rfl⟩).property.symm
  · rintro ⟨σ, hs⟩ H
    exact Fintype.sum_equiv σ _ _ (fun i => congrArg H (hs i))

private theorem reverse_line (a b : Point) : line b a = line a b := by
  ext p
  change det b a p = 0 ↔ det a b p = 0
  have h : det b a p = -det a b p := by unfold det; ring
  rw [h,neg_eq_zero]

private theorem reverse_edge (H : Line → Point → ℤ) (a b : Point) :
    edge H b a = -edge H a b := by
  unfold edge
  rw [reverse_line a b,neg_sub]

theorem sum_slots (T : Triangle) (tiles : Fin n → Triangle) (H : Line → Point → ℤ) :
    ∑ i : Slot n, edge H (src T tiles i) (dst T tiles i) =
      -boundary H T + ∑ j, boundary H (tiles j) := by
  rw [Fintype.sum_prod_type,Fintype.sum_option]
  simp only [Fin.sum_univ_three]
  change edge H T.a T.c + edge H T.c T.b + edge H T.b T.a +
          (∑ j, boundary H (tiles j)) = _
  rw [reverse_edge H T.c T.a,reverse_edge H T.b T.c,reverse_edge H T.a T.b]
  unfold boundary
  abel

theorem matched_iff_perm (T : Triangle) (tiles : Fin n → Triangle) :
    Matched T tiles ↔ ∃ σ : Equiv.Perm (Slot n), ∀ i,
      src T tiles i = dst T tiles (σ i) ∧
      line (src T tiles i) (dst T tiles i) =
      line (src T tiles (σ i)) (dst T tiles (σ i)) := by
  let L (i : Slot n) := line (src T tiles i) (dst T tiles i)
  let f (i : Slot n) := (src T tiles i,L i)
  let g (i : Slot n) := (dst T tiles i,L i)
  have h : Matched T tiles ↔ ∀ H : Point × Line → ℤ, ∑ i, H (f i) = ∑ i, H (g i) := by
    constructor
    · intro hm H
      have hi := sum_slots T tiles (fun l p => H (p,l))
      rw [hm, neg_add_cancel] at hi
      unfold edge at hi
      rw [Finset.sum_sub_distrib] at hi
      exact sub_eq_zero.mp hi
    · intro hs H
      have hi := sum_slots T tiles H
      unfold edge at hi
      rw [Finset.sum_sub_distrib] at hi
      have test := hs (fun z => H z.2 z.1)
      have hz : -boundary H T + ∑ j, boundary H (tiles j) = 0 :=
        hi.symm.trans (sub_eq_zero.mpr test)
      exact (neg_add_eq_zero.mp hz).symm
  rw [h,fibers_iff_perm]
  simp only [f,g,L,Prod.mk.injEq]

end EP634.Plane
end
