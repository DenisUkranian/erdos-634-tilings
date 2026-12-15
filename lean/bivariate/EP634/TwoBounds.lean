import EP634.Two
import EP634.ThreeBounds

/-!
# Degree and coefficient bounds for the bivariate charts

For an original monomial of total degree l, the power e of the common
denominator obeys 2e ≤ D-l+1, where D is the input degree. Keeping l
in this inequality controls both the total degree and the coefficient norm.
-/
namespace EP634.Two
open EP634.NormBounds EP634.Box EP634.Four EP634.Three MvPolynomial

def degBound (n : ℕ) := 9500000 * (n+1)^2
def coeffBits (n : ℕ) := 11500000 * (n+1)^3

private theorem A_size : Fits (A X : P2) 2 1 := by
  exact (Fits.one.mono (by decide : 0 ≤ 2) le_rfl).add (Fits.of_X (0 : Fin 2)).sq

private theorem z_size : Fits (z X : P2) 2 2 := by
  exact (Fits.two.mono (by decide : 0 ≤ 2) le_rfl).add
    ((Fits.of_X (1 : Fin 2)).sq.mono le_rfl (by decide))

private theorem z_sub_size : Fits (z X - 1 : P2) 2 1 := by
  rw [show (z X - 1 : P2) = 1 + (X 1)^2 by unfold z; ring]
  exact (Fits.one.mono (by decide : 0 ≤ 2) le_rfl).add (Fits.of_X (1 : Fin 2)).sq

private theorem W₂_size : Fits (W X 2 : P2) 4 3 :=
  A_size.sq.add (z_size.mono (by decide) le_rfl)

private theorem W_size (i : Fin 3) : Fits (W X i : P2) 6 4 := by
  fin_cases i
  · exact (z_sub_size.mul A_size.sq).mono le_rfl (by decide)
  · exact (z_sub_size.mul z_size).mono (by decide) (by decide)
  · exact W₂_size.mono (by decide) (by decide)

theorem K_size : Fits (K X : P2) 10 8 :=
  (((z_sub_size.mul z_size).mul A_size).mul W₂_size).mono le_rfl (by decide)

variable (σ : Equiv.Perm (Fin 3))

theorem vertex_size (i : Fin 3) : Fits (vertex σ X i : P2) 6 5 := by
  unfold vertex
  generalize σ i = j
  fin_cases j
  · exact (W_size 1).add (W_size 2)
  · exact (W_size 0).add (W_size 2)
  · exact (W_size 0).add (W_size 1)

private theorem monomial_size (d : Fin 3 →₀ ℕ) :
    Fits (∏ i, (vertex σ X i : P2) ^ d i) ((∑ i, d i)*6) (5*(∑ i, d i)) := by
  constructor
  · apply (totalDegree_finset_prod _ _).trans
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum (fun i _ => (totalDegree_pow _ _).trans
      (Nat.mul_le_mul_left _ (vertex_size σ i).1))
  · apply (weight_prod _ _).trans
    rw [pow_mul, ← Finset.prod_pow_eq_pow_sum]
    exact Finset.prod_le_prod' (fun i _ => (weight_pow _ _).trans
      (Nat.pow_le_pow_left (vertex_size σ i).2 _))

private theorem rounded {p : P3} {d : Fin 3 →₀ ℕ} (hd : d ∈ p.support) :
    let l := ∑ i, d i
    let D := p.totalDegree
    let e := D/2 - l/2
    l*6 + e*10 ≤ 6*D+5 ∧ 5*l + 8*e ≤ 5*D+4 := by
  have h := le_totalDegree hd
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at h
  dsimp only
  omega

