import Mathlib.Tactic
import Mathlib.Algebra.MvPolynomial.Eval

/-!
# A rational grid for integer polynomials
-/
namespace EP634.Opt
open MvPolynomial
variable {ι : Type} [Fintype ι] [DecidableEq ι]

def mesh (p : MvPolynomial ι ℤ) (B : ℕ) : ℕ :=
  (∑ d ∈ p.support, (p.coeff d).natAbs * ∏ i, (B + 1) ^ d i) + 1

def gridEval (p : MvPolynomial ι ℤ) (x : ι → ℚ) : ℚ :=
  ∑ d ∈ p.support, (↑(p.coeff d) : ℚ) * ∏ i, x i ^ d i

def gridTest (p : MvPolynomial ι ℤ) (B : ℕ) : Bool :=
  let m := mesh p B
  decide (∃ a : ι → Fin (2 * B * m + 1),
    gridEval p (fun i => ((a i).val : ℚ) / m - B) < 2 * B)

private def Near (δ r x y : ℝ) : Prop :=
  |y| ≤ r ∧ |x-y| ≤ δ * (r - |x|)

namespace Near

variable {δ r s x y u v : ℝ}

private theorem const (δ z : ℝ) : Near δ |z| z z := by
  simp only [Near, le_refl, sub_self, abs_zero, and_self, mul_zero]

private theorem mul (h : Near δ r x y) (k : Near δ s u v) :
    Near δ (r * s) (x * u) (y * v) := by
  constructor
  · rw [abs_mul]
    exact mul_le_mul h.1 k.1 (abs_nonneg _) ((abs_nonneg _).trans h.1)
  rw [abs_mul x u]
  calc
    |x * u - y * v| = |x * (u - v) + (x - y) * v| := by congr 1; ring
    _ ≤ |x| * |u - v| + |x - y| * |v| := by rw [← abs_mul, ← abs_mul]; exact abs_add_le _ _
    _ ≤ |x| * (δ * (s - |u|)) + δ * (r - |x|) * s :=
      add_le_add (mul_le_mul_of_nonneg_left k.2 (abs_nonneg _))
        (mul_le_mul h.2 k.1 (abs_nonneg _) ((abs_nonneg _).trans h.2))
    _ = δ * (r * s - |x| * |u|) := by ring

private theorem pow (h : Near δ r x y) (n : ℕ) : Near δ (r^n) (x^n) (y^n) := by
  induction n with
  | zero => simpa using const δ 1
  | succ n ih =>
    simp only [pow_succ]
    exact mul ih h

