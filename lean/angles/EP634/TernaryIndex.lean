import EP634.TernaryCount

/-!
# Direct indexing of plans

Divide the zero-based index by 12^n. The quotient selects a subset in
lexicographic order of its increasing list of positions. At each position
the plans containing it come first. Their count is a binomial coefficient
computed by a descending product and a factorial. Only one recursive branch
is visited at each slot.

Read the remainder in base 12 with the least significant digit first.
Each digit equals 6 times the child flag plus twice the child slot plus
the sign, with false = 0 and true = 1.
-/

namespace EP634.Code
namespace PlanIndex

private abbrev Sub (m k : ℕ) := {s : Finset (Fin m) // s.card = k}

private def binom (m k : ℕ) := m.descFactorial k / k.factorial

private theorem binom_eq (m k : ℕ) : binom m k = m.choose k :=
  (Nat.choose_eq_descFactorial_div_factorial _ _).symm

private theorem not_zero {m : ℕ} (s : Finset (Fin m)) :
    (0 : Fin (m+1)) ∉ s.map (Fin.succEmb m) := by simp

private def take {m k : ℕ} (s : Sub m k) : Sub (m+1) (k+1) :=
  ⟨insert 0 (s.val.map (Fin.succEmb m)),by
    rw [Finset.card_insert_of_not_mem (not_zero _),Finset.card_map,s.property]⟩

private def skip {m k : ℕ} (s : Sub m k) : Sub (m+1) k :=
  ⟨s.val.map (Fin.succEmb m),by rw [Finset.card_map,s.property]⟩

private theorem take_inj {m k : ℕ} {s t : Sub m k} (h : take s = take t) : s = t := by
  have he := congrArg (fun z : Sub (m+1) (k+1) => z.val.erase 0) h
  simp only [take,Finset.erase_insert (not_zero _)] at he
  exact Subtype.ext (Finset.map_injective _ he)

private theorem skip_inj {m k : ℕ} {s t : Sub m k} (h : skip s = skip t) : s = t :=
  Subtype.ext (Finset.map_injective (Fin.succEmb m) (congrArg Subtype.val h))

private theorem disjoint {m k : ℕ} (s : Sub m k) (t : Sub m (k+1)) : take s ≠ skip t := by
  intro h
  have h0 : (0 : Fin (m+1)) ∈ (take s).val := Finset.mem_insert_self _ _
  rw [h] at h0
  exact not_zero _ h0

private def chooseAt : (m k : ℕ) → Fin (m.choose k) → Sub m k
  | _, 0, _ => ⟨∅,rfl⟩
  | 0, k+1, i => False.elim (by have h := i.isLt; simp at h)
  | m+1, k+1, i =>
    if h : i.val < binom m k then
      take (chooseAt m k ⟨i.val, by rwa [binom_eq] at h⟩)
    else
      skip (chooseAt m (k+1) ⟨i.val - binom m k, by
        have hlt : i.val < m.choose k + m.choose (k+1) := lt_of_lt_of_eq i.isLt (Nat.choose_succ_succ m k)
        rw [binom_eq] at h ⊢
        omega⟩)

private theorem chooseAt_inj (m k : ℕ) : Function.Injective (chooseAt m k) := by
  induction m generalizing k with
  | zero =>
    intro i j _
    apply Fin.ext
    cases k with
    | zero =>
      have hi : i.val < 1 := i.isLt
      have hj : j.val < 1 := j.isLt
      omega
    | succ k =>
      have hi : i.val < 0 := i.isLt
      omega
  | succ m ih =>
    intro i j h
    cases k with
    | zero =>
      apply Fin.ext
      have hi : i.val < 1 := i.isLt
      have hj : j.val < 1 := j.isLt
      omega
    | succ k =>
      rw [chooseAt,chooseAt] at h
      split at h <;> split at h
      · have he := congrArg Fin.val (ih k (take_inj h))
        exact Fin.ext he
      · exact (disjoint _ _ h).elim
      · exact (disjoint _ _ h.symm).elim
      · have he := congrArg Fin.val (ih (k+1) (skip_inj h))
        apply Fin.ext
        dsimp only at he
        omega

private theorem chooseAt_bijective (m k : ℕ) : Function.Bijective (chooseAt m k) := by
  rw [Fintype.bijective_iff_injective_and_card]
  exact ⟨chooseAt_inj m k,by rw [Fintype.card_fin,Fintype.card_finset_len,Fintype.card_fin]⟩

def branchEquiv : Fin 12 ≃ Branch :=
  (finProdFinEquiv (m := 2) (n := 6)).symm.trans
    (Equiv.prodCongr finTwoEquiv
      ((finProdFinEquiv (m := 3) (n := 2)).symm.trans
        (Equiv.prodCongr (Equiv.refl _) finTwoEquiv)))

theorem branch_digit (d : Fin 12) :
    let a := branchEquiv d
    d.val = 6 * a.1.toNat + 2 * a.2.1.val + a.2.2.toNat := by
  revert d
  decide

private def digits (n : ℕ) : Fin (12^n) ≃ (Fin n → Branch) :=
  finFunctionFinEquiv.symm.trans (Equiv.arrowCongr (Equiv.refl _) branchEquiv)

end PlanIndex

def count (n : ℕ) := (3*(n+1)).choose n * 12^n

open PlanIndex in
def planAt (n : ℕ) (i : Fin (count n)) : Plan n :=
  let j := (finProdFinEquiv (m := (3*(n+1)).choose n) (n := 12^n)).symm i
  (chooseAt (3*(n+1)) n j.1,digits n j.2)

open PlanIndex in
theorem planAt_bijective (n : ℕ) : Function.Bijective (planAt n) := by
  let e := Equiv.ofBijective _ (chooseAt_bijective (3*(n+1)) n)
  exact ((finProdFinEquiv (m := (3*(n+1)).choose n) (n := 12^n)).symm.trans
    (Equiv.prodCongr e (digits n))).bijective

theorem planAt_surjective (n : ℕ) : Function.Surjective (planAt n) := (planAt_bijective n).2

end EP634.Code
