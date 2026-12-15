import EP634.FanIdentities
import Mathlib.RingTheory.Polynomial.RationalRoot

/-!
# Coefficient heights and rational roots of the sextics

The coefficient estimate uses the operator norm of multiplication on polynomials
with bounded coefficients. For a rational root we use divisibility at both
ends of the support, allowing zero constant coefficients.
-/
namespace EP634.Fan
open Polynomial
namespace Height
def Bound (p : ℤ[X]) (m : ℕ) : Prop :=
  ∀ q : ℤ[X], ∀ b : ℕ, (∀ j, (q.coeff j).natAbs ≤ b) →
    ∀ j, ((p*q).coeff j).natAbs ≤ m*b

namespace Bound
variable {p q : ℤ[X]} {m n : ℕ}

theorem coeff (h : Bound p m) (j : ℕ) : (p.coeff j).natAbs ≤ m := by
  simpa using h 1 1 (fun i => by rw [coeff_one]; split <;> norm_num) j

theorem mono (h : Bound p m) (u : m ≤ n) : Bound p n :=
  fun f b hf j => (h f b hf j).trans (Nat.mul_le_mul_right _ u)

theorem add (h : Bound p m) (g : Bound q n) : Bound (p+q) (m+n) := by
  intro f b hf j
  rw [add_mul,coeff_add,Nat.add_mul]
  exact (Int.natAbs_add_le _ _).trans (Nat.add_le_add (h _ _ hf _) (g _ _ hf _))

theorem sub (h : Bound p m) (g : Bound q n) : Bound (p-q) (m+n) := by
  intro f b hf j
  rw [sub_mul,coeff_sub,Nat.add_mul]
  exact (Int.natAbs_sub_le _ _).trans (Nat.add_le_add (h _ _ hf _) (g _ _ hf _))

theorem mul (h : Bound p m) (g : Bound q n) : Bound (p*q) (m*n) := by
  intro f b hf j
  rw [mul_assoc,Nat.mul_assoc]
  exact h _ _ (g _ _ hf) _

theorem sq (h : Bound p m) : Bound (p^2) (m*m) := by
  rw [pow_two]
  exact h.mul h

theorem constant (n : ℕ) : Bound (n:ℤ[X]) n := by
  intro f b hf j
  rw [← C_eq_natCast,coeff_C_mul,Int.natAbs_mul,Int.natAbs_natCast]
  exact Nat.mul_le_mul_left _ (hf _)

theorem var : Bound X 1 := by
  intro f b hf j
  cases j with
  | zero => simp
  | succ i => rw [coeff_X_mul,one_mul]; exact hf _

theorem one : Bound 1 1 := by simpa using constant 1
theorem two : Bound 2 2 := by simpa using constant 2
theorem three : Bound 3 3 := by simpa using constant 3

end Bound

open Bound

theorem entry (k : Family) (j : Fin 3) : Bound (model k (X:ℤ[X]) j) 3 := by
  have j3 : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  cases k <;> rcases j3 with rfl|rfl|rfl
  · exact (two.mul var).add one
  · exact (one.sub var.sq).mono (by decide)
  · exact (one.add var.sq).add var
  · exact (two.mul var).sub one
  · exact (one.sub var.sq).mono (by decide)
  · exact (one.add var.sq).sub var
  · exact one.mono (by decide)
  · exact (var.sq.sub one).mono (by decide)
  · exact var.mono (by decide)
  · exact var.mono (by decide)
  · exact (one.sub var.sq).mono (by decide)
  · exact one.mono (by decide)
  · exact (two.mul var).mono (by decide)
  · exact (one.sub var.sq).mono (by decide)
  · exact (one.add var.sq).mono (by decide)
  · exact one.mono (by decide)
  · exact one.mono (by decide)
  · exact var.mono (by decide)

