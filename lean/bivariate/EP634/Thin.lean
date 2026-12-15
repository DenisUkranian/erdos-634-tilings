import EP634.Height
import EP634.Reflect

/-!
# A linear coefficient bound when the column count exceeds twice the row count

Every row of the integer image of the input box [0,T] has fewer than
(T+1)² possible values for T = 2 n H + 1. When the number n of columns
exceeds twice the row count, two inputs coincide under this map.
-/
namespace EP634.Box
open MvPolynomial

private theorem more_short_inputs (m n H T : ℕ) (h : 2*m < n) (ht : T = 2*n*H+1) :
    (2 * (n*H*T) + 1)^m < (T+1)^n := by
  have hT : 1 < T+1 := by omega
  calc
    _ ≤ ((T+1)^2)^m := by
      apply Nat.pow_le_pow_left
      rw [show 2 * (n*H*T) = (2*n*H)*T by ring]
      have he : 2*n*H ≤ T := by omega
      nlinarith [Nat.mul_le_mul_right T he]
    _ = (T+1)^(2*m) := (pow_mul _ _ _).symm
    _ < _ := Nat.pow_lt_pow_right hT h

variable {I J : Type} [Fintype I] [Fintype J]

theorem thin_kernel (A : I → J → ℤ) (h : 2 * Fintype.card I < Fintype.card J) (H : ℕ)
    (ha : ∀ i j, (A i j).natAbs ≤ H) :
    ∃ c : J → ℤ, (∃ j, c j ≠ 0) ∧
      (∀ j, (c j).natAbs ≤ 2 * Fintype.card J * H + 1) ∧
      (∀ i, ∑ j, A i j * c j = 0) := by
  classical
  let m := Fintype.card I
  let n := Fintype.card J
  let T := 2 * n * H + 1
  let U := n * H * T
  let f (x : J → Fin (T+1)) (i : I) := ∑ j, A i j * ((x j).val : ℤ)
  have hbound (x : J → Fin (T+1)) (i : I) : |f x i| ≤ (U : ℤ) := by
    calc
      _ ≤ ∑ j, |A i j * ((x j).val : ℤ)| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _j : J, (H : ℤ) * T := by
        apply Finset.sum_le_sum
        intro j _
        rw [abs_mul, abs_of_nonneg (Int.natCast_nonneg _)]
        have hh : |A i j| ≤ (H : ℤ) := by
          apply abs_le.mpr
          have := ha i j
          omega
        exact mul_le_mul hh (by exact_mod_cast Nat.le_of_lt_succ (x j).isLt)
          (Int.natCast_nonneg _) (Int.natCast_nonneg _)
      _ = _ := by simp [U,n,Finset.sum_const,mul_assoc]
  let encode (x : J → Fin (T+1)) (i : I) : Fin (2 * U + 1) :=
    ⟨(f x i + (U : ℤ)).toNat, by have := abs_le.mp (hbound x i); omega⟩
  have hsmall : Fintype.card (I → Fin (2 * U + 1)) < Fintype.card (J → Fin (T+1)) := by
    simp only [Fintype.card_fun, Fintype.card_fin]
    exact more_short_inputs m n H T h rfl
  have hn : ¬ Function.Injective encode := by
    intro hi
    exact (not_le.mpr hsmall) (Fintype.card_le_of_injective encode hi)
  unfold Function.Injective at hn
  push_neg at hn
  obtain ⟨x,y,he,hxy⟩ := hn
  refine ⟨fun j => ((x j).val : ℤ) - (y j).val, ?_, ?_, ?_⟩
  · apply not_forall.mp
    intro hz
    apply hxy
    funext j
    apply Fin.ext
    have hj : ((x j).val : ℤ) - (y j).val = 0 := hz j
    omega
  · intro j
    change (((x j).val : ℤ) - (y j).val).natAbs ≤ T
    have hx := (x j).isLt
    have hy := (y j).isLt
    omega
  · intro i
    simp only [mul_sub,Finset.sum_sub_distrib]
    change f x i - f y i = 0
    have hx := abs_le.mp (hbound x i)
    have hy := abs_le.mp (hbound y i)
    have hi := congrArg Fin.val (congrFun he i)
    change (f x i + (U : ℤ)).toNat = (f y i + (U : ℤ)).toNat at hi
    omega

variable {ι : Type} [Fintype ι] (g : Option ι → MvPolynomial ι ℤ)

def shortCap : ℕ := 2 * ((width g + 1) ^ (Fintype.card ι + 1)) *
    (maxWeight g ^ ((Fintype.card ι + 1) * width g)) + 1

theorem cap_power :
    ceilingCap g = (shortCap g)^((width g + 1) ^ (Fintype.card ι + 1)) + 1 := rfl

theorem shortCap_ratio (hm : 3 ≤ Fintype.card ι) :
    33^15 * shortCap g < ceilingCap g := by
  have hw : 0 < width g := by unfold width; positivity
  have hn : 16 ≤ (width g + 1) ^ (Fintype.card ι + 1) :=
    (Nat.pow_le_pow_left (show 2 ≤ width g + 1 by omega) 4).trans
      (Nat.pow_le_pow_right (by omega) (by omega))
  have hwt : 0 < maxWeight g := by unfold maxWeight; omega
  have hb : 33 ≤ shortCap g := by
    have h := Nat.mul_le_mul_left (2 * ((width g + 1) ^ (Fintype.card ι + 1)))
      (show 1 ≤ maxWeight g ^ ((Fintype.card ι + 1) * width g) from pow_pos hwt _)
    unfold shortCap
    omega
  rw [cap_power]
  apply Nat.lt_succ_of_le
  calc
    _ ≤ shortCap g ^ 15 * shortCap g := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hb _)
    _ = shortCap g ^ 16 := (Nat.pow_succ _ _).symm
    _ ≤ _ := Nat.pow_le_pow_right (by omega) hn

theorem shortCap_hundred (hm : 3 ≤ Fintype.card ι) :
    100 * shortCap g < ceilingCap g :=
  lt_of_le_of_lt (Nat.mul_le_mul_right _ (by decide : 100 ≤ 33^15)) (shortCap_ratio g hm)

variable [DecidableEq ι]

theorem short_relation (hm : 3 ≤ Fintype.card ι) :
    ∃ v : Col g → ℤ, (∀ j, (v j).natAbs ≤ shortCap g) ∧
      combine v ≠ 0 ∧ bind₁ g (combine v) = 0 := by
  let A : (rows g) → Col g → ℤ := fun e j => coeff e.val (imageMon g j)
  have hh : 2 * Fintype.card (rows g) < Fintype.card (Col g) := by
    rw [Fintype.card_coe]
    exact twice_rows_lt g hm
  have ha (e : rows g) (j : Col g) : (A e j).natAbs ≤ height g := by
    unfold height
    apply le_trans _ (Finset.le_sup (f := fun a =>
      Finset.univ.sup fun b : Col g => ((imageMon g b).coeff a).natAbs) e.property)
    exact Finset.le_sup (f := fun b : Col g => ((imageMon g b).coeff e.val).natAbs)
      (Finset.mem_univ j)
  obtain ⟨v,hv,hw,hker⟩ := thin_kernel A hh (height g) ha
  refine ⟨v, ?_, combine_ne_zero v hv, ?_⟩
  · intro j
    apply (hw j).trans
    have hn : Fintype.card (Col g) = ((width g + 1) ^ (Fintype.card ι + 1)) := by
      unfold Col
      rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_option]
    rw [shortCap,hn]
    exact Nat.add_le_add_right (Nat.mul_le_mul_left _ (height_le g)) _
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
