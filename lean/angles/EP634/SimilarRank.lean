import EP634.Fibres
import EP634.Layouts

/-!
# Two boundary rows for a similar dissection at a nonsquare count

The first row contains a positive off-diagonal coefficient. Omit the row
indexed by one such coefficient and use the other two rows for Cramer's rule.
The strictly positive determinant follows directly from positivity of lengths.
-/
noncomputable section
namespace EP634.Structure
open Heron Code
namespace Rep
variable {n : ℕ} {x b : Shape}

def Similar (n : ℕ) (x b : Shape) : Prop :=
  ∃ e : Equiv.Perm (Fin 3), ∀ i, b i = Real.sqrt n * x (e i)

def order (s : Bool) : Equiv.Perm (Fin 3) :=
  if s then Equiv.refl _ else Equiv.swap 1 2

def vector (r : ℝ) (A : Fin 2 → Fin 3 → ℝ) : Shape :=
  ![(r-A 1 1)*A 0 2 + A 0 1*A 1 2,
    (r-A 0 0)*A 1 2 + A 1 0*A 0 2,
    (r-A 0 0)*(r-A 1 1) - A 0 1*A 1 0]

theorem cramer {r : ℝ} {A : Fin 2 → Fin 3 → ℝ} {y : Shape}
    (hy : ∀ i, 0 < y i) (hA : ∀ i j, 0 ≤ A i j)
    (hp : 0 < A 0 2) (hd : A 1 1 < r)
    (he : ∀ i : Fin 2, ∑ j, A i j * y j = r * y i.castSucc) :
    ∃ t : ℝ, 0 < t ∧ vector r A = fun i => t * y i := by
  have h₀ := he 0
  have h₁ := he 1
  rw [Fin.sum_univ_three] at h₀ h₁
  change _ = r * y 0 at h₀
  change _ = r * y 1 at h₁
  have hm : ∀ i, vector r A i * y 2 = vector r A 2 * y i := by
    intro i
    fin_cases i
    · change ((r-A 1 1)*A 0 2 + A 0 1*A 1 2)*y 2 =
        ((r-A 0 0)*(r-A 1 1) - A 0 1*A 1 0)*y 0
      linear_combination (r-A 1 1)*h₀ + A 0 1*h₁
    · change ((r-A 0 0)*A 1 2 + A 1 0*A 0 2)*y 2 =
        ((r-A 0 0)*(r-A 1 1) - A 0 1*A 1 0)*y 1
      linear_combination A 1 0*h₀ + (r-A 0 0)*h₁
    · rfl
  have hpos : 0 < vector r A 0 :=
    add_pos_of_pos_of_nonneg (mul_pos (sub_pos.mpr hd) hp) (mul_nonneg (hA 0 1) (hA 1 2))
  have hd' : 0 < vector r A 2 := by
    apply pos_of_mul_pos_left _ (hy 0).le
    rw [← hm]
    exact mul_pos hpos (hy 2)
  exact ⟨_,div_pos hd' (hy 2), funext fun i => by
    rw [div_mul_eq_mul_div,eq_div_iff (hy 2).ne',hm]⟩

theorem recover {w x : Shape} {t : ℝ}
    (hh : H x = 16) (ht : 0 < t) (hw : w = fun i => t*x i) :
    rescale w = x := by
  subst w
  have he : H (fun i => t*x i) = t^4*H x := by unfold H; ring
  have hd : 16 / H (fun i => t*x i) = (t⁻¹)^4 := by
    rw [he,hh]
    field_simp; ring
  funext i
  rw [rescale,hd,show (t⁻¹)^4 = ((t⁻¹)^2)^2 by ring, Real.sqrt_sq (sq_nonneg _),
    Real.sqrt_sq (inv_pos.mpr ht).le,← mul_assoc,inv_mul_cancel₀ ht.ne',one_mul]

variable {M : Table n}

def action (M : Table n) (x : Shape) (i : Fin 3) := ∑ j, ((M i j).val : ℝ) * x j

theorem diag_lt (hns : ¬ ∃ k : ℕ, n = k^2) (hx : ∀ i, 0 < x i)
    (he : ∀ i, action M x i = Real.sqrt n * x i) (i : Fin 3) :
    ((M i i).val : ℝ) < Real.sqrt n := by
  have hl : ((M i i).val : ℝ) ≤ Real.sqrt n := by
    apply (mul_le_mul_right (hx i)).mp
    rw [← he]
    exact Finset.single_le_sum (f:=fun j => ((M i j).val : ℝ)*x j)
      (fun j _ => mul_nonneg (Nat.cast_nonneg _) (hx j).le) (Finset.mem_univ i)
  apply lt_of_le_of_ne hl
  intro hf
  apply hns
  refine ⟨(M i i).val,?_⟩
  have hs := Real.sq_sqrt (Nat.cast_nonneg (α:=ℝ) n)
  rw [← hf] at hs
  exact_mod_cast hs.symm

def select (M : Table n) : Bool := decide (0 < (M 0 2).val)

def rows (s : Bool) (M : Table n) : Layout.Rows n :=
  fun i j => M (order s i.castSucc) (order s j)

def coeff (A : Layout.Rows n) : Fin 2 → Fin 3 → ℝ :=
  fun i j => (A i j).val

def build (n : ℕ) (s : Bool) (A : Layout.Rows n) : Shape :=
  rescale (vector (Real.sqrt n) (coeff A) ∘ (order s).symm)

theorem build_eq (hns : ¬ ∃ k : ℕ, n = k^2)
    (hx : ∀ i, 0 < x i) (hh : H x = 16)
    (he : ∀ i, action M x i = Real.sqrt n * x i) :
    build n (select M) (rows (select M) M) = x := by
  let s := select M
  let A := coeff (rows s M)
  let y := x ∘ order s
  have hA : ∀ i j, 0 ≤ A i j := fun _ _ => Nat.cast_nonneg _
  have hp : 0 < A 0 2 := by
    by_cases h : 0 < (M 0 2).val
    · have hs : s = true := decide_eq_true h
      rw [show A = coeff (rows s M) from rfl, hs]
      change 0 < ((M 0 2).val : ℝ)
      exact_mod_cast h
    · have hs : s = false := decide_eq_false h
      have hz := Nat.eq_zero_of_not_pos h
      have hl := mul_lt_mul_of_pos_right (diag_lt hns hx he 0) (hx 0)
      have h0 := he 0
      rw [action,Fin.sum_univ_three,hz,Nat.cast_zero,zero_mul,add_zero] at h0
      have h' : 0 < ((M 0 1).val : ℝ) := by
        apply pos_of_mul_pos_left _ (hx 1).le
        linarith
      rw [show A = coeff (rows s M) from rfl,hs]
      exact h'
  have hd : A 1 1 < Real.sqrt n := diag_lt hns hx he (order s 1)
  have he' (i : Fin 2) : ∑ j, A i j * y j = Real.sqrt n * y i.castSucc := by
    rw [show y i.castSucc = x (order s i.castSucc) by rfl, ← he]
    exact Equiv.sum_comp (order s) (fun j => ((M (order s i.castSucc) j).val : ℝ) * x j)
  obtain ⟨t,ht,hw⟩ := cramer (fun i => hx (order s i)) hA hp hd he'
  refine recover hh ht ?_
  funext i
  change vector (Real.sqrt n) A ((order s).symm i) = _
  rw [hw]
  simp [y]

theorem unique (hns : ¬ ∃ k : ℕ, n = k^2)
    (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < b i) (hh : H x = 16) (hg : H b = 16)
    (he : ∀ i, action M x i = Real.sqrt n * x i)
    (hf : ∀ i, action M b i = Real.sqrt n * b i) : x = b :=
  (build_eq hns hx hh he).symm.trans (build_eq hns hy hg hf)

end Rep
end EP634.Structure
end