theorem factors (k : Kind) : Bound (gh k (X:ℤ[X])).1 81 ∧ Bound (gh k (X:ℤ[X])).2 6 := by
  let u := 2*(X:ℤ[X])-1
  let v := 1-(X:ℤ[X])^2
  have a : Bound u 3 := (two.mul var).sub one
  have b : Bound v 2 := one.sub var.sq
  have d : Bound (2*u+v) 6 := by
    rw [show 2*u+v = (2*(2*X)-1)-X^2 by unfold u v; ring]
    exact ((two.mul (two.mul var)).sub one).sub var.sq
  have e : Bound (2*v+u) 5 := by
    rw [show 2*v+u = 1 + 2*X - 2*X^2 by unfold u v; ring]
    exact (one.add (two.mul var)).sub (two.mul var.sq)
  have f : Bound (u+v) 3 := by
    rw [show u+v = 2*X-X^2 by unfold u v; ring]
    exact (two.mul var).sub var.sq
  cases k
  · exact ⟨(((two.mul var).add one).mul b).mono (by decide),one.mono (by decide)⟩
  · exact ⟨(a.mul b).mono (by decide),one.mono (by decide)⟩
  · exact ⟨(a.mul f).mono (by decide),one.mono (by decide)⟩
  · exact ⟨(a.mul d).mono (by decide),one.mono (by decide)⟩
  · exact ⟨(a.sq.mul e).mono (by decide),d⟩
  · exact ⟨(three.mul a.sq).mul f,d⟩
  · exact ⟨(a.sq.mul e).mono (by decide),f.mono (by decide)⟩
  · exact ⟨one.mono (by decide),(two.sub var.sq).mono (by decide)⟩
  · exact ⟨one.mono (by decide),(three.sub var.sq).mono (by decide)⟩
  · exact ⟨b.mono (by decide),one.mono (by decide)⟩
  · exact ⟨b.mono (by decide),(two.sub var.sq).mono (by decide)⟩
  · exact ⟨(two.sub var.sq).mono (by decide),(three.sub var.sq).mono (by decide)⟩
  · exact ⟨(var.sq.sub one).mono (by decide),one.mono (by decide)⟩
  · exact ⟨(one.add var.sq).sq.mono (by decide),two.mono (by decide)⟩

private theorem scaled_root {a : ℤ} {b : ℕ} (hb : 0 < b)
    {p : ℤ[X]} (hz : aeval ((a:ℝ) / b) p = 0) :
    (p.scaleRoots (b:ℤ)).IsRoot a := by
  rw [aeval_def] at hz
  have hs := scaleRoots_eval₂_eq_zero (s := (b:ℤ)) (algebraMap ℤ ℝ) hz
  have he : algebraMap ℤ ℝ (b:ℤ) * ((a:ℝ) / b) = algebraMap ℤ ℝ a := by
    simp only [map_natCast,algebraMap_int_eq,Int.coe_castRingHom,Int.cast_natCast]
    exact mul_div_cancel₀ _ (by positivity)
  rw [he] at hs
  exact isRoot_of_eval₂_map_eq_zero (show Function.Injective (algebraMap ℤ ℝ)
    from Int.cast_injective) hs

private theorem leading_dvd {a : ℤ} {b : ℕ} (hc : b.Coprime a.natAbs) (hb : 0 < b)
    {p : ℤ[X]} (hz : aeval ((a:ℝ) / b) p = 0) :
    (b:ℤ) ∣ p.leadingCoeff := by
  have hp : IsCoprime (b:ℤ) a := by
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_def,Int.natAbs_natCast]
    exact hc
  have hr := scaled_root hb hz
  apply (hp.pow_right (n := p.natDegree)).dvd_of_dvd_mul_right
  rw [← coeff_scaleRoots_natDegree p (b:ℤ)]
  apply dvd_term_of_isRoot_of_dvd_terms p.natDegree hr
  intro i hi
  rcases lt_or_gt_of_ne hi with h|h
  · rw [coeff_scaleRoots]
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (dvd_pow_self _ (by omega)) _) _
  · rw [coeff_eq_zero_of_natDegree_lt (by rw [natDegree_scaleRoots]; exact h),zero_mul]
    exact dvd_zero _

