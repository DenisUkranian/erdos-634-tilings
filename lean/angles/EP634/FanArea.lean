import EP634.ShapeTables

/-! Sine normalizations of the area ratio and a single-side equation. -/
namespace EP634.Fan
open Real Heron

private theorem triangle_sine {a b c : ℝ} (hs : a + b + c = π) :
    sin c ^ 2 = sin a ^ 2 + sin b ^ 2 - 2 * sin a * sin b * cos c := by
  rw [show c = π-(a+b) by linarith,sin_pi_sub,cos_pi_sub,sin_add,cos_add]
  linear_combination (sin b)^2 * sin_sq_add_cos_sq a + (sin a)^2 * sin_sq_add_cos_sq b

private theorem area_factor {x a : Fin 3 → ℝ} {c : ℝ}
    (ha : ∑ i, a i = π) (hx : ∀ i, x i = c*sin (a i)) :
    H x * c^2 = 4 * (∏ j, x j)^2 := by
  rw [Fin.sum_univ_three] at ha
  have hl : (x 0)^2 + (x 1)^2 - (x 2)^2 = 2*x 0*x 1*cos (a 2) := by
    rw [hx 0,hx 1,hx 2]
    linear_combination -c^2 * triangle_sine ha
  have hh : H x = 4*(x 0*x 1)^2 - ((x 0)^2+(x 1)^2-(x 2)^2)^2 := by
    unfold H
    ring
  rw [hh,hl,Fin.prod_univ_three,hx 2]
  linear_combination -(4*(x 0*x 1*c)^2) * sin_sq_add_cos_sq (a 2)

theorem area_ratio {n : ℕ} {x b a y : Fin 3 → ℝ} {c d : ℝ}
    (hv : Code.ValidShape n x b) (ha : ∑ i, a i = Real.pi) (hy : ∑ i, y i = Real.pi)
    (hc : 0<c) (hd : 0<d) (hx : ∀ i, x i = c*Real.sin (a i))
    (hb : ∀ i, b i = d*Real.sin (y i)) :
    (∏ j,b j) * c = (n:ℝ)*(∏ j,x j)*d := by
  obtain ⟨hx₀,hb₀,_⟩ := Structure.constraint hv
  have ux := area_factor ha hx
  have ub := area_factor hy hb
  rw [hx₀] at ux
  rw [hb₀] at ub
  have px : 0 < ∏ j,x j := Finset.prod_pos (fun j _ => hv.2.1 j)
  have pb : 0 < ∏ j,b j := Finset.prod_pos (fun j _ => hv.2.2.1 j)
  apply (sq_eq_sq₀ (mul_pos pb hc).le
    (mul_nonneg (mul_nonneg (Nat.cast_nonneg _) px.le) hd.le)).mp
  linear_combination ((n:ℝ)^2*d^2/4)*ux - (c^2/4)*ub

theorem area_gate {n : ℕ} {x b X Y : Fin 3 → ℝ} {r s L g h : ℝ}
    (hv : Code.ValidShape n x b) (e f : Equiv.Perm (Fin 3))
    (hr : 0<r) (hs : 0<s) (hx : ∀ j,x (e j) = r*X j) (hb : ∀ j,b (f j) = s*Y j)
    (hL : b (f 0) = r*L) (heq : h * (X 0*X 1*X 2) * Y 0 = g * Y 1 * Y 2)
    (harea : s^2*(Y 0*Y 1*Y 2) = (n:ℝ)*r^2*(X 0*X 1*X 2)) :
    h*L^2 - (n:ℝ)*g = 0 := by
  have hp (i) : 0 < X i := by
    have h' := hv.2.1 (e i)
    rw [hx] at h'
    exact pos_of_mul_pos_right h' hr.le
  have hq : 0 < Y 0 := by
    have h' := hv.2.2.1 (f 0)
    rw [hb] at h'
    exact pos_of_mul_pos_right h' hs.le
  apply mul_left_cancel₀ (mul_pos (mul_pos (sq_pos_of_pos hr)
    (mul_pos (mul_pos (hp 0) (hp 1)) (hp 2))) hq).ne'
  rw [mul_zero]
  have he : (r*L)^2 = (s*Y 0)^2 := congrArg (· ^ 2) (hL.symm.trans (hb 0))
  linear_combination Y 0 * (h*(X 0*X 1*X 2)*he + g*harea + s^2*Y 0*heq)

end EP634.Fan
