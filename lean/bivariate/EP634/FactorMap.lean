import EP634.Finite
import Mathlib.Algebra.Polynomial.Roots

namespace EP634.Proj
open Polynomial
variable {R : Type} [CommRing R] [IsDomain R] {ι : Type} [Fintype ι]

theorem products_iff (f g : ι → R) :
    (∏ i, (X - C (f i))) = (∏ i, (X - C (g i))) ↔
      ∃ e : Equiv.Perm ι, ∀ i, f i = g (e i) := by
  constructor
  · intro h
    have hr (k : ι → R) : (∏ i, (X - C (k i))).roots = Finset.univ.val.map k := by
      rw [Finset.prod_eq_multiset_prod]
      simpa only [Multiset.map_map,Function.comp_def] using
        roots_multiset_prod_X_sub_C (Finset.univ.val.map k)
    have hm := (hr f).symm.trans ((congrArg Polynomial.roots h).trans (hr g))
    apply Plane.fibers_iff_perm _ _ |>.mp
    intro H
    simpa only [Finset.sum_eq_multiset_sum,Multiset.map_map,Function.comp_def] using
      congrArg (fun s => (Multiset.map H s).sum) hm
  · rintro ⟨e,h⟩
    exact Fintype.prod_equiv e _ _ (fun i => by rw [h i])
end EP634.Proj
