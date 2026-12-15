import EP634.Height
import EP634.BoundCenter
import EP634.Checker

namespace EP634.Box
open MvPolynomial EP634.Exec EP634.Opt
variable {ι : Type} [Fintype ι] [DecidableEq ι]
variable (q : MvPolynomial ι ℤ)

def system := graphE (powE q 2)
abbrev Coefs := Vector (system q)
abbrev Centers := ι → Fin (Fintype.card (Option (Option ι)) * width (system q) + 1)
def vec (a : Centers q) (i : ι) := ((a i).val : ℤ)
noncomputable def relation (c : Coefs q) := combine (signed (system q) c)

theorem bounded_valid :
    ∃ c : Coefs q, ∃ a : Centers q, Valid q (vec q a) (relation q c) := by
  obtain ⟨c,hc,hzero⟩ := matrix_relation (system q)
  obtain ⟨a,ha⟩ := bounded_specialize_of_le _ hc (degree_combine _)
  refine ⟨c,a,?_,ha⟩
  have he : system q = graph (q^2) := by rw [system,graphE_eq,powE_eq]
  exact (congrArg (fun g => bind₁ g (relation q c)) he).symm.trans hzero

end EP634.Box
