import EP634.SmallBase

/-!
# Direct integer indexing of traversal tickets

Indices start at zero. The lowest 2n bits are the traversal shape in
chronological order, with the least significant bit first. A one means
a discovery and a zero means a return. After removing those bits, the
remaining number is read in base 36, again least significant digit first.
The digit for a discovery is 12p + 6f + 2c + s, where p is the parent
slot, f the child flag, c the child slot, and s the sign. Both Boolean
fields use false = 0 and true = 1. Slots are numbered 0, 1, 2.

The forward map uses only powers, integer division and remainders.
The bijection concerns tickets, allowing malformed traversals.
-/

namespace EP634.Code

def letterEquiv : Fin 36 ≃ Letter :=
  (finProdFinEquiv (m := 3) (n := 12)).symm.trans
    (Equiv.prodCongr (Equiv.refl _)
      ((finProdFinEquiv (m := 2) (n := 6)).symm.trans
        (Equiv.prodCongr finTwoEquiv
          ((finProdFinEquiv (m := 3) (n := 2)).symm.trans
            (Equiv.prodCongr (Equiv.refl _) finTwoEquiv)))))

private def ticketEquiv (n : ℕ) : Fin (144^n) ≃ Ticket n :=
  let e : Fin (144^n) ≃ Fin ((36^n) * (2^(2*n))) :=
    finCongr (by rw [pow_mul,← mul_pow]; rfl)
  let shape : Fin (2^(2*n)) ≃ (Fin (2*n) → Bool) :=
    finFunctionFinEquiv.symm.trans (Equiv.arrowCongr (Equiv.refl _) finTwoEquiv)
  let digits : Fin (36^n) ≃ (Fin n → Letter) :=
    finFunctionFinEquiv.symm.trans (Equiv.arrowCongr (Equiv.refl _) letterEquiv)
  ((e.trans finProdFinEquiv.symm).trans (Equiv.prodComm _ _)).trans (Equiv.prodCongr shape digits)

def ticketAt (n : ℕ) (i : Fin (144^n)) : Ticket n := ticketEquiv n i

theorem ticketAt_bijective (n : ℕ) : Function.Bijective (ticketAt n) :=
  (ticketEquiv n).bijective

theorem ticketAt_shape (n : ℕ) (i : Fin (144^n)) (j : Fin (2*n)) :
    (ticketAt n i).1 j = ((i.val % 2^(2*n) / 2^j.val % 2) == 1) := by
  change ((⟨i.val % 2^(2*n) / 2^j.val % 2,Nat.mod_lt _ (by decide)⟩ : Fin 2) == 1) = _
  apply Bool.eq_iff_iff.mpr
  rw [beq_iff_eq,beq_iff_eq,Fin.ext_iff]
  rfl

theorem letter_digit (d : Fin 36) :
    let a := letterEquiv d
    d.val = 12 * a.1.val + 6 * a.2.1.toNat + 2 * a.2.2.1.val + a.2.2.2.toNat := by
  revert d
  decide

theorem ticketAt_letter (n : ℕ) (i : Fin (144^n)) (j : Fin n) :
    (ticketAt n i).2 j = letterEquiv ⟨i.val / 2^(2*n) / 36^j.val % 36, Nat.mod_lt _ (by decide)⟩ := by
  rfl

end EP634.Code