private theorem prod {α : Type} (t : Finset α) {R X Y : α → ℝ}
    (h : ∀ i, Near δ (R i) (X i) (Y i)) :
    Near δ (∏ i ∈ t,R i) (∏ i ∈ t,X i) (∏ i ∈ t,Y i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simpa using const δ 1
  | @insert a t ha ih =>
    simp only [Finset.prod_insert ha]
    exact mul (h a) ih

private theorem add (h : Near δ r x y) (k : Near δ s u v) (hδ : 0 ≤ δ) :
    Near δ (r + s) (x + u) (y + v) := by
  constructor
  · exact (abs_add_le _ _).trans (add_le_add h.1 k.1)
  calc
    |x + u - (y + v)| = |x - y + (u - v)| := by congr 1; ring
    _ ≤ |x - y| + |u - v| := abs_add_le _ _
    _ ≤ δ * (r - |x|) + δ * (s - |u|) := add_le_add h.2 k.2
    _ = δ * (r + s - (|x| + |u|)) := by ring
    _ ≤ δ * (r + s - |x + u|) := mul_le_mul_of_nonneg_left
      (sub_le_sub_left (abs_add_le _ _) _) hδ

private theorem sum {α : Type} (t : Finset α) {R X Y : α → ℝ}
    (h : ∀ i, Near δ (R i) (X i) (Y i)) (hδ : 0 ≤ δ) :
    Near δ (∑ i ∈ t,R i) (∑ i ∈ t,X i) (∑ i ∈ t,Y i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simpa using const δ 0
  | @insert a t ha ih =>
    simp only [Finset.sum_insert ha]
    exact add (h a) ih hδ
end Near

private theorem round {B m : ℕ} (hm : 0 < m) {x : ℝ} (hx : |x| ≤ B) :
    ∃ a : Fin (2*B*m+1), Near (1 / (m:ℝ)) (B+1) x ((a.val : ℝ) / m - B) := by
  have hpos : 0 < (m:ℝ) := by exact_mod_cast hm
  let a := ⌊(x+B)*m⌋₊
  have hy : 0 ≤ (x+B)*m := mul_nonneg (by linarith [(abs_le.mp hx).1]) hpos.le
  have hu : (a:ℝ) ≤ (x+B)*m := Nat.floor_le hy
  have hl : (x+B)*m < (a:ℝ)+1 := Nat.lt_floor_add_one _
  have ha : a ≤ 2*B*m := by
    have hv : (a:ℝ) ≤ 2*(B:ℝ)*m :=
      hu.trans (mul_le_mul_of_nonneg_right (by linarith [(abs_le.mp hx).2]) hpos.le)
    exact_mod_cast hv
  refine ⟨⟨a,Nat.lt_succ_of_le ha⟩, ?_⟩
  have hb := (div_le_iff₀ hpos).mpr hu
  change Near (1/(m:ℝ)) (B+1) x ((a:ℝ)/m-B)
  constructor
  · rw [abs_le]
    have := div_nonneg (Nat.cast_nonneg (α:=ℝ) a) hpos.le
    constructor <;> linarith [(abs_le.mp hx).2]
  · rw [abs_of_nonneg (by linarith : 0 ≤ x - ((a:ℝ)/m-B))]
    apply le_trans _ (le_mul_of_one_le_right (by positivity : (0:ℝ) ≤ 1 / m)
      (show 1 ≤ (B:ℝ) + 1 - |x| by linarith))
    have hp := (lt_div_iff₀ hpos).mpr hl
    rw [add_div] at hp
    linarith

omit [DecidableEq ι] in
private theorem error_bound (p : MvPolynomial ι ℤ) (B : ℕ) (x y : ι → ℝ)
    (hn : ∀ i, Near (1 / (mesh p B : ℝ)) (B+1) (x i) (y i)) :
    |eval₂ (Int.castRingHom ℝ) x p - eval₂ (Int.castRingHom ℝ) y p| ≤ 1 := by
  let δ := 1 / (mesh p B : ℝ)
  have hm : 0 < (mesh p B : ℝ) := by exact_mod_cast Nat.succ_pos _
  have hδ : 0 ≤ δ := (by unfold δ; positivity)
  have hn' (d : ι →₀ ℕ) : Near δ
      (|((p.coeff d : ℤ) : ℝ)| * ∏ i, ((B:ℝ)+1)^d i)
      (((p.coeff d : ℤ) : ℝ) * ∏ i, x i ^ d i)
      (((p.coeff d : ℤ) : ℝ) * ∏ i, y i ^ d i) :=
    Near.mul (Near.const _ _) (Near.prod _ (fun i => Near.pow (hn i) (d i)))
  have h := (Near.sum p.support hn' hδ).2
  rw [MvPolynomial.eval₂_eq',MvPolynomial.eval₂_eq']
  apply h.trans
  apply le_trans _ (show δ * (mesh p B : ℝ) ≤ 1 by unfold δ; rw [one_div,inv_mul_cancel₀ hm.ne'])
  apply mul_le_mul_of_nonneg_left _ hδ
  apply le_trans (sub_le_self _ (abs_nonneg _))
  unfold mesh
  simp only [Nat.cast_add,Nat.cast_sum,Nat.cast_mul,Nat.cast_prod,Nat.cast_pow,
    Int.cast_natAbs,Int.cast_abs,Nat.cast_one]
  exact le_add_of_nonneg_right zero_le_one

omit [DecidableEq ι] in
private theorem eval_real (p : MvPolynomial ι ℤ) (x : ι → ℚ) :
    (gridEval p x : ℝ) = eval₂ (Int.castRingHom ℝ) (fun i => (x i : ℝ)) p := by
  unfold gridEval
  rw [MvPolynomial.eval₂_eq']
  push_cast
  rfl

private theorem gridTest_iff (p : MvPolynomial ι ℤ) (B : ℕ) :
    gridTest p B = true ↔
    ∃ a : ι → Fin (2*B*mesh p B+1),
      eval₂ (Int.castRingHom ℝ) (fun i => ((a i).val : ℝ) / mesh p B - B) p < 2*B := by
  unfold gridTest
  rw [decide_eq_true_eq]
  refine exists_congr fun a => ?_
  rw [← Rat.cast_lt (K := ℝ),eval_real]
  push_cast
  rfl

theorem gridTest_complete {p : MvPolynomial ι ℤ} {B : ℕ} (hB : 2 ≤ B)
    (h : ∃ x : ι → ℝ, (∀ i, |x i| ≤ B) ∧ eval₂ (Int.castRingHom ℝ) x p ≤ B) :
    gridTest p B = true := by
  obtain ⟨x,hx,he⟩ := h
  have hm : 0 < mesh p B := Nat.succ_pos _
  choose a ha using fun i => round hm (hx i)
  apply (gridTest_iff p B).mpr
  refine ⟨a, ?_⟩
  have hb : (2:ℝ) ≤ B := by exact_mod_cast hB
  have h' := error_bound p B x (fun i => ((a i).val : ℝ) / mesh p B - B) ha
  linarith [(abs_le.mp h').1]

theorem gridTest_sound_bounded {p : MvPolynomial ι ℤ} {B : ℕ} (h : gridTest p B = true) :
    ∃ x : ι → ℝ, (∀ i, |x i| ≤ B) ∧ eval₂ (Int.castRingHom ℝ) x p < 2 * (B : ℝ) := by
  obtain ⟨a,ha⟩ := (gridTest_iff p B).mp h
  refine ⟨_,?_,ha⟩
  intro i
  have hm : 0 < (mesh p B : ℝ) := by exact_mod_cast Nat.succ_pos _
  have hi : ((a i).val:ℝ) ≤ 2 * (B:ℝ) * mesh p B := by
    exact_mod_cast Nat.le_of_lt_succ (a i).isLt
  rw [abs_le]
  have hu := (div_le_iff₀ hm).mpr hi
  have hl := div_nonneg (Nat.cast_nonneg (α:=ℝ) (a i).val) hm.le
  constructor <;> linarith

theorem gridTest_sound {p : MvPolynomial ι ℤ} {B : ℕ} (h : gridTest p B = true) :
    ∃ x : ι → ℝ, eval₂ (Int.castRingHom ℝ) x p < 2 * (B : ℝ) := by
  obtain ⟨x,_,hx⟩ := gridTest_sound_bounded h
  exact ⟨x,hx⟩

end EP634.Opt
