import EP634.Thin
import EP634.Simplex

/-!
# Integer relations using a factorial root bound

For an integer matrix with more than (r+1) columns per row, a coefficient
bound T suffices when T is positive and (T+1)^r exceeds twice the number
of columns times the largest absolute entry. Binary search computes T
using integer arithmetic. We use r = m! - 1 in m variables when the
degree is positive, and r = 2^(m+1) - 2 for constant systems.
-/
namespace EP634.Box
open MvPolynomial

private def powerSearch (B r lo hi : ℕ) : ℕ :=
  if lo + 1 < hi then
    let mid := (lo+hi)/2
    if mid^r ≤ B then powerSearch B r mid hi
    else powerSearch B r lo mid
  else lo
termination_by hi - lo
decreasing_by all_goals omega

private theorem search_spec (B r lo hi : ℕ) (hl : lo^r ≤ B) (hh : B < hi^r) :
    lo ≤ powerSearch B r lo hi ∧ powerSearch B r lo hi < hi ∧
    powerSearch B r lo hi ^ r ≤ B ∧ B < (powerSearch B r lo hi + 1)^r := by
  have hlt : lo < hi := by
    by_contra! h
    exact (not_lt_of_ge ((Nat.pow_le_pow_left h r).trans hl)) hh
  rw [powerSearch]
  split
  · dsimp only
    split
    · next h =>
      obtain ⟨hm,h'⟩ := search_spec B r ((lo+hi)/2) hi h hh
      exact ⟨le_trans (by omega) hm,h'⟩
    · next h =>
      obtain ⟨h',hm,h''⟩ := search_spec B r lo ((lo+hi)/2) hl (lt_of_not_ge h)
      exact ⟨h',lt_of_lt_of_le hm (by omega),h''⟩
  · rw [show hi = lo + 1 by omega] at hh
    exact ⟨le_rfl,hlt,hl,hh⟩
termination_by hi - lo
decreasing_by all_goals omega

def floorRoot (B r : ℕ) : ℕ := powerSearch B (max 1 r) 0 (B+1)

theorem floorRoot_spec (B r : ℕ) :
    floorRoot B r ≤ B ∧ floorRoot B r ^ (max 1 r) ≤ B ∧ B < (floorRoot B r + 1)^(max 1 r) := by
  have h : max 1 r ≠ 0 := by omega
  have hl : 0 ^ max 1 r ≤ B := by rw [Nat.zero_pow (Nat.pos_of_ne_zero h)]; exact Nat.zero_le _
  have hh := lt_of_lt_of_le (Nat.lt_succ_self B) (Nat.le_self_pow h (B+1))
  have hs := (search_spec B (max 1 r) 0 (B+1) hl hh).2
  exact ⟨Nat.le_of_lt_succ hs.1,hs.2⟩

variable {ι : Type} [Fintype ι] (g : Option ι → MvPolynomial ι ℤ)

def rootIndex : ℕ := if degree g = 0 then 2^(Fintype.card ι+1) - 2
    else (Fintype.card ι).factorial - 1

def rootCap : ℕ := floorRoot (shortCap g) (rootIndex g)

theorem rootCap_le : rootCap g ≤ shortCap g := (floorRoot_spec _ _).1

theorem rootIndex_ge (hm : 6 ≤ Fintype.card ι) : 126 ≤ rootIndex g := by
  rw [rootIndex]
  split
  · have h : 2^7 ≤ 2^(Fintype.card ι + 1) := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  · have h := Nat.factorial_le hm
    rw [show Nat.factorial 6 = 720 by decide] at h
    omega

theorem rootCap_pow_le : rootCap g ^ rootIndex g ≤ shortCap g := by
  by_cases h : rootIndex g = 0
  · rw [h,pow_zero]; exact Nat.succ_pos _
  · have h' := (floorRoot_spec (shortCap g) (rootIndex g)).2.1
    rw [max_eq_right (show 1 ≤ rootIndex g by omega)] at h'
    exact h'

theorem rootCap_hundred (hm : 6 ≤ Fintype.card ι) : 100 * rootCap g < shortCap g := by
  by_cases h : 2 ≤ rootCap g
  · calc
      _ < rootCap g ^ 7 * rootCap g := by
        exact Nat.mul_lt_mul_of_pos_right
          ((show 100 < 2^7 by decide).trans_le (Nat.pow_le_pow_left h _)) (by omega)
      _ = rootCap g ^ 8 := (pow_succ _ _).symm
      _ ≤ rootCap g ^ rootIndex g :=
        Nat.pow_le_pow_right (by omega) (le_trans (by decide) (rootIndex_ge g hm))
      _ ≤ _ := rootCap_pow_le g
  · have hw : 0 < width g := by unfold width; positivity
    have hn : 2^7 ≤ (width g + 1) ^ (Fintype.card ι + 1) :=
      (Nat.pow_le_pow_left (show 2 ≤ width g + 1 by omega) 7).trans
        (Nat.pow_le_pow_right (by omega) (by omega))
    have hwt : 0 < maxWeight g := by unfold maxWeight; omega
    have hc := Nat.mul_le_mul_left (2 * ((width g + 1) ^ (Fintype.card ι + 1)))
      (show 1 ≤ maxWeight g ^ ((Fintype.card ι + 1) * width g) from pow_pos hwt _)
    unfold shortCap
    omega

