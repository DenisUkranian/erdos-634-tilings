import EP634.GenericShapes
import EP634.Chart
import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed
import Mathlib.RingTheory.Polynomial.Eisenstein.Basic

/-!
# An explicit algebraic family with exactly the square counts

For m ≥ 21, put t = 2^(1/m). A tile with sides proportional to 1, t, t^5
has two algebraically dependent ratios, but no relation of degree ≤ 4.
-/
noncomputable section
namespace EP634.Structure
open Heron Code

def radical (m : ℕ) : ℝ := (2:ℝ) ^ ((m:ℝ)⁻¹)
def powerTile (m : ℕ) : Shape := rescale ![1,radical m,(radical m)^5]

namespace Powers
open Polynomial

private theorem radical_min {m : ℕ} (hm : 21 ≤ m) (p : ℤ[X])
    (hp : p.natDegree ≤ 20) (hz : aeval (radical m) p = 0) : p = 0 := by
  let Q : ℤ[X] := X^m - C 2
  have hq : Q.natDegree = m := natDegree_X_pow_sub_C
  have hmo : Q.Monic := monic_X_pow_sub_C _ (by omega)
  have htwo : (Ideal.span {(2:ℤ)}).IsPrime :=
    (Ideal.span_singleton_prime (by norm_num : (2:ℤ) ≠ 0)).mpr Int.prime_two
  have hE : Q.IsEisensteinAt (Ideal.span {(2:ℤ)}) := by
    apply hmo.isEisensteinAt_of_mem_of_not_mem htwo.ne_top
    · intro j hj
      rw [hq] at hj
      rw [Ideal.mem_span_singleton]
      simp only [Q,coeff_sub,coeff_X_pow,coeff_C,if_neg hj.ne]
      split <;> norm_num
    · rw [Ideal.span_singleton_pow,Ideal.mem_span_singleton]
      have h0 : 0 ≠ m := by omega
      simp only [Q,coeff_sub,coeff_X_pow,coeff_C,if_neg h0,if_pos rfl]
      decide
  have hir := hE.irreducible htwo hmo.isPrimitive (by omega)
  have ht : (radical m)^m = 2 := Real.rpow_inv_natCast_pow (by norm_num) (by omega)
  have hev : aeval (radical m) Q = 0 := by simp [Q,ht,map_ofNat]
  have hint : IsIntegral ℤ (radical m) := ⟨Q,hmo,hev⟩
  have hdvd := (minpoly.irreducible hint).dvd_symm hir (minpoly.isIntegrallyClosed_dvd hint hev)
  by_contra hne
  have hd : Q ∣ p := hdvd.trans (minpoly.isIntegrallyClosed_dvd hint hz)
  have hle : Q.natDegree ≤ p.natDegree := natDegree_le_of_dvd hd hne
  omega

def code (d : Fin 2 →₀ ℕ) := d 0 + 5*d 1
def pack (p : Relations.P) : ℤ[X] :=
  ∑ d ∈ p.support, C (MvPolynomial.coeff d p) * X^(code d)

theorem eval_pack (t : ℝ) (p : Relations.P) :
    aeval t (pack p) = MvPolynomial.aeval ![t,t^5] p := by
  rw [pack,map_sum,MvPolynomial.aeval_eq_eval₂Hom,MvPolynomial.coe_eval₂Hom,MvPolynomial.eval₂_eq]
  refine Finset.sum_congr rfl fun d _ => ?_
  have he : (∏ i ∈ d.support, ![t,t^5] i ^ d i) = t^(code d) := by
    rw [← Finsupp.prod,Finsupp.prod_fintype _ _ (by simp),Fin.prod_univ_two]
    simp [code,pow_add,pow_mul]
  rw [map_mul,map_pow,aeval_C,aeval_X,he]

private theorem digits {p : Relations.P} (h : p.totalDegree ≤ 4)
    {d : Fin 2 →₀ ℕ} (hd : d ∈ p.support) : d 0 + d 1 ≤ 4 := by
  have hh := (MvPolynomial.le_totalDegree hd).trans h
  rwa [Finsupp.sum_fintype _ _ (fun _ => rfl),Fin.sum_univ_two] at hh

theorem unpack {p : Relations.P} (h : p.totalDegree ≤ 4) (hz : pack p = 0) : p = 0 := by
  apply MvPolynomial.ext
  intro d
  rw [MvPolynomial.coeff_zero]
  by_cases hd : d ∈ p.support
  · have he : (pack p).coeff (code d) = MvPolynomial.coeff d p := by
      rw [pack,finset_sum_coeff,Finset.sum_eq_single_of_mem d hd]
      · simp [coeff_C_mul_X_pow]
      · intro u hu hne
        rw [coeff_C_mul_X_pow,if_neg]
        intro hdu
        have h1 := digits h hd
        have h2 := digits h hu
        unfold code at hdu
        apply hne
        ext i
        fin_cases i
        · change u 0 = d 0
          omega
        · change u 1 = d 1
          omega
    exact he.symm.trans (by rw [hz,coeff_zero])
  · exact MvPolynomial.not_mem_support_iff.mp hd

theorem free {m : ℕ} (hm : 21 ≤ m) {x : Shape} (hx : ratios x = ![radical m,(radical m)^5]) :
    quarticFree x := by
  intro p hp hz
  rw [hx,← eval_pack] at hz
  apply unpack hp
  refine radical_min hm _ ?_ hz
  refine natDegree_sum_le_of_forall_le _ _ (fun d hd => (natDegree_C_mul_X_pow_le _ _).trans ?_)
  have := digits hp hd
  unfold code
  omega

end Powers

theorem powerTile_spec {m : ℕ} (hm : 21 ≤ m) :
    (∀ i, 0 < powerTile m i) ∧ H (powerTile m) = 16 ∧
    ratios (powerTile m) = ![radical m,(radical m)^5] ∧ quarticFree (powerTile m) := by
  let t := radical m
  have ht0 : 0 < t := Real.rpow_pos_of_pos (by norm_num) _
  have htm : t^m = 2 := Real.rpow_inv_natCast_pow (by norm_num) (by omega)
  have ht : 1 < t := lt_of_pow_lt_pow_left₀ m ht0.le (by rw [htm,one_pow]; norm_num)
  have ht5 : t < t^5 := by simpa using pow_lt_pow_right₀ ht (show 1 < 5 by decide)
  have h5 : t^5 < 2 := (pow_lt_pow_right₀ ht (show 5 < m by omega)).trans_eq htm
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
  have he : ratios (powerTile m) = ![radical m,(radical m)^5] := by
    ext i
    fin_cases i
    · change c*t/(c*1) = t
      field_simp
    · change c*t^5/(c*1) = t^5
      field_simp
  refine ⟨fun i => mul_pos hc (hwpos i),?_,he,Powers.free hm he⟩
  have hs : H (powerTile m) = c^4 * H w := by
    change H (fun i => c * w i) = _
    unfold H
    ring
  rw [hs,hc4,div_mul_cancel₀ _ hw.ne']

theorem power_counts {m : ℕ} (hm : 21 ≤ m) (n : ℕ) :
    (∃ b, ValidShape n (powerTile m) b) ↔ 0 < n ∧ ∃ k : ℕ, n = k^2 := by
  obtain ⟨hx,hH,_,hf⟩ := powerTile_spec hm
  exact generic_counts hx hH hf n

end EP634.Structure
end
