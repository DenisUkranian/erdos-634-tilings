import EP634.FanFoldTwo
import EP634.FanTable
import EP634.SquarePermute

/-!
# The right-angle fold is the only exceptional family of that type

For a right tile the two normalized legs have product two. The free
ratio fixes those two lengths, and the two equal target angles then
determine the whole outer triangle up to scale. Area fixes its scale.
-/
noncomputable section
namespace EP634.Fan
open Heron Structure Real

def Folded (n : ℕ) (x b : Structure.Shape) : Prop :=
  ∃ (l : ℕ) (t : ℝ) (e f : Equiv.Perm (Fin 3)), 0 < l ∧ 0 < t ∧ n = 2*l^2 ∧
    (∀ i, x (e i) = foldTile t i) ∧ ∀ i, b (f i) = (l:ℝ)*foldTarget t i

private theorem legs {A B C : ℝ} (ha : 0 < A) (hb : 0 < B) (hc : 0 < C)
    (h : C^2 = A^2+B^2) (hH : H ![A,B,C] = 16) :
    ∃ t : ℝ, 0 < t ∧ A = √2*t⁻¹ ∧ B = √2*t ∧ C = √(2*(t^2+(t⁻¹)^2)) := by
  have hdr : H ![A,B,C] = 4*(A*B)^2 - (C^2 - (A^2+B^2))^2 := by
    simp [H]
    ring
  rw [hdr,h,sub_self] at hH
  have hm : A*B = 2 :=
    (sq_eq_sq₀ (mul_pos ha hb).le (by norm_num : (0:ℝ) ≤ 2)).mp (by linarith)
  let t := B/√2
  have ht : 0 < t := by unfold t; positivity
  have he : B = √2*t := (mul_div_cancel₀ B (show √(2:ℝ) ≠ 0 by positivity)).symm
  have hd : A = √2*t⁻¹ := by
    apply mul_right_cancel₀ hb.ne'
    rw [hm,he]
    calc
      _ = √2*√2*(t⁻¹*t) := by rw [Real.mul_self_sqrt (by norm_num),inv_mul_cancel₀ ht.ne',mul_one]
      _ = _ := by ring
  refine ⟨t,ht,hd,he,?_⟩
  rw [eq_comm,Real.sqrt_eq_iff_mul_self_eq_of_pos hc,← sq,h,he,hd,mul_pow,mul_pow,
    Real.sq_sqrt (by norm_num)]
  ring

private theorem target_scale {n l : ℕ} {b : Structure.Shape} {t s : ℝ} (hn : n = 2*l^2)
    (ht : 0 < t) (hs : 0 < s) (hb : H b = 16*(n:ℝ)^2)
    (f : Equiv.Perm (Fin 3)) (hf : ∀ i, b (f i) = s*foldTarget t i) :
    s = (l:ℝ) := by
  have hh : H (b ∘ f) = s^4 * H (foldTarget t) := by
    have h : b ∘ f = fun i => s*foldTarget t i := funext hf
    rw [h]
    simp only [H]
    ring
  rw [Relabel.perm_H,hb,(constraint (two_fold ht)).2.1,hn,Nat.cast_mul,
    Nat.cast_pow,Nat.cast_ofNat] at hh
  have he : s^4 = (l:ℝ)^4 := by linarith
  have he' : (s^2)^2 = ((l:ℝ)^2)^2 := by rw [← pow_mul,← pow_mul]; exact he
  exact (sq_eq_sq₀ hs.le (Nat.cast_nonneg _)).mp
    ((sq_eq_sq₀ (sq_nonneg _) (sq_nonneg _)).mp he')

theorem folded_of_match {n : ℕ} {x b a y : Structure.Shape} (h : Code.ValidShape n x b)
    (h2 : ∃ l : ℕ, n = 2*l^2) (e f : Equiv.Perm (Fin 3))
    (ha : ∀ i, 0 < a i) (has : ∑ i, a i = Real.pi)
    (hxsin : ∃ s : ℝ, 0 < s ∧ ∀ i, x i = s * Real.sin (a i))
    (hbsin : ∃ s : ℝ, 0 < s ∧ ∀ i, b i = s * Real.sin (y i))
    (hre : relation (family .fold) (a (e 0)) (a (e 1)) (a (e 2)))
    (ht : ∀ i, y (f i) = target .fold (a (e 0)) (a (e 1)) (a (e 2)) i) :
    Folded n x b := by
  obtain ⟨l,hl⟩ := h2
  obtain ⟨c,hc,hx⟩ := hxsin
  obtain ⟨d,hd,hb⟩ := hbsin
  have hlp : 0 < l := Nat.pos_of_ne_zero fun h0 => h.1.ne' (by simp [hl,h0])
  rw [← Equiv.sum_comp e a,Fin.sum_univ_three] at has
  change 2*(a (e 0)+a (e 1)) = Real.pi at hre
  have h₀ : a (e 2) = π/2 := by linarith
  have h₁ : sin (a (e 0)) = cos (a (e 1)) := by
    rw [show a (e 0) = π/2 - a (e 1) by linarith,sin_pi_div_two_sub]
  have h₂ : x (e 2) = c := by rw [hx,h₀,sin_pi_div_two,mul_one]
  have h₃ : x (e 2)^2 = x (e 0)^2+x (e 1)^2 := by
    rw [h₂,hx,hx,h₁,mul_pow,mul_pow,← mul_add,cos_sq_add_sin_sq,mul_one]
  have h₄ : H ![x (e 0),x (e 1),x (e 2)] = 16 := by
    rw [show ![x (e 0),x (e 1),x (e 2)] = x ∘ e by ext i; fin_cases i <;> rfl,
        Relabel.perm_H,(constraint h).1]
  obtain ⟨t,ht',hA,hB,hC⟩ := legs (h.2.1 _) (h.2.1 _) (h.2.1 _) h₃ h₄
  have hsa : 0 < sin (a (e 0)) := sin_pos_of_pos_of_lt_pi (ha _) (by linarith [ha (e 1),ha (e 2)])
  let s := d * sin (a (e 0)) / c
  have hs : 0 < s := div_pos (mul_pos hd hsa) hc
  have hf : ∀ i, b (f i) = s*foldTarget t i := by
    intro i
    rw [hb,ht]
    fin_cases i
    · change d * sin (a (e 0)) = s * √(2*(t^2+(t⁻¹)^2))
      rw [← hC,h₂]
      exact (div_mul_cancel₀ _ hc.ne').symm
    · change d * sin (a (e 0)) = s * √(2*(t^2+(t⁻¹)^2))
      rw [← hC,h₂]
      exact (div_mul_cancel₀ _ hc.ne').symm
    · change d * sin (2*a (e 1)) = s * (2*√2*t)
      rw [sin_two_mul,mul_assoc (2:ℝ) (√2) t,← hB,hx]
      unfold s
      rw [h₁]
      field_simp
      ring
  have hs' := target_scale hl ht' hs (constraint h).2.1 f hf
  refine ⟨l,t,(Equiv.swap 0 2).trans e,f,hlp,ht',hl,?_,hs' ▸ hf⟩
  intro i
  fin_cases i
  · exact hC
  · exact hB
  · exact hA

end EP634.Fan
end
