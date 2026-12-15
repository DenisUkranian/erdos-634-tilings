import EP634.WordWeight
import EP634.CodeDegree
import EP634.Simplex

/-!
# Size of one word polynomial

The total degree and the coefficient bit length are quadratic in the
tile count. With only twelve variables, even the expanded support has
polynomial size. We give both the simplex and the box count.
-/
namespace EP634.Code
open EP634.Box MvPolynomial
variable {n : ℕ}

theorem entry_poly (w : Word n) (d : Key →₀ ℕ) :
    ((poly w).coeff d).natAbs ≤ 2 ^ (20000*(n+1)^2) :=
  (coeff_le_weight _ _).trans (weight_poly_quadratic w)

theorem exponent_poly (w : Word n) {d : Key →₀ ℕ} (hd : d ∈ (poly w).support) (i : Key) :
    d i ≤ (3*n+1)*(18*(n+1)) :=
  (monomial_le_degreeOf i hd).trans ((degreeOf_le_totalDegree _ i).trans (degree_poly_sharp w))

private theorem key_size : Fintype.card Key = 12 := by simp [Key]

theorem support_poly (w : Word n) :
    (poly w).support.card ≤ (12+(3*n+1)*(18*(n+1))).choose 12 := by
  have h := simplex_count (poly w).support ((3*n+1)*(18*(n+1))) (by
    intro d hd
    have hh := le_totalDegree hd
    rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at hh
    exact hh.trans (degree_poly_sharp w))
  rw [key_size] at h
  exact h

theorem support_poly_simple (w : Word n) :
    (poly w).support.card ≤ ((3*n+1)*(18*(n+1))+1)^12 := by
  let f : (poly w).support → Key → Fin ((3*n+1)*(18*(n+1))+1) :=
    fun d i => ⟨d.val i, Nat.lt_succ_of_le (exponent_poly w d.property i)⟩
  have hf : Function.Injective f := by
    intro d e h
    exact Subtype.ext (Finsupp.ext fun i => congrArg Fin.val (congrFun h i))
  have h := Fintype.card_le_of_injective f hf
  rw [Fintype.card_coe, Fintype.card_fun, Fintype.card_fin, key_size] at h
  exact h

/-- Bit count for the binary integer fields of a sparse polynomial,
with one sign bit per coefficient and one digit for a zero exponent.
This counts only the payload, excluding delimiters or index structures. -/
def sparseBits (p : MvPolynomial Key ℤ) : ℕ :=
  ∑ d ∈ p.support, ((p.coeff d).natAbs.log2 + 2 + ∑ i, ((d i).log2 + 1))

theorem sparseBits_poly (w : Word n) :
    sparseBits (poly w) ≤
      ((3*n+1)*(18*(n+1))+1)^12 * (20000*(n+1)^2 + 2 + 12*((3*n+1)*(18*(n+1))+1)) := by
  unfold sparseBits
  apply le_trans _ (Nat.mul_le_mul_right _ (support_poly_simple w))
  rw [← smul_eq_mul]
  apply Finset.sum_le_card_nsmul
  intro d hd
  apply Nat.add_le_add
  · apply Nat.add_le_add_right
    rw [Nat.log2_eq_log_two]
    apply le_trans (Nat.log_mono_right (entry_poly w d))
    rw [Nat.log_pow (by decide : 1 < 2)]
  · have h := Finset.sum_le_card_nsmul Finset.univ (fun i => (d i).log2 + 1)
      ((3*n+1)*(18*(n+1))+1)
      (fun i _ => Nat.add_le_add_right ((Nat.log2_le_self _).trans (exponent_poly w hd i)) _)
    rw [Finset.card_univ, key_size, smul_eq_mul] at h
    exact h

end EP634.Code
