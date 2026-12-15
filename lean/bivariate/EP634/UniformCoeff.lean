import EP634.Columns
import EP634.Dependence

namespace EP634.Box
variable {ι : Type} [Fintype ι] [DecidableEq ι] {w C D : ℕ}

def mass (r w C D : ℕ) : ℕ := (w + 1) ^ (r + 2) * C * (D + 1) ^ (r * w)

private theorem specialized_sum
    (c : (Option (Option ι) → Fin (w+1)) → ℤ) (u : ι → ℤ) :
    Opt.specialize u (combine c) =
      ∑ j, Polynomial.C (Polynomial.C (c j * ∏ i, u i ^ (j (some (some i))).val) *
        Polynomial.X ^ (j none).val) * Polynomial.X ^ (j (some none)).val := by
  rw [Opt.specialize, combine_eq, MvPolynomial.eval₂_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [MvPolynomial.eval₂_mul, MvPolynomial.eval₂_C, MvPolynomial.eval₂_prod,
    Fintype.prod_option, Fintype.prod_option]
  simp only [MvPolynomial.eval₂_pow, MvPolynomial.eval₂_X, Opt.specialVar, RingHom.comp_apply,
    map_mul, map_prod, map_pow]
  ring

private theorem specialized_coeff
    (c : (Option (Option ι) → Fin (w+1)) → ℤ) (u : ι → ℤ) (s z : ℕ) :
    ((Opt.specialize u (combine c)).coeff s).coeff z =
      ∑ j, if s = (j (some none)).val ∧ z = (j none).val then
        c j * ∏ i, u i ^ (j (some (some i))).val else 0 := by
  rw [specialized_sum, Polynomial.finset_sum_coeff, Polynomial.finset_sum_coeff]
  apply Finset.sum_congr rfl
  intro j _
  rw [Polynomial.coeff_C_mul_X_pow]
  by_cases hs : s = (j (some none)).val
  · simp only [hs, if_true, Polynomial.coeff_C_mul_X_pow, true_and]
  · simp [hs]

private theorem sum_bound {α : Type} [Fintype α] (f : α → ℤ) {M : ℕ}
    (h : ∀ i, (f i).natAbs ≤ M) :
    (∑ i, f i).natAbs ≤ Fintype.card α * M := by
  have ht : |∑ i, f i| ≤ (Fintype.card α : ℤ) * M := by
    apply le_trans (Finset.abs_sum_le_sum_abs _ _)
    calc
      _ ≤ ∑ _i : α, (M : ℤ) := Finset.sum_le_sum fun i _ => by
        have hh : ((f i).natAbs : ℤ) ≤ M := by exact_mod_cast h i
        simpa using hh
      _ = _ := by simp
  exact_mod_cast (show (((∑ i, f i).natAbs : ℕ) : ℤ) ≤ ((Fintype.card α * M : ℕ) : ℤ) by simpa using ht)

theorem coeff_uniform
    (c : (Option (Option ι) → Fin (w+1)) → ℤ) (u : ι → ℤ)
    (hc : ∀ j, (c j).natAbs ≤ C) (hu : ∀ i, (u i).natAbs ≤ D) :
    let P := Opt.specialize u (combine c)
    P.natDegree ≤ w ∧ (∀ s, (P.coeff s).natDegree ≤ w) ∧
      ∀ s z, ((P.coeff s).coeff z).natAbs ≤ mass (Fintype.card ι) w C D := by
  dsimp only
  refine ⟨?_,?_,?_⟩
  · rw [Polynomial.natDegree_le_iff_coeff_eq_zero]
    intro s hs
    ext z
    rw [Polynomial.coeff_zero,specialized_coeff]
    apply Finset.sum_eq_zero
    intro j _
    apply if_neg
    intro hh
    have := (j (some none)).isLt
    omega
  · intro s
    rw [Polynomial.natDegree_le_iff_coeff_eq_zero]
    intro z hz
    rw [specialized_coeff]
    apply Finset.sum_eq_zero
    intro j _
    apply if_neg
    intro hh
    have := (j none).isLt
    omega
  · intro s z
    rw [specialized_coeff]
    unfold mass
    rw [Nat.mul_assoc]
    have card : Fintype.card (Option (Option ι) → Fin (w+1)) = (w+1)^(Fintype.card ι+2) := by
      simp [Fintype.card_fun,Fintype.card_option]
    rw [← card]
    apply sum_bound
    intro j
    split
    · rw [Int.natAbs_mul]
      apply Nat.mul_le_mul (hc _)
      have hi : (∏ i, u i ^ (j (some (some i))).val).natAbs =
          ∏ i, (u i).natAbs ^ (j (some (some i))).val := by
        apply Int.ofNat_inj.mp
        simp [Finset.abs_prod]
      rw [hi,Nat.mul_comm (Fintype.card ι),pow_mul]
      have hh : ((D+1)^w)^Fintype.card ι = ∏ _i : ι, (D+1)^w := by simp
      rw [hh]
      exact Finset.prod_le_prod' (fun i _ => (Nat.pow_le_pow_left ((hu i).trans (Nat.le_succ D)) _).trans
        (Nat.pow_le_pow_right (Nat.succ_pos _) (Nat.le_of_lt_succ (j (some (some i))).isLt)))
    · simp
end EP634.Box
