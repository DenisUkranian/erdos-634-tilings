import EP634.FourBase
import EP634.Criterion

/-!
# Common bounds for both length substitutions

Fits p d b records a total degree at most d and a coefficient 1-norm
at most 2^b. The first three lengths are variables. Only the last three
involve the entries of the integer matrix.
-/
namespace EP634.NormBounds
open EP634.Box EP634.Four MvPolynomial
variable {ι : Type}

def Fits (p : MvPolynomial ι ℤ) (d b : ℕ) : Prop := p.totalDegree ≤ d ∧ weight p ≤ 2^b

namespace Fits
variable {d e b c : ℕ} {p q : MvPolynomial ι ℤ}

theorem mono (hp : Fits p d b) (hd : d ≤ e) (hb : b ≤ c) :
    Fits p e c := ⟨hp.1.trans hd,hp.2.trans (Nat.pow_le_pow_right (by decide) hb)⟩

theorem mul (hp : Fits p d b) (hq : Fits q e c) : Fits (p*q) (d+e) (b+c) :=
  ⟨(totalDegree_mul _ _).trans (Nat.add_le_add hp.1 hq.1), by
    rw [pow_add]
    exact (weight_mul _ _).trans (Nat.mul_le_mul hp.2 hq.2)⟩

theorem sq (hp : Fits p d b) : Fits (p^2) (2*d) (2*b) := by
  rw [pow_two, two_mul, two_mul]
  exact hp.mul hp

theorem neg (hp : Fits p d b) : Fits (-p) d b := by
  unfold Fits
  rw [totalDegree_neg, weight_neg]
  exact hp

theorem add (hp : Fits p d b) (hq : Fits q d b) : Fits (p+q) d (b+1) :=
  ⟨(totalDegree_add _ _).trans (max_le hp.1 hq.1), by
    rw [pow_succ,Nat.mul_two]
    exact (weight_add _ _).trans (Nat.add_le_add hp.2 hq.2)⟩

theorem sub (hp : Fits p d b) (hq : Fits q d b) : Fits (p-q) d (b+1) := by
  rw [sub_eq_add_neg]
  exact hp.add hq.neg

theorem of_X (i : ι) : Fits (X i) 1 0 := ⟨(totalDegree_X i).le,(weight_X i).le⟩

theorem natCast {n : ℕ} (h : n ≤ 2^b) : Fits (n : MvPolynomial ι ℤ) 0 b := by
  exact ⟨by simpa using (totalDegree_C (σ := ι) (n : ℤ)).le,(weight_natCast n).le.trans h⟩

theorem intCast {z : ℤ} (h : z.natAbs ≤ 2^b) : Fits (z : MvPolynomial ι ℤ) 0 b := by
  have he : (C z : MvPolynomial ι ℤ) = (z : MvPolynomial ι ℤ) := map_intCast _ _
  rw [← he]
  exact ⟨(totalDegree_C z).le,(weight_C z).le.trans h⟩

theorem one : Fits (1 : MvPolynomial ι ℤ) 0 0 := by simpa using natCast (ι:=ι) (show 1 ≤ 2^0 by decide)

theorem two : Fits (2 : MvPolynomial ι ℤ) 0 1 := by simpa using natCast (ι:=ι) (show 2 ≤ 2^1 by decide)

theorem sixteen : Fits (16 : MvPolynomial ι ℤ) 0 4 := by simpa using natCast (ι:=ι) (show 16 ≤ 2^4 by decide)