variable [DecidableEq ι]

theorem root_rows_lt (hm : 6 ≤ Fintype.card ι) :
    (rootIndex g + 1) * (rows g).card < Fintype.card (Col g) := by
  rw [rootIndex]
  split
  · next hd =>
    have hsub : rows g ⊆ {0} := by
      intro e he
      refine Finset.mem_singleton.mpr (Finsupp.ext fun i => ?_)
      simpa [hd] using row_le g he i
    have hh : (rows g).card ≤ 1 := by simpa using Finset.card_le_card hsub
    unfold Col
    rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_option]
    have hw : width g = 1 := by simp [width,hd]
    rw [hw,show 1+1=2 by rfl]
    have h : 2^7 ≤ 2^(Fintype.card ι + 1) := Nat.pow_le_pow_right (by decide) (by omega)
    apply lt_of_le_of_lt (Nat.mul_le_mul_left _ hh)
    rw [mul_one]
    omega
  · next hd =>
    rw [Nat.sub_add_cancel (Nat.factorial_pos _)]
    exact factorial_rows_lt g (Nat.pos_of_ne_zero hd)

variable {I J : Type} [Fintype I] [Fintype J]

theorem root_kernel (A : I → J → ℤ) (r T : ℕ) (h : (r+1) * Fintype.card I < Fintype.card J)
    (H : ℕ) (ht : 0 < T) (hr : 2 * Fintype.card J * H < (T+1)^r)
    (ha : ∀ i j, (A i j).natAbs ≤ H) :
    ∃ c : J → ℤ, (∃ j, c j ≠ 0) ∧
      (∀ j, (c j).natAbs ≤ T) ∧
      (∀ i, ∑ j, A i j * c j = 0) := by
  classical
  let m := Fintype.card I
  let n := Fintype.card J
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
    change (2 * (n*H*T) + 1)^m < (T+1)^n
    calc
      _ ≤ ((T+1)^(r+1))^m := by
        apply Nat.pow_le_pow_left
        rw [show 2 * (n*H*T) = (2*n*H)*T by ring, pow_succ]
        exact Nat.succ_le_of_lt (Nat.mul_lt_mul_of_lt_of_le hr (by omega) (Nat.succ_pos _))
      _ = (T+1)^((r+1)*m) := (pow_mul _ _ _).symm
      _ < _ := Nat.pow_lt_pow_right (by omega) h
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

theorem root_relation (hm : 6 ≤ Fintype.card ι) :
    ∃ v : Col g → ℤ, (∀ j, (v j).natAbs ≤ rootCap g) ∧
      combine v ≠ 0 ∧ bind₁ g (combine v) = 0 := by
  let A : (rows g) → Col g → ℤ := fun e j => coeff e.val (imageMon g j)
  have hh : (rootIndex g + 1) * Fintype.card (rows g) < Fintype.card (Col g) := by
    rw [Fintype.card_coe]
    exact root_rows_lt g hm
  have ha (e : rows g) (j : Col g) : (A e j).natAbs ≤ height g := by
    unfold height
    apply le_trans _ (Finset.le_sup (f := fun a =>
      Finset.univ.sup fun b : Col g => ((imageMon g b).coeff a).natAbs) e.property)
    exact Finset.le_sup (f := fun b : Col g => ((imageMon g b).coeff e.val).natAbs)
      (Finset.mem_univ j)
  have hs := (floorRoot_spec (shortCap g) (rootIndex g)).2.2
  have hge := rootIndex_ge g hm
  rw [max_eq_right (show 1 ≤ rootIndex g by omega)] at hs
  change shortCap g < (rootCap g + 1)^rootIndex g at hs
  have ht : 0 < rootCap g := by
    by_contra! hz
    rw [Nat.eq_zero_of_le_zero hz,zero_add,one_pow] at hs
    exact not_lt_of_ge (show 1 ≤ shortCap g from Nat.succ_pos _) hs
  have hr : 2 * Fintype.card (Col g) * height g < (rootCap g + 1)^rootIndex g := by
    apply lt_of_le_of_lt _ hs
    unfold Col
    rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_option,shortCap]
    exact le_trans (Nat.mul_le_mul_left _ (height_le g)) (Nat.le_succ _)
  obtain ⟨v,hv,hw,hker⟩ := root_kernel A (rootIndex g) (rootCap g) hh (height g) ht hr ha
  refine ⟨v, hw, combine_ne_zero v hv, ?_⟩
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
