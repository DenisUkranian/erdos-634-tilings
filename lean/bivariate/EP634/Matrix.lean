import EP634.Width
import EP634.Kernel
import EP634.Columns
import Mathlib.Algebra.MvPolynomial.Monad

/-!
Construct a nonzero integral polynomial relation in a bounded box.
-/
noncomputable section
namespace EP634.Box
open MvPolynomial

variable {ι : Type} [Fintype ι] [DecidableEq ι]
variable (g : Option ι → MvPolynomial ι ℤ)

def height : ℕ :=
  (rows g).sup fun e => Finset.univ.sup fun j : Col g => ((imageMon g j).coeff e).natAbs

def limit : ℕ := cap (rows g).card (Fintype.card (Col g)) (height g)

abbrev Digit := Fin (2 * limit g + 1)
abbrev Vector := Col g → Digit g

def signed (c : Vector g) (j : Col g) : ℤ := ((c j).val : ℤ) - (limit g : ℤ)

private theorem signed_surj (v : Col g → ℤ) (hv : ∀ j, (v j).natAbs ≤ limit g) :
    ∃ c : Vector g, signed g c = v := by
  let c : Vector g := fun j => ⟨(v j + (limit g : ℤ)).toNat, by have := hv j; omega⟩
  refine ⟨c, ?_⟩
  funext j
  simp only [signed,c]
  have := hv j
  omega

theorem coeff_composite (v : Col g → ℤ) (e : ι →₀ ℕ) :
    coeff e (bind₁ g (combine v)) = ∑ j, coeff e (imageMon g j) * v j := by
  rw [combine_eq, map_sum, coeff_sum]
  apply Finset.sum_congr rfl
  intro j _
  simp only [imageMon_eq, map_mul, map_prod, map_pow, bind₁_X_right, bind₁_C_right, coeff_C_mul]
  exact mul_comm _ _

theorem matrix_relation :
    ∃ c : Vector g, combine (signed g c) ≠ 0 ∧ bind₁ g (combine (signed g c)) = 0 := by
  let A : (rows g) → Col g → ℤ := fun e j => coeff e.val (imageMon g j)
  have hh : Fintype.card (rows g) < Fintype.card (Col g) := by
    rw [Fintype.card_coe]
    exact rows_lt g
  have ha (e : rows g) (j : Col g) : (A e j).natAbs ≤ height g := by
    unfold height
    apply le_trans _ (Finset.le_sup (f := fun a =>
      Finset.univ.sup fun b : Col g => ((imageMon g b).coeff a).natAbs) e.property)
    exact Finset.le_sup (f := fun b : Col g => ((imageMon g b).coeff e.val).natAbs)
      (Finset.mem_univ j)
  obtain ⟨v,hv,hw,hker⟩ := kernel A hh (height g) ha
  rw [Fintype.card_coe] at hw
  obtain ⟨c,hc⟩ := signed_surj g v hw
  refine ⟨c, ?_⟩
  rw [hc]
  refine ⟨combine_ne_zero v hv, ?_⟩
  ext e
  rw [coeff_zero,coeff_composite]
  by_cases he : e ∈ rows g
  · exact hker ⟨e,he⟩
  · apply Finset.sum_eq_zero
    intro j hj
    have hn : coeff e (imageMon g j) = 0 := by
      by_contra hne
      exact he (Finset.mem_biUnion.mpr ⟨j,hj,mem_support_iff.mpr hne⟩)
    rw [hn,zero_mul]

end EP634.Box
end
