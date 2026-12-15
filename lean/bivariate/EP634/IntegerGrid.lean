import EP634.Mesh
import Mathlib.Algebra.MvPolynomial.Degrees

/-!
# Clearing denominators and counting the passing integer vectors
-/
namespace EP634.Opt
open MvPolynomial

variable {ι : Type} [Fintype ι] [DecidableEq ι]

def numerator (p : MvPolynomial ι ℤ) (M : ℕ) (x : ι → ℤ) : ℤ :=
  ∑ d ∈ p.support, p.coeff d * (M:ℤ)^(p.totalDegree - ∑ i, d i) * ∏ i, (x i)^d i

def hits (p : MvPolynomial ι ℤ) (B : ℕ) : ℕ :=
  let M := mesh p B
  ∑ a : ι → Fin (2*B*M+1),
    if numerator p M (fun i => ((a i).val:ℤ) - (B:ℤ)*M) < 2*(B:ℤ)*(M:ℤ)^p.totalDegree
    then 1 else 0

omit [DecidableEq ι] in
theorem numerator_cast (p : MvPolynomial ι ℤ) {M : ℕ} (hM : 0 < M) (x : ι → ℤ) :
    (numerator p M x : ℚ) =
      gridEval p (fun i => (x i : ℚ) / M) * (M:ℚ)^p.totalDegree := by
  unfold numerator gridEval
  rw [Int.cast_sum,Finset.sum_mul]
  refine Finset.sum_congr rfl fun d hd => ?_
  have hle := MvPolynomial.le_totalDegree hd
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at hle
  have hm : 0 < (M:ℚ) := by exact_mod_cast hM
  have hpow : (M:ℚ)^(p.totalDegree - ∑ i, d i) * (M:ℚ)^(∑ i, d i) =
      (M:ℚ)^p.totalDegree := by rw [← pow_add,Nat.sub_add_cancel hle]
  simp only [Int.cast_mul,Int.cast_pow,Int.cast_natCast,Int.cast_prod,
    div_pow,Finset.prod_div_distrib,Finset.prod_pow_eq_pow_sum]
  rw [← hpow]
  field_simp
  ring

omit [DecidableEq ι] in
theorem numerator_lt_iff (p : MvPolynomial ι ℤ) (B : ℕ) {M : ℕ} (hM : 0 < M)
    (a : ι → Fin (2*B*M+1)) :
    numerator p M (fun i => ((a i).val:ℤ) - (B:ℤ)*M) < 2*(B:ℤ)*(M:ℤ)^p.totalDegree ↔
    gridEval p (fun i => ((a i).val : ℚ) / M - B) < 2 * B := by
  have hm : (0 : ℚ) < M := Nat.cast_pos.mpr hM
  rw [← Int.cast_lt (R := ℚ), numerator_cast _ hM]
  simp only [Int.cast_mul, Int.cast_pow, Int.cast_ofNat, Int.cast_natCast,
    Int.cast_sub, sub_div, mul_div_cancel_right₀ _ hm.ne']
  exact mul_lt_mul_iff_of_pos_right (pow_pos hm _)

theorem hits_iff (p : MvPolynomial ι ℤ) (B : ℕ) : 0 < hits p B ↔ gridTest p B = true := by
  have hM : 0 < mesh p B := Nat.succ_pos _
  unfold hits gridTest
  simp only [decide_eq_true_eq, ← Finset.sum_filter, Finset.sum_const,smul_eq_mul,mul_one,
    Finset.card_pos,Finset.Nonempty,Finset.mem_filter,Finset.mem_univ,true_and]
  exact exists_congr (numerator_lt_iff p B hM)

end EP634.Opt
