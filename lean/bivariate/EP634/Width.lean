import Mathlib.Tactic
import Mathlib.Algebra.MvPolynomial.Degrees

/-!
Counting possible monomials in products of one more polynomial than
variables. The chosen width makes the number of rows strictly smaller
than the number of columns even when there are no variables.
-/
namespace EP634.Box
open MvPolynomial
variable {ι : Type} [Fintype ι] [DecidableEq ι]

def degree (g : Option ι → MvPolynomial ι ℤ) : ℕ :=
  Finset.univ.sup fun i => (g i).totalDegree

def width (g : Option ι → MvPolynomial ι ℤ) : ℕ :=
  ((Fintype.card ι + 1) * degree g + 1) ^ Fintype.card ι

abbrev Col (g : Option ι → MvPolynomial ι ℤ) := Option ι → Fin (width g + 1)

noncomputable def imageMon (g : Option ι → MvPolynomial ι ℤ) (j : Col g) : MvPolynomial ι ℤ :=
  ∏ i, g i ^ (j i).val

noncomputable def rows (g : Option ι → MvPolynomial ι ℤ) : Finset (ι →₀ ℕ) :=
  Finset.univ.biUnion fun j : Col g => (imageMon g j).support

omit [DecidableEq ι] in
theorem imageMon_eq (g : Option ι → MvPolynomial ι ℤ) (j : Col g) :
    imageMon g j = ∏ i, g i ^ (j i).val := rfl

theorem row_le (g : Option ι → MvPolynomial ι ℤ) {e : ι →₀ ℕ} (he : e ∈ rows g) (i : ι) :
    e i ≤ (Fintype.card ι + 1) * width g * degree g := by
  obtain ⟨j,_,hj⟩ := Finset.mem_biUnion.mp he
  apply (monomial_le_degreeOf i hj).trans
  apply (degreeOf_le_totalDegree _ i).trans
  rw [imageMon_eq]
  apply (totalDegree_finset_prod _ _).trans
  calc
    _ ≤ ∑ _a : Option ι, width g * degree g := by
      apply Finset.sum_le_sum
      intro a _
      apply (totalDegree_pow _ _).trans
      exact Nat.mul_le_mul (Nat.le_of_lt_succ (j a).isLt)
        (Finset.le_sup (f := fun b => (g b).totalDegree) (Finset.mem_univ a))
    _ = _ := by simp [Fintype.card_option, Nat.mul_assoc]

private theorem card_bound (m d w : ℕ) (hw : w = ((m+1)*d+1)^m) :
    ((m+1)*w*d+1)^m < (w+1)^(m+1) := by
  have hwpos : 0 < w := hw ▸ by positivity
  calc
    _ ≤ (((m+1)*d+1)*w)^m := by
      apply Nat.pow_le_pow_left
      rw [Nat.mul_right_comm (m+1) w d, Nat.add_mul _ 1 w, one_mul]
      omega
    _ = w^(m+1) := by rw [Nat.mul_pow, ← hw, ← Nat.pow_succ']
    _ < _ := Nat.pow_lt_pow_left (Nat.lt_succ_self w) (by omega)

theorem rows_lt (g : Option ι → MvPolynomial ι ℤ) :
    (rows g).card < Fintype.card (Col g) := by
  let f : (rows g) → ι → Fin ((Fintype.card ι + 1) * width g * degree g + 1) :=
    fun e i => ⟨e.val i, Nat.lt_succ_of_le (row_le g e.property i)⟩
  have hf : Function.Injective f := by
    intro a b hab
    apply Subtype.ext
    apply Finsupp.ext
    intro i
    exact congrArg Fin.val (congrFun hab i)
  have h := Fintype.card_le_of_injective f hf
  rw [Fintype.card_coe, Fintype.card_fun, Fintype.card_fin] at h
  unfold Col
  rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_option]
  exact h.trans_lt (card_bound _ _ _ rfl)

end EP634.Box
