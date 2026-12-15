import EP634.FanBound
import EP634.FanGeometry
import EP634.FanSimilar
import EP634.FanIdentities
import EP634.FanTable

/-! Glue the selected corner order to the boundary row, and express
both triples at a common scale for taking sines. -/
noncomputable section
namespace EP634.Fan
open EP634.Plane EP634.Plane.Turn EP634.Code EP634.Structure EP634.Heron

variable {n : ℕ} {x b a y : Shape}

theorem similar_of_match (h : ValidShape n x b)
    (hmatch : ∃ e : Equiv.Perm (Fin 3), ∀ i, y i = a (e i))
    (hx : ∃ c : ℝ, 0 < c ∧ ∀ i, x i = c * Real.sin (a i))
    (hb : ∃ d : ℝ, 0 < d ∧ ∀ i, b i = d * Real.sin (y i)) :
    Rep.Similar n x b := by
  obtain ⟨e,he'⟩ := hmatch
  obtain ⟨c,hc,hx⟩ := hx
  obtain ⟨d,hd,hb⟩ := hb
  let t := d/c
  have ht : 0 < t := div_pos hd hc
  have hh (i) : b i = t * x (e i) := by
    rw [hb,hx,he',← mul_assoc,div_mul_cancel₀ d hc.ne']
  have hs : H b = t^4 * H (x ∘ e) := by
    rw [funext hh]
    simp only [H,Function.comp_apply]
    ring
  obtain ⟨h₁,h₂,_⟩ := constraint h
  rw [Relabel.perm_H,h₁,h₂] at hs
  have heq : (t^2)^2 = (n:ℝ)^2 := by linarith
  have hsq : t^2 = n := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp heq with hp|hp
    · exact hp
    · linarith [sq_nonneg t,Nat.cast_nonneg (α:=ℝ) n]
  have hrt : Real.sqrt n = t := by rw [← hsq, Real.sqrt_sq ht.le]
  exact ⟨e,fun i => by rw [hrt,hh]⟩

theorem exterior (h : ValidShape n x b) (e f : Equiv.Perm (Fin 3)) :
    ∃ m : Fin 3 → ℕ, (∑ j, m j) ≤ n ∧
      b (f 0) = ∑ j, (m j : ℝ) * x (e j) := by
  obtain ⟨_,_,M,hM,rfl,_⟩ := constraint h
  obtain ⟨A,hA,rfl⟩ := Finset.mem_image.mp hM
  have he : eligible n A := (Finset.mem_filter.mp hA).2
  let m := fun j => (A (f 0) j).val
  refine ⟨m ∘ e,(Equiv.sum_comp e m).le.trans (he.2.1 (f 0)),?_⟩
  have hg := Equiv.sum_comp e (fun j => (m j : ℝ) * x j)
  simpa only [act,liftTable,Int.cast_natCast,Function.comp_apply,m] using hg.symm

theorem extract (e : Equiv.Perm (Fin 3)) (k : Kind)
    (hpos : ∀ i, 0 < a i) (ha : (∑ i, a i) = Real.pi)
    (he : relation (family k) (a (e 0)) (a (e 1)) (a (e 2))) :
    ∃ t r : ℝ, 0 < r ∧ ∀ j, model (family k) t j = r * Real.sin (a (e j)) := by
  have hs := (Equiv.sum_comp e a).trans ha
  rw [Fin.sum_univ_three] at hs
  have hs' := side_relation (hpos _) (hpos _) (hpos _) hs he
  obtain ⟨hu,hv,hw⟩ := sides_pos (hpos _) (hpos _) (hpos _) hs
  obtain ⟨t,d,hd,h₀,h₁,h₂⟩ := parameter hu hv hw hs'
  refine ⟨t,d⁻¹,inv_pos.mpr hd,fun j => ?_⟩
  rw [← div_eq_inv_mul,eq_div_iff hd.ne',mul_comm]
  fin_cases j <;> first | exact h₀.symm | exact h₁.symm | exact h₂.symm

theorem common_area {X Y : Shape} (e f : Equiv.Perm (Fin 3)) {r c d : ℝ}
    (hr : 0 < r) (hc : 0 < c) (hd : 0 < d)
    (hx : ∀ j, x (e j) = c/r * X j)
    (hb : ∀ j, b (f j) = d/r * Y j)
    (h : (∏ j,b j)*c = (n:ℝ)*(∏ j,x j)*d) :
    (d/r)^2 * (Y 0*Y 1*Y 2) = (n:ℝ)*(c/r)^2 * (X 0*X 1*X 2) := by
  rw [← Equiv.prod_comp f b,← Equiv.prod_comp e x,Fin.prod_univ_three,Fin.prod_univ_three] at h
  simp only [hx,hb] at h
  field_simp at h ⊢
  apply mul_left_cancel₀ (mul_pos hc hd).ne'
  linear_combination h

end EP634.Fan
end
