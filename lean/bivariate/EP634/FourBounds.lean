import EP634.Four
import EP634.NormBounds

/-!
# Size of the four-coordinate polynomials

Of the six lengths only the last three involve a matrix entry. For
n ≤ 2^k and |Mᵢⱼ| ≤ 3n, every coordinate in the substitution has degree
at most 13 and coefficient 1-norm at most 2^(6k+25).
-/
namespace EP634.Four
open EP634.NormBounds EP634.Box MvPolynomial

def degBound (n : ℕ) := 26 * Code.degBound n
def coeffBits (n : ℕ) := 150000 * (n+1)^3

variable {n k : ℕ} {M : Mat}

private theorem sides_size (i : Fin 3) : Fits (sides X i : P4) 1 0 := Fits.of_X _

private theorem lift_size (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ)) (hk : n ≤ 2^k) (i : Fin 7) :
    Fits (lift M X i) 13 (6*k+25) := by
  have hp := P_size sides_size hM hk
  unfold lift
  dsimp only
  split
  · rename_i hi
    have he := vals_prod_size sides_size hM hk (Finset.univ.erase (⟨i.val,hi⟩ : Fin 6))
    rw [Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,Fintype.card_fin] at he
    exact (((Fits.two.mul (Fits.of_X 3).sq).mul hp).mul he).mono (by decide) (by omega)
  · exact ((Fits.of_X 3).mul hp.sq).mono le_rfl (by omega)

private theorem sum_four {a b c d : P4} {D B : ℕ}
    (ha : Fits a D B) (hb : Fits b D B) (hc : Fits c D B) (hd : Fits d D B) :
    Fits (a^2 + b^2 + c^2 + d^2) (2*D) (2*B+3) := by
  have hc' := hc.sq.mono le_rfl (Nat.le_succ _)
  have hd' := hd.sq.mono le_rfl (Nat.le_add_right _ 2)
  exact (((ha.sq.add hb.sq).add hc').add hd')

theorem bounds_sharp {p : P7} (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ))
    (hd : p.totalDegree ≤ Code.degBound n) (hw : weight p ≤ 2^Code.coeffBits n)
    (hk : n ≤ 2^k) :
    (q n M p).totalDegree ≤ degBound n ∧
      weight (q n M p) ≤ 2^((96003 + 12960*k)*(n+1)^2) := by
  let D := 13 * Code.degBound n
  let B := (48000 + 6480*k) * (n+1)^2
  have hD : 14 ≤ D := by unfold D Code.degBound; ring_nf; omega
  have hB : 6*k+26 ≤ B := by unfold B; ring_nf; omega
  have ha : Fits (bind₁ (lift M X) p) D B := by
    refine (Fits.bind (lift_size hM hk) hd hw).mono le_rfl ?_
    unfold B Code.coeffBits Code.degBound
    ring_nf
    omega
  have hb : Fits (2 * (X 3)^2 * (∏ i, vals M X i)^2 - 1) D B := by
    have t := (Fits.two.mul (Fits.of_X 3).sq).mul (P_size sides_size hM hk).sq
    exact (t.sub (Fits.one.mono (Nat.zero_le _) (Nat.zero_le _))).mono hD (by omega)
  have hc : Fits (heron (sides X) - 16) D B := by
    have t := heron_size sides_size
    exact (t.sub (Fits.sixteen.mono (Nat.zero_le _) (by decide))).mono (by omega) (by omega)
  have he : Fits (heron (action M (sides X)) - 16 * (n:P4)^2) D B := by
    have t := heron_size (action_size sides_size hM hk)
    have u := Fits.sixteen.mul (Fits.natCast (ι:=Fin 4) hk).sq
    exact (t.sub (u.mono (by decide) (by omega))).mono (by omega) (by omega)
  rw [q_eq,qR]
  refine Fits.mono (sum_four ha hb hc he) ?_ ?_
  · unfold degBound D
    rw [← mul_assoc]
    exact le_rfl
  · unfold B
    ring_nf
    omega

theorem bounds {p : P7} (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ))
    (hd : p.totalDegree ≤ Code.degBound n) (hw : weight p ≤ 2^Code.coeffBits n) :
    (q n M p).totalDegree ≤ degBound n ∧ weight (q n M p) ≤ 2^coeffBits n := by
  have h := bounds_sharp hM hd hw (Nat.lt_two_pow_self (n:=n)).le
  refine ⟨h.1,h.2.trans (Nat.pow_le_pow_right (by decide) ?_)⟩
  unfold coeffBits
  ring_nf
  omega

end EP634.Four