private theorem first_dvd {a : ℤ} {b : ℕ} (hc : b.Coprime a.natAbs) (hb : 0 < b)
    {p : ℤ[X]} (hz : aeval ((a:ℝ) / b) p = 0) (hp : p ≠ 0) (ha : a ≠ 0) :
    ∃ j : ℕ, p.coeff j ≠ 0 ∧ a ∣ p.coeff j := by
  have hcop : IsCoprime (b:ℤ) a := by
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_def,Int.natAbs_natCast]
    exact hc
  have hex : ∃ i, p.coeff i ≠ 0 := ⟨p.natDegree,leadingCoeff_ne_zero.mpr hp⟩
  let j := Nat.find hex
  have hs : a^(j+1) ∣ (p.scaleRoots (b:ℤ)).coeff j * a^j := by
    apply dvd_term_of_isRoot_of_dvd_terms j (scaled_root hb hz)
    intro i hi
    rcases lt_or_gt_of_ne hi with h|h
    · have h0 : p.coeff i = 0 := by
        by_contra he
        exact not_le_of_gt h (Nat.find_min' hex he)
      rw [coeff_scaleRoots,h0,zero_mul,zero_mul]
      exact dvd_zero _
    · exact dvd_mul_of_dvd_right (pow_dvd_pow a h) _
  rw [coeff_scaleRoots,pow_succ',mul_dvd_mul_iff_right (pow_ne_zero j ha)] at hs
  exact ⟨j,Nat.find_spec hex,(hcop.symm.pow_right (n:=p.natDegree-j)).dvd_of_dvd_mul_right hs⟩

end Height

theorem gate_height {n : ℕ} (k : Kind) {m : Fin 3 → ℕ} (hm : ∑ i, m i ≤ n) (j : ℕ) :
    ((gate n k m).coeff j).natAbs ≤ 54*n^2 + 81*n := by
  have h (i : Fin 3) := (Height.Bound.constant (m i)).mul (Height.entry (family k) i)
  have hl : Height.Bound (∑ i, (m i : ℤ[X])*model (family k) (X:ℤ[X]) i) (n*3) := by
    rw [Fin.sum_univ_three] at hm ⊢
    refine ((h 0 |>.add (h 1)).add (h 2)).mono ?_
    omega
  obtain ⟨hg,hh⟩ := Height.factors k
  exact (((hh.mul hl.sq).sub ((Height.Bound.constant n).mul hg)).coeff j).trans
    (le_of_eq (by ring))

theorem gate_denominator {n b : ℕ} {k : Kind} {m : Fin 3 → ℕ} {a : ℤ}
    (hm : ∑ i, m i ≤ n) (hnz : gate n k m ≠ 0) (hc : b.Coprime a.natAbs) (hb : 0 < b)
    (hz : aeval ((a:ℝ) / b) (gate n k m) = 0) : b ≤ 54*n^2 + 81*n := by
  have hd := Int.natAbs_dvd_natAbs.mpr (Height.leading_dvd hc hb hz)
  rw [Int.natAbs_ofNat] at hd
  exact (Nat.le_of_dvd (Int.natAbs_pos.mpr (leadingCoeff_ne_zero.mpr hnz)) hd).trans
    (gate_height k hm _)

theorem gate_numerator {n b : ℕ} {k : Kind} {m : Fin 3 → ℕ} {a : ℤ}
    (hm : ∑ i, m i ≤ n) (hnz : gate n k m ≠ 0) (hc : b.Coprime a.natAbs) (hb : 0 < b)
    (hz : aeval ((a:ℝ) / b) (gate n k m) = 0) : a.natAbs ≤ 54*n^2 + 81*n := by
  by_cases ha : a = 0
  · simp [ha]
  obtain ⟨j, hj, hd⟩ := Height.first_dvd hc hb hz hnz ha
  exact (Nat.le_of_dvd (Int.natAbs_pos.mpr hj) (Int.natAbs_dvd_natAbs.mpr hd)).trans
    (gate_height k hm j)

end EP634.Fan