theorem prod {v : Fin 6 → MvPolynomial ι ℤ} {f : Fin 6 → ℕ}
    (hv : ∀ i, Fits (v i) 1 (f i)) (s : Finset (Fin 6)) :
    Fits (∏ i ∈ s, v i) s.card (∑ i, f i) := by
  constructor
  · apply (totalDegree_finset_prod _ _).trans
    simpa using Finset.sum_le_card_nsmul s (fun i => (v i).totalDegree) 1 (fun i _ => (hv i).1)
  · apply (weight_prod _ _).trans
    apply (Finset.prod_le_prod' (s := s) (fun i _ => (hv i).2)).trans
    rw [Finset.prod_pow_eq_pow_sum]
    exact Nat.pow_le_pow_right (by decide) (Finset.sum_le_sum_of_subset (Finset.subset_univ _))

theorem bind {p : P7} {f : Fin 7 → MvPolynomial ι ℤ}
    (hf : ∀ i, Fits (f i) d b) (hd : p.totalDegree ≤ e) (hw : weight p ≤ 2^c) :
    Fits (bind₁ f p) (d*e) (c+b*e) := by
  refine ⟨Code.degree_bind (fun i => (hf i).1) hd,?_⟩
  rw [pow_add,pow_mul]
  exact (weight_bind (by positivity) (fun i => (hf i).2) hd).trans (Nat.mul_le_mul_right _ hw)
end Fits

variable {n k : ℕ} {M : Mat}

theorem heron_size {x : Fin 3 → MvPolynomial ι ℤ} {b : ℕ} (hx : ∀ i, Fits (x i) 1 b) :
    Fits (heron x) 4 (4*(b+2)) := by
  have h₂ := (hx 2).mono (e:=1) le_rfl (Nat.le_succ _)
  have h₀ := ((hx 0).add (hx 1)).add h₂
  have h₁ := ((hx 0).neg.add (hx 1)).add h₂
  have h₃ := ((hx 0).sub (hx 1)).add h₂
  have h₄ := ((hx 0).add (hx 1)).sub h₂
  exact (((h₀.mul h₁).mul h₃).mul h₄).mono le_rfl (by omega)

variable {x : Fin 3 → MvPolynomial ι ℤ}

theorem action_size (hx : ∀ i, Fits (x i) 1 0) (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ)) (hk : n ≤ 2^k) (i : Fin 3) :
    Fits (action M x i) 1 (k+4) := by
  have h (j : Fin 3) : Fits ((M i j : MvPolynomial ι ℤ) * x j) 1 (k+2) := by
    have hz : (M i j).natAbs ≤ 3*n := by
      exact_mod_cast show ((M i j).natAbs : ℤ) ≤ 3 * (n:ℤ) by
        rw [Int.natCast_natAbs]
        exact hM i j
    have hb : (M i j).natAbs ≤ 2^(k+2) := by rw [pow_add]; omega
    exact (Fits.intCast hb).mul (hx j)
  rw [action,Fin.sum_univ_three]
  exact ((h 0).add (h 1)).add ((h 2).mono le_rfl (Nat.le_succ _))

theorem vals_prod_size (hx : ∀ i, Fits (x i) 1 0) (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ)) (hk : n ≤ 2^k)
    (s : Finset (Fin 6)) :
    Fits (∏ i ∈ s, Fin.append x (action M x) i) s.card (3 * (k+4)) := by
  let f : Fin 6 → ℕ := Fin.append (fun _ : Fin 3 => 0) (fun _ : Fin 3 => k+4)
  have hv (i : Fin 6) : Fits (Fin.append x (action M x) i) 1 (f i) := by
    refine Fin.addCases (m:=3) (n:=3) ?_ ?_ i
    · intro j
      rw [Fin.append_left,show f (Fin.castAdd 3 j) = 0 from Fin.append_left _ _ _]
      exact hx j
    · intro j
      rw [Fin.append_right,show f (Fin.natAdd 3 j) = k+4 from Fin.append_right _ _ _]
      exact action_size hx hM hk j
  refine (Fits.prod hv s).mono le_rfl ?_
  change (∑ i : Fin (3+3), Fin.append (fun _ : Fin 3 => 0) (fun _ : Fin 3 => k+4) i) ≤ _
  rw [Fin.sum_univ_add]
  simp only [Fin.append_left,Fin.append_right,Fin.sum_univ_three]
  omega

theorem P_size (hx : ∀ i, Fits (x i) 1 0) (hM : ∀ i j, |M i j| ≤ 3*(n:ℤ)) (hk : n ≤ 2^k) :
    Fits (∏ i, Fin.append x (action M x) i) 6 (3 * (k+4)) := by
  simpa only [Finset.card_univ,Fintype.card_fin] using vals_prod_size hx hM hk Finset.univ

end EP634.NormBounds
