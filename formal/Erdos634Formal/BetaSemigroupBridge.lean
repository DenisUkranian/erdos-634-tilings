import Mathlib

/-!
# Erdős 634, Semigroups §2: beta additivity without a geometric gluing lemma

Let μ be the least feasible positive beta scale. If scale 2μ works
(by subdivision) and every scale t≥2μ+1 works (by the constructive
tail), then all sums of feasible positive scales also work.

This file kernel-proves that conditional arithmetic argument.
The geometric construction and the least-scale obstruction are
independent proof obligations, not axioms or omitted proofs.
-/

namespace Erdos634
namespace BetaSemigroupBridge

structure BetaTail (Feasible : ℕ → Prop) (mu : ℕ) : Prop where
  positive : 0 < mu
  feasible_minimum : Feasible mu
  lower_bound : ∀ t, 0 < t → Feasible t → mu ≤ t
  doubled : Feasible (2 * mu)
  tail : ∀ t, 2 * mu + 1 ≤ t → Feasible t

theorem positive_add_closed
    (Feasible : ℕ → Prop) (mu a b : ℕ)
    (h : BetaTail Feasible mu)
    (ha : 0 < a) (hb : 0 < b)
    (hfa : Feasible a) (hfb : Feasible b) :
    Feasible (a+b) := by
  have ha' : mu ≤ a := h.lower_bound a ha hfa
  have hb' : mu ≤ b := h.lower_bound b hb hfb
  have hle : 2 * mu ≤ a+b := by omega
  by_cases heq : a+b = 2 * mu
  · simpa [heq] using h.doubled
  · exact h.tail (a+b) (by omega)

/-- Add zero to Feasible. This avoids assuming Feasible 0 is false. -/
def WithZero (Feasible : ℕ → Prop) (t : ℕ) : Prop :=
  t = 0 ∨ Feasible t

theorem zero_mem (Feasible : ℕ → Prop) :
    WithZero Feasible 0 := Or.inl rfl

theorem with_zero_add_closed
    (Feasible : ℕ → Prop) (mu a b : ℕ)
    (h : BetaTail Feasible mu)
    (ha : WithZero Feasible a)
    (hb : WithZero Feasible b) :
    WithZero Feasible (a+b) := by
  by_cases ha0 : a = 0
  · simpa [WithZero, ha0] using hb
  by_cases hb0 : b = 0
  · simpa [WithZero, hb0] using ha
  have haPos : 0 < a := Nat.pos_of_ne_zero ha0
  have hbPos : 0 < b := Nat.pos_of_ne_zero hb0
  have hfa : Feasible a := ha.resolve_left ha0
  have hfb : Feasible b := hb.resolve_left hb0
  exact Or.inr (positive_add_closed Feasible mu a b h haPos hbPos hfa hfb)

end BetaSemigroupBridge
end Erdos634
