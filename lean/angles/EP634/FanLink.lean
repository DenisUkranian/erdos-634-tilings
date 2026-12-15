import EP634.FanBridge
import EP634.FanArea
import EP634.FanIdentities

/-! A single bounded exterior row suffices regardless of the number of tiles. -/
noncomputable section
namespace EP634.Fan
open EP634.Code EP634.Structure

variable {n : ℕ} {x b a y : Shape}

theorem fan_factor (k : Kind) {a b c t r : ℝ} (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hs : a+b+c=Real.pi) (hre : relation (family k) a b c) (hr : 0<r)
    (hx : model (family k) t = ![r*Real.sin a,r*Real.sin b,r*Real.sin c]) :
    let X := model (family k) t
    let Y := fun i => r*Real.sin (target k a b c i)
    (gh k t).2 * (X 0*X 1*X 2) * Y 0 = (gh k t).1 * Y 1 * Y 2 := by
  have hk : (family k = .sixty ∨ family k = .oneTwenty) ∨
      (family k = .group ∨ family k = .double ∨ family k = .right) := by
    cases k <;> simp [family]
  exact hk.elim (fun h => norm_eq h ha hb hc hs hre hr hx)
    (fun h => group_eq h ha hb hc hs hre hr hx)

theorem boundary_root (h : ValidShape n x b)
    (ha : ∀ i, 0 < a i) (has : (∑ i,a i) = Real.pi) (hys : (∑ i,y i) = Real.pi)
    (hxs : ∃ c : ℝ, 0 < c ∧ ∀ i, x i = c * Real.sin (a i))
    (hbs : ∃ d : ℝ, 0 < d ∧ ∀ i, b i = d * Real.sin (y i))
    (k : Kind) (e f : Equiv.Perm (Fin 3))
    (hre : relation (family k) (a (e 0)) (a (e 1)) (a (e 2)))
    (ht : ∀ i, y (f i) = target k (a (e 0)) (a (e 1)) (a (e 2)) i) :
    ∃ m : Fin 3 → ℕ, (∑ j,m j) ≤ n ∧ ∃ t s : ℝ, 0 < s ∧
      (∀ j, x (e j) = s * model (family k) t j) ∧ Polynomial.aeval t (gate n k m) = (0:ℝ) := by
  obtain ⟨c,hc,hx⟩ := hxs
  obtain ⟨d,hd,hb⟩ := hbs
  obtain ⟨m,hm,hmx⟩ := exterior h e f
  obtain ⟨t,r,hr,hrm⟩ := extract e k ha has hre
  let X := model (family k) t
  let Y := fun j => r*Real.sin (target k (a (e 0)) (a (e 1)) (a (e 2)) j)
  have x' (j) : x (e j) = c/r * X j := by
    rw [hx,show X j = _ from hrm j,← mul_assoc,div_mul_cancel₀ _ hr.ne']
  have b' (j) : b (f j) = d/r * Y j := by
    simp only [Y,hb,ht,← mul_assoc,div_mul_cancel₀ _ hr.ne']
  refine ⟨m,hm,t,c/r,div_pos hc hr,x',?_⟩
  have hs := (Equiv.sum_comp e a).trans has
  rw [Fin.sum_univ_three] at hs
  have hv : X = ![r*Real.sin (a (e 0)), r*Real.sin (a (e 1)), r*Real.sin (a (e 2))] := by
    funext i
    fin_cases i <;> first | exact hrm 0 | exact hrm 1 | exact hrm 2
  have hh := fan_factor k (ha _) (ha _) (ha _) hs hre hr hv
  have hp := common_area e f hr hc hd x' b' (area_ratio h has hys hc hd hx hb)
  have hL : b (f 0) = c/r * ∑ j,(m j:ℝ) * X j := by
    rw [hmx,Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [x',mul_left_comm]
  rw [gate_eval]
  exact area_gate h e f (div_pos hc hr) (div_pos hd hr) x' b' hL hh hp

end EP634.Fan
end
