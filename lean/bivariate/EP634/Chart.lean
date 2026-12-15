import EP634.ShapeTables

/-! The projective chart is defined on all positive triples. The same projection
works simultaneously for all nonidentical boundary equations at each count. -/
noncomputable section
namespace EP634.Structure
open Heron Code
variable {n : ℕ} {x b : Shape}

def dir (n : ℕ) := direction n (curves n)
def budget (n : ℕ) := 4 * (n+11).choose 9

def linePoint (n : ℕ) (u v : ℝ) : Shape :=
  ![-v,1+((dir n).1:ℝ)*v,u/(1-u)+((dir n).2:ℝ)*v]

def proj (n : ℕ) (x : Shape) : ℝ :=
  let a := x 1 + ((dir n).1:ℝ)*x 0
  let b := x 2 + ((dir n).2:ℝ)*x 0
  b / (a + b)

def rescale (w : Shape) : Shape :=
  fun i => Real.sqrt (Real.sqrt (16 / H w)) * w i

def point (n : ℕ) (M : Four.Mat) (u v : ℝ) : Shape × Shape :=
  let x := rescale (linePoint n u v)
  (x,act M x)

theorem pencil_spec (n : ℕ) :
    1 ≤ (dir n).1 ∧ (dir n).1 ≤ budget n+1 ∧
    1 ≤ (dir n).2 ∧ (dir n).2 ≤ budget n+1 ∧
    ∀ M ∈ curves n, ∀ u : ℝ, ∃ f : Finset ℝ, f.card ≤ 4 ∧
      ∀ v, defect n M (linePoint n u v) = 0 ↔ v ∈ f := by
  obtain ⟨h₁,h₂,h₃,h₄,h⟩ := search_pencil n (curves n) (proper_nonzero _ _)
  have hl : 4 * (curves n).card + 1 ≤ budget n+1 :=
    Nat.succ_le_succ (Nat.mul_le_mul_left _ (curves_bound n))
  exact ⟨h₁,h₂.trans hl,h₃,h₄.trans hl,fun M hm u => h M hm (u/(1-u))⟩

private theorem recover_scale (x : Shape) (hh : H x = 16) {a : ℝ} (ha : 0 < a) :
    rescale (fun i => a⁻¹ * x i) = x := by
  have he : H (fun i => a⁻¹ * x i) = (a⁻¹)^4 * H x := by unfold H; ring
  have hd : 16 / H (fun i => a⁻¹ * x i) = a^4 := by
    rw [he,hh]
    field_simp
  funext i
  rw [rescale,hd,show a^4 = (a^2)^2 by ring, Real.sqrt_sq (sq_nonneg _),
    Real.sqrt_sq ha.le,← mul_assoc,mul_inv_cancel₀ ha.ne',one_mul]

theorem chart (hx : ∀ i, 0 < x i) (hh : H x = 16) {M : Four.Mat}
    (hz : defect n M x = 0) :
    0 < proj n x ∧ proj n x < 1 ∧
    ∃ v : ℝ, -1 < v ∧ v < 0 ∧ defect n M (linePoint n (proj n x) v) = 0 ∧
      point n M (proj n x) v = (x, act M x) := by
  let t : ℝ := (dir n).1
  let s : ℝ := (dir n).2
  let a := x 1 + t*x 0
  let c := x 2 + s*x 0
  have ha : 0 < a := add_pos_of_pos_of_nonneg (hx 1)
    (mul_nonneg (Nat.cast_nonneg _) (hx 0).le)
  have hc : 0 < c := add_pos_of_pos_of_nonneg (hx 2)
    (mul_nonneg (Nat.cast_nonneg _) (hx 0).le)
  have ht : 1 ≤ t := by unfold t; exact_mod_cast (pencil_spec n).1
  have hax : x 0 < a := (le_mul_of_one_le_left (hx 0).le ht).trans_lt
    (lt_add_of_pos_left _ (hx 1))
  have hac := add_pos ha hc
  let u := proj n x
  have hu : u < 1 := (div_lt_one hac).mpr (lt_add_of_pos_left _ ha)
  have hfrac : u / (1-u) = c / a := by
    change c/(a+c) / (1-c/(a+c)) = c/a
    rw [show 1-c/(a+c) = a/(a+c) by field_simp]
    field_simp
  let v := -x 0 / a
  refine ⟨div_pos hc hac,hu,v,(lt_div_iff₀ ha).mpr (by linarith),
    div_neg_of_neg_of_pos (neg_neg_of_pos (hx 0)) ha,?_⟩
  have he : linePoint n u v = fun i => a⁻¹ * x i := by
    ext i
    fin_cases i
    · change -(-x 0/a) = a⁻¹ * x 0
      ring
    · change 1+t*(-x 0/a) = a⁻¹*x 1
      field_simp
      unfold a
      ring
    · change u/(1-u)+s*(-x 0/a) = a⁻¹*x 2
      rw [hfrac]
      unfold c
      ring
  change defect n M (linePoint n u v) = 0 ∧ point n M u v = _
  rw [point,he,defect_homogeneous,hz,mul_zero,recover_scale _ hh ha]
  exact ⟨rfl,rfl⟩

end EP634.Structure
end
