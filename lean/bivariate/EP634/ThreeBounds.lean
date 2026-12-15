import EP634.Three
import EP634.FourBounds

/-!
# Size in three variables after the quadratic norm

Factoring out the common power bound for the denominator leaves the sum
of the absolute values of the original coefficients. No second factor for
the support size is needed, including when even and odd parts cancel.
-/
namespace EP634.Three
open EP634.NormBounds EP634.Box EP634.Four MvPolynomial

def degBound (n : ℕ) := 790000 * (n+1)^2
def coeffBits (n : ℕ) := 1800000 * (n+1)^3

variable {n k : ℕ} {M : Mat}

private theorem sides_size (i : Fin 3) : Fits (X i : P3) 1 0 := Fits.of_X _

private theorem t_size (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ)) (hk : n ≤ 2^k) :
    Fits (t M X) 12 (6*k+25) := by
  exact (Fits.two.mul (P_size sides_size hM hk).sq).mono le_rfl (by omega)

private theorem xyz {f : P4} {d : Fin 4 →₀ ℕ} (hd : d ∈ f.support) :
    Fits (∏ i : Fin 3, X i ^ (d (Fin.castAdd 1 i))) f.totalDegree 0 := by
  constructor
  · apply (totalDegree_finset_prod _ _).trans
    have h := le_totalDegree hd
    rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at h
    change (∑ i : Fin (3+1), d i) ≤ f.totalDegree at h
    rw [Fin.sum_univ_add] at h
    apply le_trans _ (le_trans (Nat.le_add_right _ _) h)
    exact Finset.sum_le_sum (fun i _ => (totalDegree_pow _ _).trans
      (by rw [totalDegree_X, mul_one]))
  · apply (weight_prod _ _).trans
    refine le_trans (Finset.prod_le_prod' (fun i _ => weight_pow _ _)) ?_
    simp only [weight_X, one_pow, Finset.prod_const_one, pow_zero, le_refl]

private theorem part_size {f : P4} {D B : ℕ} (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ)) (hk : n ≤ 2^k)
    (hd : f.totalDegree ≤ 2*D) (hw : weight f ≤ 2^B) (e : ℕ) :
    Fits (part M f e) (14*D) (B+(6*k+25)*D) := by
  have ht := t_size hM hk
  have hl (d : Fin 4 →₀ ℕ) : f.totalDegree/2 - d 3 / 2 ≤ D := by omega
  unfold part
  constructor
  · refine totalDegree_finsetSum_le (fun d h => ?_)
    split
    · apply (totalDegree_mul _ _).trans
      apply le_trans (Nat.add_le_add (totalDegree_mul _ _) (totalDegree_pow _ _))
      rw [totalDegree_C, zero_add]
      apply le_trans (Nat.add_le_add ((xyz h).1.trans hd) (Nat.mul_le_mul (hl d) ht.1))
      omega
    · rw [totalDegree_zero]; omega
  · apply (weight_sum _ _).trans
    rw [pow_add]
    apply le_trans _ (Nat.mul_le_mul_right _ hw)
    rw [weight,Finset.sum_mul]
    refine Finset.sum_le_sum (fun d h => ?_)
    split
    · apply (weight_mul _ _).trans
      apply Nat.mul_le_mul
      · apply (weight_mul _ _).trans
        rw [weight_C]
        exact (Nat.mul_le_mul_left _ (xyz h).2).trans (by rw [pow_zero, mul_one])
      · apply (weight_pow _ _).trans
        rw [pow_mul]
        exact (Nat.pow_le_pow_left ht.2 _).trans (Nat.pow_le_pow_right (by positivity) (hl d))
    · rw [weight_zero]; omega

private theorem sum_three {a b c : P3} {D B : ℕ}
    (ha : Fits a D B) (hb : Fits b D B) (hc : Fits c D B) :
    Fits (a^2 + b^2 + c^2) (2*D) (2*B+2) :=
  (ha.sq.add hb.sq).add (hc.sq.mono le_rfl (Nat.le_succ _))

theorem bounds_sharp {p : P7} (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ))
    (hd : p.totalDegree ≤ Code.degBound n) (hw : weight p ≤ 2^Code.coeffBits n)
    (hk : n ≤ 2^k) :
    (q3 n M p).totalDegree ≤ degBound n ∧
      weight (q3 n M p) ≤ 2^((1788066 + 388812*k)*(n+1)^2) := by
  let D := 14040 * (n+1)^2
  let B := (96003 + 12960*k) * (n+1)^2
  have hf := Four.bounds_sharp hM hd hw hk
  have hD : (q n M p).totalDegree ≤ 2*D := by
    apply hf.1.trans
    unfold D Four.degBound Code.degBound
    ring_nf
    omega
  have hpart := part_size hM hk hD hf.2
  let A := 12 + 2 * (14 * D)
  let L := (6*k + 25) + 2 * (B + (6*k + 25) * D) + 1
  have hA : 4 ≤ A := by unfold A; omega
  have hL : 6*k + 26 ≤ L := by unfold L; omega
  have ha : Fits (t M X * (part M (q n M p) 0)^2 - (part M (q n M p) 1)^2) A L := by
    have a := (t_size hM hk).mul (hpart 0).sq
    exact a.sub ((hpart 1).sq.mono (Nat.le_add_left _ _) (Nat.le_add_left _ _))
  have hb : Fits (heron X - 16) A L := by
    have g := heron_size sides_size
    exact (g.sub (Fits.sixteen.mono (Nat.zero_le _) (by decide))).mono hA (by omega)
  have hc : Fits (heron (action M X) - 16 * (n:P3)^2) A L := by
    have g := heron_size (action_size sides_size hM hk)
    have u := Fits.sixteen.mul (Fits.natCast (ι:=Fin 3) hk).sq
    exact (g.sub (u.mono (by decide) (by omega))).mono hA (by omega)
  rw [q3_eq,q3R]
  refine Fits.mono (sum_three ha hb hc) ?_ ?_
  · unfold A D degBound
    ring_nf
    omega
  · unfold L B D
    ring_nf
    omega

theorem bounds {p : P7} (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ))
    (hd : p.totalDegree ≤ Code.degBound n) (hw : weight p ≤ 2^Code.coeffBits n) :
    (q3 n M p).totalDegree ≤ degBound n ∧ weight (q3 n M p) ≤ 2^coeffBits n := by
  have h := bounds_sharp hM hd hw (Nat.lt_two_pow_self (n:=n)).le
  refine ⟨h.1,h.2.trans (Nat.pow_le_pow_right (by decide) ?_)⟩
  unfold coeffBits
  ring_nf
  omega

end EP634.Three