private theorem part_size (p : P3) (e : ℕ) :
    (part σ p e).totalDegree ≤ 6*p.totalDegree+5 ∧
    weight (part σ p e) ≤ weight p * 2^(5*p.totalDegree+4) := by
  unfold part
  constructor
  · refine totalDegree_finsetSum_le (fun d h => ?_)
    split
    · apply (totalDegree_mul _ _).trans
      apply le_trans (Nat.add_le_add (totalDegree_mul _ _) (totalDegree_pow _ _))
      rw [totalDegree_C,zero_add]
      exact (Nat.add_le_add (monomial_size σ d).1 (Nat.mul_le_mul_left _ K_size.1)).trans
        (rounded h).1
    · rw [totalDegree_zero]; omega
  · apply (weight_sum _ _).trans
    rw [weight,Finset.sum_mul]
    refine Finset.sum_le_sum (fun d h => ?_)
    split
    · apply (weight_mul _ _).trans
      apply le_trans (Nat.mul_le_mul (weight_mul _ _) (weight_pow _ _))
      rw [weight_C,mul_assoc]
      apply Nat.mul_le_mul_left
      apply le_trans (Nat.mul_le_mul (monomial_size σ d).2 (Nat.pow_le_pow_left K_size.2 _))
      rw [← pow_mul,← pow_add]
      exact Nat.pow_le_pow_right (by decide) (rounded h).2
    · rw [weight_zero]; omega

theorem size (p : P3) :
    (q2 σ p).totalDegree ≤ 12*p.totalDegree+20 ∧
      weight (q2 σ p) ≤ weight p ^ 2 * 2^(10*p.totalDegree + 17) := by
  have he := part_size σ p 0
  have ho := part_size σ p 1
  rw [q2_eq,q2R]
  constructor
  · apply (totalDegree_sub _ _).trans
    apply max_le
    · apply (totalDegree_mul _ _).trans
      apply le_trans (Nat.add_le_add K_size.1 ((totalDegree_pow _ _).trans (Nat.mul_le_mul_left _ he.1)))
      omega
    · apply le_trans ((totalDegree_pow _ _).trans (Nat.mul_le_mul_left _ ho.1))
      omega
  · have h0 := (weight_pow _ 2).trans (Nat.pow_le_pow_left he.2 2)
    have h1 := (weight_pow _ 2).trans (Nat.pow_le_pow_left ho.2 2)
    apply (weight_sub _ _).trans
    apply le_trans (Nat.add_le_add ((weight_mul _ _).trans (Nat.mul_le_mul K_size.2 h0)) h1)
    rw [mul_pow,← pow_mul]
    rw [show 10*p.totalDegree + 17 = (5*p.totalDegree+4)*2 + 9 by omega, pow_add]
    rw [← mul_assoc (weight p ^ 2)]
    omega

variable {n k : ℕ} {M : Mat}

theorem bounds_sharp {p : P7} (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ))
    (hd : p.totalDegree ≤ Code.degBound n) (hw : weight p ≤ 2^Code.coeffBits n)
    (hk : n ≤ 2^k) :
    (q2 σ (q3 n M p)).totalDegree ≤ degBound n ∧
      weight (q2 σ (q3 n M p)) ≤ 2^((11476149 + 777624*k)*(n+1)^2) := by
  have h := size σ (q3 n M p)
  have hh := Three.bounds_sharp hM hd hw hk
  constructor
  · apply h.1.trans
    apply le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left 12 hh.1) 20)
    unfold Three.degBound degBound
    ring_nf
    omega
  · apply h.2.trans
    apply le_trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hh.2 2))
    rw [← pow_mul,← pow_add]
    apply Nat.pow_le_pow_right (by decide)
    have he := hh.1
    unfold Three.degBound at he
    ring_nf at he ⊢
    omega

theorem bounds {p : P7} (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ))
    (hd : p.totalDegree ≤ Code.degBound n) (hw : weight p ≤ 2^Code.coeffBits n) :
    (q2 σ (q3 n M p)).totalDegree ≤ degBound n ∧
      weight (q2 σ (q3 n M p)) ≤ 2^coeffBits n := by
  have h := bounds_sharp σ hM hd hw (Nat.lt_two_pow_self (n:=n)).le
  refine ⟨h.1,h.2.trans (Nat.pow_le_pow_right (by decide) ?_)⟩
  unfold coeffBits
  ring_nf
  omega

end EP634.Two
