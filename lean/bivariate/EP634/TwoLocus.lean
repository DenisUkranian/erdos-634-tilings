import EP634.TwoCurve

/-!
# Each chart equation has a traversal-independent obstruction

The equation passes both signs of the normalized scale through a real
quadratic norm. It is nonnegative and dominates a rescaled fourth power
of the Heron defect. For nonsquare n this obstruction is always nonzero
and has total degree at most 24.
-/
noncomputable section
namespace EP634.Two
open Heron MvPolynomial
open EP634.Three (q3 P3)

variable (n : ℕ) (M : Four.Mat) (σ : Equiv.Perm (Fin 3)) (p : Four.P7) (b : Fin 2 → ℝ)

private def point (σ : Equiv.Perm (Fin 3)) (b : Fin 2 → ℝ) (d : ℝ) (i : Fin 3) :=
  d * vertex σ b i

private theorem q3_residual (x : Fin 3 → ℝ) :
    (H (act M x) - 16 * (n:ℝ)^2)^2 ≤ ev x (q3 n M p) := by
  rw [Three.q3_eq,Three.q3R]
  simp only [map_add,map_pow,map_sub,map_ofNat,map_mul,map_natCast,ev_heron_act]
  have hh : (fun i => ev x (X i)) = x := funext (eval₂Hom_X' _ _)
  rw [hh]
  exact le_add_of_nonneg_left (add_nonneg (sq_nonneg _) (sq_nonneg _))

private theorem scaled (d : ℝ) (hd : K b * d^2 = 1) :
    ev b (locus n M σ) ^ 2 ≤ K b ^ 4 * ev (point σ b d) (q3 n M p) := by
  have h₁ : K b ^ 2 * d ^ 4 = 1 := by
    rw [show d^4 = (d^2)^2 by ring, ← mul_pow, hd, one_pow]
  have h₂ : H (point σ b d) = 16 := by
    have he : H (point σ b d) = d^4 * H (vertex σ b) := by unfold point H; ring
    rw [he,H_vertex]
    linear_combination 16*h₁
  have he : ev b (locus n M σ) = K b^2 * (H (act M (point σ b d)) - 16*(n:ℝ)^2) := by
    rw [ev_locus]
    have hh : H (act M (point σ b d)) - 16*(n:ℝ)^2 = defect n M (point σ b d) := by
      rw [defect,h₂,mul_comm (16:ℝ)]
    rw [hh]
    unfold point
    rw [defect_homogeneous,← mul_assoc,h₁,one_mul]
  rw [he,mul_pow,← pow_mul]
  exact mul_le_mul_of_nonneg_left (q3_residual n M p _) (pow_nonneg (K_pos b).le _)

private theorem norm_formula (f : P3) (d : ℝ) (hd : K b * d^2 = 1) :
    ev b (q2 σ f) =
      K b ^ (2*(f.totalDegree/2)+1) *
      (ev (point σ b d) f * ev (point σ b (-d)) f) := by
  have hd' : K b * (-d)^2 = 1 := by rw [neg_sq,hd]
  rw [q2_eq,q2R,map_sub,map_mul,ev_K,map_pow,map_pow]
  calc
    _ = K b * ((ev b (part σ f 0) + d * ev b (part σ f 1)) *
          (ev b (part σ f 0) + (-d) * ev b (part σ f 1))) := by
      linear_combination (ev b (part σ f 1))^2 * hd
    _ = _ := by
      rw [← parity σ f b d hd, ← parity σ f b (-d) hd', pow_succ, pow_mul',
        sq]
      unfold point
      ring

theorem residual_bound :
    K b ^ (2*((q3 n M p).totalDegree/2)+1) * (ev b (locus n M σ)) ^ 4 ≤
    K b ^ 8 * ev b (q2 σ (q3 n M p)) := by
  let d := (Real.sqrt (K b))⁻¹
  have hd : K b * d^2 = 1 := by
    unfold d
    rw [inv_pow,Real.sq_sqrt (K_pos b).le,mul_inv_cancel₀ (K_pos b).ne']
  have hp := scaled n M σ p b d hd
  have hm := scaled n M σ p b (-d) (by rw [neg_sq,hd])
  have bound := mul_le_mul hp hm (sq_nonneg _) ((sq_nonneg _).trans hp)
  rw [norm_formula σ b _ d hd, mul_left_comm (K b ^ 8)]
  apply mul_le_mul_of_nonneg_left _ (pow_nonneg (K_pos b).le _)
  convert bound using 1 <;> ring

theorem nonnegative : 0 ≤ ev b (q2 σ (q3 n M p)) := by
  have hk := K_pos b
  have h := residual_bound n M σ p b
  exact nonneg_of_mul_nonneg_right (le_trans (by positivity) h) (by positivity)

theorem locus_zero (h : ev b (q2 σ (q3 n M p)) = 0) : ev b (locus n M σ) = 0 := by
  have he := residual_bound n M σ p b
  rw [h,mul_zero] at he
  have hk := K_pos b
  have hzero := (mul_pos_iff_of_pos_left (pow_pos hk _)).not.mp (not_lt.mpr he)
  by_contra hn
  apply hzero
  rw [show 4 = 2 * 2 from rfl,pow_mul]
  exact sq_pos_of_pos (sq_pos_of_ne_zero hn)

theorem locus_spec (hn : 0 < n) (hs : ¬∃ k : ℕ, n = k^2) :
    locus n M σ ≠ 0 ∧ (locus n M σ).totalDegree ≤ 24 ∧ q2 σ (q3 n M p) ≠ 0 ∧
    ∀ b : Fin 2 → ℝ, 0 ≤ ev b (q2 σ (q3 n M p)) ∧
      (ev b (q2 σ (q3 n M p)) = 0 → ev b (locus n M σ) = 0) := by
  obtain ⟨b,hb⟩ := locus_ne n M σ hn hs
  refine ⟨?_,locus_degree n M σ,?_,fun u => ⟨nonnegative n M σ p u,locus_zero n M σ p u⟩⟩
  · intro hz
    exact hb (by rw [hz,map_zero])
  · intro hz
    exact hb (locus_zero n M σ p b (by rw [hz,map_zero]))

end EP634.Two
end
