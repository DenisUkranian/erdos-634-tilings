import EP634.PowerShapes
import Mathlib.RingTheory.Polynomial.RationalRoot

/-!
# Quantitative rigidity for rational side ratios

On the curve (1,t,t^5), a reduced denominator forces the first nonstandard
count to be large. The proof uses the leading coefficient of the univariate
relation produced by the injective exponent substitution.
-/
noncomputable section
namespace EP634.Structure
open Heron Code

namespace Powers
open Polynomial

private theorem leading_bound (p : Relations.P) :
    (pack p).leadingCoeff.natAbs ≤ Box.weight p := by
  let k := (pack p).natDegree
  let f := fun d => (C (MvPolynomial.coeff d p) * X^(code d) : ℤ[X]).coeff k
  have he : (pack p).leadingCoeff = ∑ d ∈ p.support, f d := by
    change (pack p).coeff k = _
    rw [pack,finset_sum_coeff]
  rw [he]
  have hsum : (∑ d ∈ p.support, f d).natAbs ≤ ∑ d ∈ p.support, (f d).natAbs := by
    rw [← Nat.cast_le (α := ℤ), Nat.cast_sum]
    simpa only [Int.natCast_natAbs] using Finset.abs_sum_le_sum_abs f p.support
  refine hsum.trans (Finset.sum_le_sum fun d _ => ?_)
  rw [show f d = _ from coeff_C_mul_X_pow (MvPolynomial.coeff d p) (code d) k]
  split <;> simp

private theorem leading_dvd {a b : ℕ} (hc : b.Coprime a) (hb : 0 < b)
    {p : ℤ[X]} (hz : aeval ((a:ℝ) / b) p = 0) :
    (b:ℤ) ∣ p.leadingCoeff := by
  rw [aeval_def] at hz
  have hr : (p.scaleRoots (b:ℤ)).IsRoot (a:ℤ) := by
    have hs := scaleRoots_eval₂_eq_zero (s := (b:ℤ)) (algebraMap ℤ ℝ) hz
    have he : algebraMap ℤ ℝ (b:ℤ) * ((a:ℝ) / b) = algebraMap ℤ ℝ (a:ℤ) := by
      simp only [map_natCast]
      exact mul_div_cancel₀ _ (by positivity)
    rw [he] at hs
    exact isRoot_of_eval₂_map_eq_zero (show Function.Injective (algebraMap ℤ ℝ)
      from Int.cast_injective) hs
  apply (hc.isCoprime.pow_right (n := p.natDegree)).dvd_of_dvd_mul_right
  rw [← coeff_scaleRoots_natDegree p (b:ℤ)]
  apply dvd_term_of_isRoot_of_dvd_terms p.natDegree hr
  intro i hi
  rcases lt_or_gt_of_ne hi with h|h
  · rw [coeff_scaleRoots]
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (dvd_pow_self _ (by omega)) _) _
  · rw [coeff_eq_zero_of_natDegree_lt (by rw [natDegree_scaleRoots]; exact h),zero_mul]
    exact dvd_zero _

end Powers

open Powers

theorem rational_denominator {n a d : ℕ} {x b : Shape} (hc : d.Coprime a) (hd : 0 < d)
    (hr : ratios x = ![(a:ℝ)/d,((a:ℝ)/d)^5]) (h : ValidShape n x b) (hn : ¬ standard n x b) :
    d ≤ (n+2)^4 + 81*n^2 := by
  obtain ⟨p,hp,hdeg,hw,hz⟩ := nonstandard_relation h hn
  rw [hr,← eval_pack] at hz
  have hdiv := Int.natAbs_dvd_natAbs.mpr (leading_dvd hc hd hz)
  rw [Int.natAbs_ofNat] at hdiv
  have hne := Polynomial.leadingCoeff_ne_zero.mpr (show pack p ≠ 0 from fun e => hp (unpack hdeg e))
  exact (Nat.le_of_dvd (Int.natAbs_pos.mpr hne) hdiv).trans ((leading_bound p).trans hw)

def ratParam (B : ℕ) : ℝ := (B:ℝ) / ((B:ℝ)+1)
def ratTile (B : ℕ) : Shape := rescale ![1,ratParam B,(ratParam B)^5]

theorem ratTile_spec {B : ℕ} (hB : 10 ≤ B) :
    (∀ i, 0 < ratTile B i) ∧ H (ratTile B) = 16 ∧
    ratios (ratTile B) = ![ratParam B,(ratParam B)^5] := by
  let t := ratParam B
  have h0 : (10:ℝ) ≤ B := by exact_mod_cast hB
  have ht : 9/10 ≤ t := by unfold t ratParam; rw [le_div_iff₀ (by positivity : (0:ℝ) < (B:ℝ)+1)]; linarith
  have ht1 : t < 1 := (div_lt_one (by positivity : (0:ℝ) < (B:ℝ)+1)).mpr (by linarith)
  have ht0 : 0 < t := by linarith
  have ht5 : (9/10:ℝ)^5 ≤ t^5 := pow_le_pow_left₀ (by norm_num) ht 5
  have h5 : t^5 < 1 := pow_lt_one₀ ht0.le ht1 (by decide)
  let w : Shape := ![1,t,t^5]
  have hw : 0 < H w := by
    change 0 < (1+t+t^5) * (-1+t+t^5) * (1-t+t^5) * (1+t-t^5)
    exact mul_pos (mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)) (by linarith)
  let c := Real.sqrt (Real.sqrt (16 / H w))
  have hc : 0 < c := by unfold c; positivity
  have hc4 : c^4 = 16 / H w := by
    unfold c
    rw [show 4 = 2 * 2 by rfl,pow_mul,Real.sq_sqrt (by positivity),Real.sq_sqrt (by positivity)]
  have hwpos (i) : 0 < w i := by fin_cases i <;> simp [w,ht0]
  refine ⟨fun i => mul_pos hc (hwpos i),?_,?_⟩
  · have hs : H (ratTile B) = c^4 * H w := by
      change H (fun i => c * w i) = _
      unfold H
      ring
    rw [hs,hc4,div_mul_cancel₀ _ hw.ne']
  · ext i
    fin_cases i
    · change c*t/(c*1) = t
      field_simp
    · change c*t^5/(c*1) = t^5
      field_simp

theorem rat_bound {n B : ℕ} {b : Shape} (hB : 10 ≤ B)
    (h : ValidShape n (ratTile B) b) (hn : ¬ standard n (ratTile B) b) :
    B+1 ≤ (n+2)^4 + 81*n^2 := by
  have hc : Nat.Coprime (B+1) B := Nat.coprime_self_add_left.mpr (by simp)
  apply rational_denominator hc (Nat.succ_pos _) _ h hn
  simpa [ratParam] using (ratTile_spec hB).2.2

theorem rat_counts {B n : ℕ} (hB : 10 ≤ B) (hs : (n+2)^4 + 81*n^2 ≤ B) :
    (∃ b, ValidShape n (ratTile B) b) ↔ 0 < n ∧ ∃ k : ℕ, n = k^2 := by
  constructor
  · rintro ⟨b,hb⟩
    have h : standard n (ratTile B) b := by
      by_contra hne
      have := rat_bound hB hb hne
      omega
    obtain ⟨k,_,hk,_⟩ := h
    exact ⟨hb.1,k,hk⟩
  · rintro ⟨hn,k,rfl⟩
    have hk : 0 < k := Nat.pos_of_ne_zero (fun hz => by simp [hz] at hn)
    obtain ⟨hx,hH,_⟩ := ratTile_spec hB
    exact ⟨_,square_shapes hk hx hH⟩

end EP634.Structure
end
