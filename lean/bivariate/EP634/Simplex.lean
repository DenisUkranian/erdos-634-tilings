import EP634.Reflect
import Mathlib.Data.Sym.Card

/-!
# A factorial separation between rows and columns

Padding each exponent vector to its total degree bound by a slack
coordinate realizes rows as multisets of a fixed size. Counting such
multisets gives a factorial improvement when the degree is positive.
The constant case is treated separately.
-/

namespace EP634.Box
open MvPolynomial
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

theorem factorial_rows_lt (g : Option ι → MvPolynomial ι ℤ) (hd : 0 < degree g) :
    (Fintype.card ι).factorial * (rows g).card < Fintype.card (Col g) := by
  let m := Fintype.card ι
  let w := width g
  let d := degree g
  let b := (m+1)*w*d
  have hw : w = ((m+1)*d+1)^m := rfl
  have hmw : m ≤ w := by
    rw [hw]
    by_cases hm : m = 0
    · simp [hm]
    apply le_trans _ (Nat.le_self_pow hm _)
    have : 0 < d := hd
    nlinarith
  have hc : Fintype.card (Col g) = (w+1)^(m+1) := by
    unfold Col
    rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_option]
  rw [hc]
  calc
    _ ≤ m.factorial * (m+b).choose m :=
      Nat.mul_le_mul_left _ (simplex_count (rows g) b fun _ h => row_sum_le g h)
    _ = (m+b).descFactorial m := (Nat.descFactorial_eq_factorial_mul_choose _ _).symm
    _ ≤ (m+b)^m := Nat.descFactorial_le_pow _ _
    _ ≤ (((m+1)*d+1)*w)^m := by
      apply Nat.pow_le_pow_left
      dsimp only [b]
      rw [Nat.mul_right_comm (m+1) w d,Nat.add_mul _ 1 w,one_mul]
      omega
    _ = w^(m+1) := by rw [Nat.mul_pow,← hw,← Nat.pow_succ']
    _ < _ := Nat.pow_lt_pow_left (Nat.lt_succ_self w) (by omega)

theorem hundred_rows_lt (g : Option ι → MvPolynomial ι ℤ) (hm : 6 ≤ Fintype.card ι) :
    100 * (rows g).card < Fintype.card (Col g) := by
  by_cases hd : degree g = 0
  · have hsub : rows g ⊆ {0} := by
      intro e he
      refine Finset.mem_singleton.mpr (Finsupp.ext fun i => ?_)
      simpa [hd] using row_le g he i
    have hh : (rows g).card ≤ 1 := by simpa using Finset.card_le_card hsub
    unfold Col
    rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_option]
    have hw : width g = 1 := by simp [width,hd]
    rw [hw]
    exact lt_of_lt_of_le (show 100 * (rows g).card < 2^7 by omega)
      (Nat.pow_le_pow_right (by decide) (by omega))
  · have h100 : 100 ≤ (Fintype.card ι).factorial :=
      (show 100 ≤ Nat.factorial 6 by decide).trans (Nat.factorial_le hm)
    exact lt_of_le_of_lt (Nat.mul_le_mul_right _ h100) (factorial_rows_lt g (Nat.pos_of_ne_zero hd))

end EP634.Box
