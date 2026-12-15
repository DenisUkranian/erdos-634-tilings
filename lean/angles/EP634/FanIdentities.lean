import EP634.FanGate
import EP634.FanConic
import EP634.FanSimilar

/-!
The equations for the charts, trigonometry, and corner partitions share
pattern matchers. We keep their proofs together so Lean generates each
private matcher equation in one module, including for kernel replay.
-/

/- FanSides -/
/-! A common sine identity gives the conics for both variable-angle families. -/
namespace EP634.Fan
open Real

private theorem sine_difference (u v : ℝ) :
    sin u ^ 2 - sin v ^ 2 = sin (u+v) * sin (u-v) := by
  rw [sin_add,sin_sub]
  linear_combination sin v ^ 2 * sin_sq_add_cos_sq u - sin u ^ 2 * sin_sq_add_cos_sq v

private theorem sine_cosine_rule {a b c : ℝ} (hs : a+b+c=π) :
    sin c ^ 2 = sin a ^ 2 + sin b ^ 2 - 2 * sin a * sin b * cos c := by
  rw [show c = π-(a+b) by linarith, sin_pi_sub, cos_pi_sub, sin_add, cos_add]
  linear_combination sin b ^ 2 * sin_sq_add_cos_sq a + sin a ^ 2 * sin_sq_add_cos_sq b

theorem sides_pos {a b c : ℝ} (ha : 0<a) (hb : 0<b) (hc : 0<c) (hs : a+b+c=π) :
    0 < sin a ∧ 0 < sin b ∧ 0 < sin c :=
  ⟨sin_pos_of_pos_of_lt_pi ha (by linarith),sin_pos_of_pos_of_lt_pi hb (by linarith),
    sin_pos_of_pos_of_lt_pi hc (by linarith)⟩

theorem side_relation {a b c : ℝ} (_ha : 0<a) (_hb : 0<b) (_hc : 0<c)
    (hs : a+b+c=π) {k : Family} (h : relation k a b c) :
    let A := sin a
    let B := sin b
    let C := sin c
    conic k A B C := by
  have hc := sine_cosine_rule hs
  have hd := sine_difference c a
  cases k <;> simp only [relation,conic] at h ⊢
  · have h' : cos c = 1/2 := by rw [show c = π/3 by linarith,cos_pi_div_three]
    rw [h'] at hc
    linarith
  · have h' : cos c = -(1/2) := by
      rw [show c = π-π/3 by linarith,cos_pi_sub,cos_pi_div_three]
    rw [h'] at hc
    linarith
  · rw [show c+a = π-b by linarith,show c-a = a by linarith,sin_pi_sub] at hd
    linarith
  · rw [show c+a = π-b by linarith,show c-a = π-c by linarith,sin_pi_sub,sin_pi_sub] at hd
    linarith
  · have h' : cos c = 0 := by rw [show c = π/2 by linarith,cos_pi_div_two]
    rw [h'] at hc
    linarith
  · rw [h]

end EP634.Fan

/- FanParam -/
/-!
# Each conic has a one-parameter chart covering all positive side triples

For the fixed-angle cases one can draw the line of slope t = (c-b)/a
through the point (0,1,1). The positivity argument also covers c < b.
-/
namespace EP634.Fan

private theorem circle_param {a b c σ : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hσ : -2 < σ) (hσ' : σ < 2)
    (h : c^2 = a^2+b^2+σ*a*b) :
    ∃ t r : ℝ, 0 < r ∧ a = r*(2*t-σ) ∧ b = r*(1-t^2) ∧ c = r*(1+t^2-σ*t) := by
  have hu : c < a+b := by
    have h₁ := mul_pos (mul_pos (sub_pos.mpr hσ') ha) hb
    nlinarith
  have hl : b-a < c := by
    have h₁ := mul_pos (mul_pos (sub_pos.mpr hσ) ha) hb
    nlinarith
  let t := (c-b)/a
  have lt : -1 < t := (lt_div_iff₀ ha).mpr (by linarith)
  have ut : t < 1 := (div_lt_iff₀ ha).mpr (by linarith)
  have ht : 0 < 1-t^2 := by nlinarith [mul_pos (sub_pos.mpr ut) (sub_pos.mpr lt)]
  have e : a*(1-t^2) = b*(2*t-σ) := by
    dsimp only [t]
    field_simp
    linear_combination -a^2*h
  have f : a = b / (1-t^2) * (2*t-σ) := by
    rw [div_mul_eq_mul_div,eq_div_iff ht.ne']
    exact e
  have g : c = b + a*t := by
    rw [show a*t = c-b from mul_div_cancel₀ _ ha.ne']
    ring
  have hb' : b = b / (1-t^2) * (1-t^2) := (div_mul_cancel₀ _ ht.ne').symm
  refine ⟨t,b/(1-t^2),div_pos hb ht,f,hb',?_⟩
  linear_combination g + t*f + hb'

theorem parameter {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    {k : Family} (h : conic k a b c) :
    ∃ t r : ℝ, 0 < r ∧ a = r*(model k t 0) ∧ b = r*(model k t 1) ∧ c = r*(model k t 2) := by
  cases k <;> simp only [conic] at h
  · have g := circle_param (σ := -1) ha hb hc (by norm_num) (by norm_num) (by linarith)
    simpa [model] using g
  · have g := circle_param (σ := 1) ha hb hc (by norm_num) (by norm_num) (by linarith)
    simpa [model] using g
  · refine ⟨c/a,a,ha,?_,?_,?_⟩
    · simp [model]
    · simp [model]
      field_simp
      linear_combination -a*h
    · simp [model,mul_div_cancel₀ _ ha.ne']
  · refine ⟨a/c,c,hc,?_,?_,?_⟩
    · simp [model,mul_div_cancel₀ _ hc.ne']
    · simp [model]
      field_simp
      linear_combination c*h
    · simp [model]
  · have g := circle_param (σ := 0) ha hb hc (by norm_num) (by norm_num) (by linarith)
    simpa [model] using g
  · exact ⟨c/a,a,ha,by simp [model],by simp [model,h],by simp [model,mul_div_cancel₀ _ ha.ne']⟩

end EP634.Fan

/- FanNorm -/
/-!
# The seven rows with a sixty- or one-hundred-twenty-degree tile angle

All identities use the same circumdiameter for the tile and for the
auxiliary triple of target sines.
-/
namespace EP634.Fan
open Real

private theorem norm_sum {a b : ℝ} (h : 3*(a+b) = π) :
    sin (2*a+b) = sin a + sin b := by
  have h₁ : 2*a+b = π/3+a := by linarith
  have h₂ : b = π/3-a := by linarith
  rw [h₁,h₂,sin_add,sin_sub,cos_pi_div_three]
  ring

private theorem norm_cos {a b c r u v w : ℝ} (hs : a+b+c=π)
    (h : 3*(a+b) = π) (hu : r*sin a = u) (hv : r*sin b = v) (hw : r*sin c = w) :
    2*w*cos a = 2*v+u := by
  have hx : sin (a+b) = sin c := by rw [show a+b=π-c by linarith,sin_pi_sub]
  have e : 2*sin (a+b)*cos a = sin (2*a+b) + sin b := by
    have ep := sin_add (a+b) a
    have em := sin_sub (a+b) a
    rw [show a+b+a=2*a+b by ring] at ep
    rw [show a+b-a=b by ring] at em
    linear_combination -ep - em
  rw [hx,norm_sum h] at e
  rw [← hu,← hv,← hw]
  linear_combination r*e

private theorem norm_double {a r u v w : ℝ}
    (hu : r*sin a = u) (hc : 2*w*cos a = 2*v+u) (hw : w ≠ 0) :
    r*sin (2*a) = u*(2*v+u)/w := by
  rw [sin_two_mul,eq_div_iff hw,← hc,← hu]
  ring

private theorem norm_triple {a r u v w : ℝ}
    (hu : r*sin a = u) (hc : 2*w*cos a = 2*v+u) (hw : w ≠ 0)
    (he : w^2 = u^2+u*v+v^2) :
    r*sin (3*a) = 3*u*v*(u+v)/w^2 := by
  have ht : sin (3*a) = sin a * ((2*cos a)^2 - 1) := by
    rw [sin_three_mul]
    linear_combination -4*sin a * sin_sq_add_cos_sq a
  rw [ht,← mul_assoc,hu,eq_div_iff (pow_ne_zero _ hw)]
  calc
    _ = u*((2*w*cos a)^2 - w^2) := by ring
    _ = _ := by rw [hc,he]; ring

theorem norm_eq {k : Kind} (hk : family k = .sixty ∨ family k = .oneTwenty)
    {a b c t r : ℝ} (ha : 0<a) (hb : 0<b) (hc : 0<c) (hs : a+b+c=Real.pi)
    (hre : relation (family k) a b c) (hr : 0<r)
    (hx : model (family k) t = ![r*Real.sin a,r*Real.sin b,r*Real.sin c]) :
    let X := model (family k) t
    let Y := fun i => r*Real.sin (target k a b c i)
    (gh k t).2 * (X 0*X 1*X 2) * Y 0 = (gh k t).1 * Y 1 * Y 2 := by
  have he : r*sin (a+b) = r*sin c := by
    rw [show a+b=π-c by linarith,sin_pi_sub]
  rcases hk with hk|hk
  · have ht : k = .e60 := by cases k <;> simp_all only [family,reduceCtorEq]
    subst k
    have hw : r*sin c = 1+t^2+t := (congrFun hx 2).symm
    simp [gh,model,target,family,hw]
  · rw [hk] at hre hx
    change 3*(a+b)=π at hre
    let u := 2*t-1
    let v := 1-t^2
    let w := 1+t^2-t
    have hu : r*sin a = u := (congrFun hx 0).symm
    have hv : r*sin b = v := (congrFun hx 1).symm
    have hw : r*sin c = w := (congrFun hx 2).symm
    have hw' : w ≠ 0 :=
      hw ▸ (mul_pos hr (sin_pos_of_pos_of_lt_pi hc (by linarith))).ne'
    have h' : 3*(b+a)=π := by rw [add_comm, hre]
    have hca := norm_cos hs hre hu hv hw
    have hcb := norm_cos (by linarith : b+a+c=π) h' hv hu hw
    have h2a := norm_double hu hca hw'
    have h2b := norm_double hv hcb hw'
    have h3a := norm_triple hu hca hw' (by unfold w u v; ring)
    have h₁ : r*sin (2*a+b) = u+v := by rw [norm_sum hre, mul_add, hu, hv]
    have h₂ : r*sin (a+2*b) = u+v := by rw [add_comm, norm_sum h', mul_add, hu, hv,add_comm]
    have h₃ : sin (3*a+b) = sin (2*b) := by rw [show 3*a+b=π-2*b by linarith,sin_pi_sub]
    have htu : 2*t-1=u := rfl
    have htv : 1-t^2=v := rfl
    have htw : 1+t^2-t=w := rfl
    clear_value u v w
    cases k <;> simp [family] at hk
    all_goals
      simp [gh,target,family,model,htu,htv,htw,he,hw,h₁,h₂,h₃,h2a,h2b,h3a,hv]
      <;> (try field_simp)
      <;> ring

end EP634.Fan

/- FanGroup -/
/-!
# Area factors for the two varying-angle families and the right angle

The side coordinates in the model and the sines of the target angles use
the same scale r. Each equation singles out the first target side.
-/
namespace EP634.Fan
open Real

private theorem shifted (r a b : ℝ) :
    r*sin (2*a+b)+r*sin b = 2*(r*sin (a+b))*cos a := by
  have e : sin (2*a+b)+sin b = 2*sin (a+b)*cos a := by
    conv_lhs =>
      lhs
      rw [show 2*a+b = a+b+a by ring,sin_add]
    conv_lhs =>
      rhs
      rw [show b = a+b-a by ring,sin_sub]
    ring
  linear_combination r*e

private theorem sine_group {a b c t r : ℝ}
    (hs : a+b+c=π) (hre : 3*a+2*b=π)
    (hx : model .group t = ![r*sin a,r*sin b,r*sin c]) :
    r*sin a = t ∧ r*sin b = 1-t^2 ∧ r*sin (a+b) = 1 ∧
    r*sin (2*a) = t*(2-t^2) ∧ r*sin (a+2*b) = t*(2-t^2) ∧
    r*sin (2*b) = (1-t^2)*t*(3-t^2) ∧ r*sin (3*a) = (1-t^2)*t*(3-t^2) := by
  have h₁ : r*sin a = t := (congrFun hx 0).symm
  have h₂ : r*sin b = 1-t^2 := (congrFun hx 1).symm
  have h₃ : r*sin c = 1 := (congrFun hx 2).symm
  have h₄ : r*sin (a+b) = 1 := by
    rw [show a+b=π-c by linarith,sin_pi_sub,h₃]
  have h₅ := shifted r a b
  rw [show 2*a+b=c by linarith,h₃,h₂,h₄] at h₅
  have da : r*sin (2*a) = t*(2-t^2) := by
    rw [sin_two_mul]
    linear_combination 2*cos a*h₁ - t*h₅
  have da' : r*sin (a+2*b) = t*(2-t^2) := by
    rw [show a+2*b=π-2*a by linarith,sin_pi_sub,da]
  have h₆ := shifted r b a
  rw [show 2*b+a=a+2*b by ring,da',h₁,add_comm b a,h₄] at h₆
  have db : r*sin (2*b) = (1-t^2)*t*(3-t^2) := by
    rw [sin_two_mul]
    linear_combination 2*cos b*h₂ - (1-t^2)*h₆
  refine ⟨h₁,h₂,h₄,da,da',db,?_⟩
  rw [show 3*a=π-2*b by linarith,sin_pi_sub,db]

private theorem sine_double {a b c t r : ℝ}
    (hs : a+b+c=π) (hx : model .double t = ![r*sin a,r*sin b,r*sin c]) :
    r*sin a = 1 ∧ r*sin (a+b) = t := by
  refine ⟨(congrFun hx 0).symm,?_⟩
  rw [show a+b=π-c by linarith,sin_pi_sub]
  exact (congrFun hx 2).symm

private theorem sine_fold {a b c t r : ℝ}
    (hs : a+b+c=π) (hre : 2*(a+b)=π)
    (hx : model .right t = ![r*sin a,r*sin b,r*sin c]) :
    r*sin a = 2*t ∧ (1+t^2)*(r*sin (2*b)) = 2*(2*t)*(1-t^2) := by
  have h₁ : r*sin a = 2*t := (congrFun hx 0).symm
  have h₂ : r*sin b = 1-t^2 := (congrFun hx 1).symm
  have h₃ : r*sin c = 1+t^2 := (congrFun hx 2).symm
  rw [show c=π/2 by linarith,sin_pi_div_two,mul_one] at h₃
  have he : cos b = sin a := by rw [show b=π/2-a by linarith,cos_pi_div_two_sub]
  refine ⟨h₁,?_⟩
  rw [sin_two_mul,he,← h₃,← h₁,← h₂]
  ring

theorem group_eq {k : Kind}
    (hk : family k = .group ∨ family k = .double ∨ family k = .right)
    {a b c t r : ℝ} (_ha : 0<a) (_hb : 0<b) (_hc : 0<c) (hs : a+b+c=π)
    (hre : relation (family k) a b c) (_hr : 0<r)
    (hx : model (family k) t = ![r*sin a,r*sin b,r*sin c]) :
    let X := model (family k) t
    let Y := fun i => r*sin (target k a b c i)
    (gh k t).2 * (X 0*X 1*X 2) * Y 0 = (gh k t).1 * Y 1 * Y 2 := by
  cases k <;> simp [family,relation] at hk hre hx
  all_goals simp [family,model,target,gh]
  all_goals first
    | obtain ⟨p,q,u,v,w,d,e⟩ := sine_group hs hre hx
      simp only [p,q,u,v,w,d,e]
      ring
    | obtain ⟨p,q⟩ := sine_double hs hx
      simp only [p,q]
      ring
    | obtain ⟨p,q⟩ := sine_fold hs hre hx
      rw [p]
      linear_combination -(1+t^2)*(2*t)*q

end EP634.Fan

/- FanSix -/
/-!
# A nonzero sextic for one side of the target

At each type except the right-angle fold, a rational test point gives
opposite signs in the two area factors. A polynomial identity in the
fold case forces twice a square by evaluation at zero.
-/
noncomputable section
namespace EP634.Fan
open Polynomial

theorem model_degree (k : Family) (j : Fin 3) :
    (model k (X:ℤ[X]) j).natDegree ≤ 2 := by
  cases k <;> fin_cases j <;> simp only [model, Fin.zero_eta, Fin.mk_one,
    show (⟨2, by decide⟩ : Fin 3) = 2 by rfl, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_fin_one] <;> compute_degree!
  · change (1 + X^2 + X : ℤ[X]).natDegree ≤ 2
    compute_degree!
  · change (1 + X^2 - X : ℤ[X]).natDegree ≤ 2
    compute_degree!
  · change (1 + X^2 : ℤ[X]).natDegree ≤ 2
    compute_degree!

private theorem gh_degree (k : Kind) :
    (gh k (X:ℤ[X])).1.natDegree ≤ 4 ∧ (gh k (X:ℤ[X])).2.natDegree ≤ 2 := by
  cases k <;> simp only [gh] <;> constructor <;> compute_degree!

theorem gate_degree (n : ℕ) (k : Kind) (m : Fin 3 → ℕ) :
    (gate n k m).natDegree ≤ 6 := by
  have hs : (∑ j,(m j:ℤ[X])*model (family k) (X:ℤ[X]) j).natDegree ≤ 2 := by
    refine natDegree_sum_le_of_forall_le _ _ (fun i _ => natDegree_mul_le.trans ?_)
    rw [natDegree_natCast,zero_add]
    exact model_degree _ _
  obtain ⟨hg,hh⟩ := gh_degree k
  refine (natDegree_sub_le _ _).trans (max_le (natDegree_mul_le.trans
    (Nat.add_le_add hh (natDegree_pow_le.trans (Nat.mul_le_mul_left 2 hs))))
    (natDegree_mul_le.trans ?_))
  rw [natDegree_natCast,zero_add]
  exact hg.trans (by decide)

theorem model_eval (k : Family) (t : ℝ) (j : Fin 3) :
    aeval t (model k (X:ℤ[X]) j) = model k t j := by
  cases k <;> fin_cases j <;> simp [model,map_ofNat]

private theorem gh_eval (k : Kind) (t : ℝ) :
    aeval t (gh k (X:ℤ[X])).1 = (gh k t).1 ∧
    aeval t (gh k (X:ℤ[X])).2 = (gh k t).2 := by
  cases k <;> simp [gh,map_ofNat]

theorem gate_eval (n : ℕ) (k : Kind) (m : Fin 3 → ℕ) (t : ℝ) :
    aeval t (gate n k m) = (gh k t).2 * (∑ j,(m j:ℝ)*model (family k) t j)^2 -
      (n:ℝ)*(gh k t).1 := by
  simp only [gate,map_sub,map_mul,map_natCast,map_sum,map_pow,model_eval,
    (gh_eval k t).1,(gh_eval k t).2]

def testPoint (k : Kind) : ℝ :=
  match k with
  | .e60 => 2
  | .e120 => 0
  | .f1 | .i120 => 1/3
  | .f2 => 0
  | .f3 => 1/4
  | .f4 => -1/4
  | .w | .beta | .theta => 2
  | .alpha => 5/4
  | .other => 3/2
  | .dbl | .fold => 0

theorem testPoint_neg (k : Kind) (h : k ≠ .fold) :
    (gh k (testPoint k)).1 * (gh k (testPoint k)).2 < 0 := by
  cases k <;> norm_num [testPoint,gh] at *

theorem gate_ne_of {n : ℕ} (hn : 0<n) (k : Kind) (m : Fin 3 → ℕ)
    (h2 : k = .fold → ¬ ∃ l : ℕ, n = 2*l^2) : gate n k m ≠ 0 := by
  intro he
  have hz (t : ℝ) :
      (gh k t).2 * (∑ j,(m j:ℝ)*model (family k) t j)^2 = (n:ℝ)*(gh k t).1 :=
    sub_eq_zero.mp ((gate_eval n k m t).symm.trans (by rw [he,map_zero]))
  by_cases hk : k = .fold
  · subst k
    have hf := hz 0
    change 2 * (∑ j, (m j:ℝ)*model .right (0:ℝ) j)^2 = (n:ℝ)*((1+(0:ℝ)^2)^2) at hf
    rw [Fin.sum_univ_three] at hf
    change 2 * ((m 0:ℝ)*(2*0)+(m 1:ℝ)*(1-(0:ℝ)^2)+(m 2:ℝ)*(1+(0:ℝ)^2))^2 = _ at hf
    norm_num at hf
    exact h2 rfl ⟨m 1+m 2,by exact_mod_cast hf.symm⟩
  · let t := testPoint k
    have hn' : 0 < (n:ℝ) := by exact_mod_cast hn
    have hc := mul_neg_of_pos_of_neg hn' (testPoint_neg k hk)
    change (n:ℝ)*((gh k t).1*(gh k t).2) < 0 at hc
    rw [← mul_assoc,← hz t,mul_right_comm] at hc
    exact (not_lt.mpr (mul_nonneg (mul_self_nonneg _) (sq_nonneg _))) hc

theorem gate_ne {n : ℕ} (hn : 0<n) (h2 : ¬ ∃ l : ℕ, n = 2*l^2)
    (k : Kind) (m : Fin 3 → ℕ) : gate n k m ≠ 0 :=
  gate_ne_of hn k m (fun _ => h2)

end EP634.Fan
end

/- FanSize -/
/-! Two entries of a boundary row can always be chosen at most √(3n). -/
namespace EP634.Fan
namespace Size

private theorem pair (x : Fin 3 → ℝ) (i j : Fin 3) (hij : i ≠ j) :
    (x 0 ≤ max (x i) (x j) ∧ x 1 ≤ max (x i) (x j)) ∨ x 2 ≤ max (x i) (x j) := by
  fin_cases i <;> fin_cases j <;> simp_all

private theorem large {a b c M : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hd : c^2 = a^2 + a*b + b^2) (h : (a ≤ M ∧ b ≤ M) ∨ c ≤ M) :
    a ≤ M ∧ b ≤ M := by
  rcases h with h|h
  · exact h
  · constructor <;> nlinarith [mul_pos ha hb]

private theorem group {t M : ℝ} (ht : 0 < t)
    (h : (t ≤ M ∧ 1-t^2 ≤ M) ∨ 1 ≤ M) : 1 ≤ 3*M^2 := by
  rcases h with ⟨h,g⟩|h
  · nlinarith [sq_nonneg (2*M-1)]
  · nlinarith

private theorem comp {a b d M : ℝ} (ha : 0 < a) (h : a ≤ M)
    (hd : 0 < d) (hb : b ≤ 3*d) : a^2*b ≤ 3*d*M^2 ∧ 0 < d := by
  exact ⟨(mul_le_mul_of_nonneg_left hb (sq_nonneg a)).trans
    (by rw [mul_comm (a^2)]; exact mul_le_mul_of_nonneg_left (by nlinarith) (by positivity)),hd⟩

end Size
open Size

theorem size_pair {k : Kind} {t : ℝ} (hp : ∀ i, 0 < model (family k) t i)
    (i j : Fin 3) (hij : i ≠ j) :
    (gh k t).1 ≤ 3 * (gh k t).2 * (max (model (family k) t i) (model (family k) t j))^2 ∧
    0 < (gh k t).2 := by
  generalize hm : max (model (family k) t i) (model (family k) t j) = M
  have h := Size.pair (model (family k) t) i j hij
  rw [hm] at h
  have ha := hp 0
  have hb := hp 1
  have hc := hp 2
  clear hp hm i j hij
  cases k <;> simp only [family,model,gh,Matrix.cons_val_zero,Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_fin_one, Matrix.head_cons, Matrix.tail_cons] at ha hb hc h ⊢
  all_goals try refine ⟨?_,one_pos⟩
  · rcases h with ⟨a,b⟩|c
    · nlinarith [mul_le_mul a b (le_of_lt hb) (ha.le.trans a),sq_nonneg M]
    · nlinarith [sq_nonneg ((2*t+1)-(1-t^2))]
  case' e120 | f1 | i120 | f2 | f3 | f4 =>
      have eq : (1+t^2-t)^2 = (2*t-1)^2 + (2*t-1)*(1-t^2) + (1-t^2)^2 := by ring
      obtain ⟨a,b⟩ := Size.large ha hb hc eq h
  · nlinarith [mul_le_mul a b (le_of_lt hb) (ha.le.trans a),sq_nonneg M]
  · nlinarith [mul_le_mul a b (le_of_lt hb) (ha.le.trans a)]
  · nlinarith [mul_le_mul a b (le_of_lt hb) (ha.le.trans a)]
  · exact Size.comp ha a (by linarith) (by linarith)
  · rw [show 3*(2*t-1)^2*((2*t-1)+(1-t^2)) = (2*t-1)^2*(3*((2*t-1)+(1-t^2))) by ring]
    exact Size.comp ha a (by linarith) (by linarith)
  · exact Size.comp ha a (by linarith) (by linarith)
  case' w | beta | theta | alpha | other => have g := Size.group ha h
  · constructor <;> nlinarith [mul_nonneg hb.le (sq_nonneg M)]
  · constructor <;> nlinarith [mul_nonneg hb.le (sq_nonneg M)]
  · nlinarith
  · constructor <;> nlinarith [mul_nonneg hb.le (sq_nonneg M)]
  · constructor <;> nlinarith [mul_nonneg (le_of_lt (show 0 < 3-t^2 by linarith))
      (sub_nonneg.mpr g)]
  · rcases h with ⟨a,b⟩|c <;> nlinarith
  · refine ⟨?_,by norm_num⟩
    rcases h with ⟨a,b⟩|c
    · nlinarith [show (1+t^2)^2 = (2*t)^2 + (1-t^2)^2 by ring]
    · nlinarith

end EP634.Fan

/- FanPartition -/
/-!
# The fourteen target types

Sort the three angle labels by multiplicity over the outside corners.
If each label is used, each occurs exactly once. Otherwise there are
only two labels available. Sort the three nonempty corner rows by their
base-four encodings. Their two column totals are at most three each.
This leaves exactly twenty-four ordered records, including similarities.
-/
namespace EP634.Fan
open EP634.Plane EP634.Plane.Turn

set_option maxHeartbeats 5000000 in
private theorem count_cases (u0 v0 u1 v1 u2 v2 : ℕ)
    (hs : u0+u1+u2 ≤ 3) (hs' : v0+v1+v2 ≤ u0+u1+u2)
    (h₀ : 0 < u0+v0) (h₁ : 0 < u1+v1) (h₂ : 0 < u2+v2)
    (h₃ : 4*u0+v0 ≥ 4*u1+v1) (h₄ : 4*u1+v1 ≥ 4*u2+v2) :
    (u0 = 1 ∧ v0 = 0 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 1 ∧ v0 = 0 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 0 ∧ v2 = 2) ∨
    (u0 = 1 ∧ v0 = 0 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 1 ∧ v2 = 0) ∨
    (u0 = 1 ∧ v0 = 1 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 1 ∧ v0 = 1 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 1 ∧ v2 = 0) ∨
    (u0 = 1 ∧ v0 = 1 ∧ u1 = 1 ∧ v1 = 1 ∧ u2 = 1 ∧ v2 = 0) ∨
    (u0 = 1 ∧ v0 = 1 ∧ u1 = 1 ∧ v1 = 1 ∧ u2 = 1 ∧ v2 = 1) ∨
    (u0 = 1 ∧ v0 = 2 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 1 ∧ v2 = 0) ∨
    (u0 = 1 ∧ v0 = 2 ∧ u1 = 1 ∧ v1 = 1 ∧ u2 = 1 ∧ v2 = 0) ∨
    (u0 = 1 ∧ v0 = 3 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 1 ∧ v2 = 0) ∨
    (u0 = 2 ∧ v0 = 0 ∧ u1 = 0 ∧ v1 = 1 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 2 ∧ v0 = 0 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 2 ∧ v0 = 0 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 0 ∧ v2 = 2) ∨
    (u0 = 2 ∧ v0 = 0 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 0 ∧ v2 = 3) ∨
    (u0 = 2 ∧ v0 = 0 ∧ u1 = 1 ∧ v1 = 1 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 2 ∧ v0 = 0 ∧ u1 = 1 ∧ v1 = 1 ∧ u2 = 0 ∧ v2 = 2) ∨
    (u0 = 2 ∧ v0 = 0 ∧ u1 = 1 ∧ v1 = 2 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 2 ∧ v0 = 1 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 2 ∧ v0 = 1 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 0 ∧ v2 = 2) ∨
    (u0 = 2 ∧ v0 = 1 ∧ u1 = 1 ∧ v1 = 1 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 2 ∧ v0 = 2 ∧ u1 = 1 ∧ v1 = 0 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 3 ∧ v0 = 0 ∧ u1 = 0 ∧ v1 = 1 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 3 ∧ v0 = 0 ∧ u1 = 0 ∧ v1 = 2 ∧ u2 = 0 ∧ v2 = 1) ∨
    (u0 = 3 ∧ v0 = 1 ∧ u1 = 0 ∧ v1 = 1 ∧ u2 = 0 ∧ v2 = 1) := by
  have hh : u0 = 1 ∨ u0 = 2 ∨ u0 = 3 := by omega
  rcases hh with hu0|hu0|hu0
  · have hh : v0 = 0 ∨ v0 = 1 ∨ v0 = 2 ∨ v0 = 3 := by omega
    rcases hh with hv0|hv0|hv0|hv0
    · have hh : u2 = 0 ∨ u2 = 1 := by omega
      rcases hh with hu2|hu2
      · have hh : v2 = 1 ∨ v2 = 2 := by omega
        rcases hh with hv2|hv2
        · refine .inl ?_
          omega
        · refine .inr (.inl ?_)
          omega
      · refine .inr (.inr (.inl ?_))
        omega
    · have hh : v1 = 0 ∨ v1 = 1 := by omega
      rcases hh with hv1|hv1
      · have hh : u2 = 0 ∨ u2 = 1 := by omega
        rcases hh with hu2|hu2
        · refine .inr (.inr (.inr (.inl ?_)))
          omega
        · refine .inr (.inr (.inr (.inr (.inl ?_))))
          omega
      · have hh : v2 = 0 ∨ v2 = 1 := by omega
        rcases hh with hv2|hv2
        · refine .inr (.inr (.inr (.inr (.inr (.inl ?_)))))
          omega
        · refine .inr (.inr (.inr (.inr (.inr (.inr (.inl ?_))))))
          omega
    · have hh : v1 = 0 ∨ v1 = 1 := by omega
      rcases hh with hv1|hv1
      · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_)))))))
        omega
      · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_))))))))
        omega
    · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_)))))))))
      omega
  · have hh : v0 = 0 ∨ v0 = 1 ∨ v0 = 2 := by omega
    rcases hh with hv0|hv0|hv0
    · have hh : u1 = 0 ∨ u1 = 1 := by omega
      rcases hh with hu1|hu1
      · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_))))))))))
        omega
      · have hh : v1 = 0 ∨ v1 = 1 ∨ v1 = 2 := by omega
        rcases hh with hv1|hv1|hv1
        · have hh : v2 = 1 ∨ v2 = 2 ∨ v2 = 3 := by omega
          rcases hh with hv2|hv2|hv2
          · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_)))))))))))
            omega
          · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_))))))))))))
            omega
          · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_)))))))))))))
            omega
        · have hh : v2 = 1 ∨ v2 = 2 := by omega
          rcases hh with hv2|hv2
          · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_))))))))))))))
            omega
          · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_)))))))))))))))
            omega
        · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_))))))))))))))))
          omega
    · have hh : v1 = 0 ∨ v1 = 1 := by omega
      rcases hh with hv1|hv1
      · have hh : v2 = 1 ∨ v2 = 2 := by omega
        rcases hh with hv2|hv2
        · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_)))))))))))))))))
          omega
        · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_))))))))))))))))))
          omega
      · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_)))))))))))))))))))
        omega
    · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_))))))))))))))))))))
      omega
  · have hh : v0 = 0 ∨ v0 = 1 := by omega
    rcases hh with hv0|hv0
    · have hh : v1 = 1 ∨ v1 = 2 := by omega
      rcases hh with hv1|hv1
      · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_)))))))))))))))))))))
        omega
      · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ?_))))))))))))))))))))))
        omega
    · refine .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (?_)))))))))))))))))))))))
      omega


private def listed (a y : Fin 3 → ℝ) : Prop :=
  (∃ e : Equiv.Perm (Fin 3), ∀ i, y i = a (e i)) ∨
  ∃ k : Kind, ∃ e f : Equiv.Perm (Fin 3),
    relation (family k) (a (e 0)) (a (e 1)) (a (e 2)) ∧
    ∀ i, y (f i) = target k (a (e 0)) (a (e 1)) (a (e 2)) i

set_option maxHeartbeats 5000000 in
private theorem sorted_cases (a y : Fin 3 → ℝ)
    (e f : Equiv.Perm (Fin 3)) (ha : ∑ i, a i = Real.pi) (hy : ∑ i, y i = Real.pi)
    (u v : Fin 3 → ℕ) (hs : u 0 + u 1 + u 2 ≤ 3)
    (hs' : v 0 + v 1 + v 2 ≤ u 0 + u 1 + u 2)
    (hp : ∀ i, 0 < u i + v i)
    (h₃ : 4*u 0+v 0 ≥ 4*u 1+v 1) (h₄ : 4*u 1+v 1 ≥ 4*u 2+v 2)
    (he : ∀ i, y (f i) = (u i : ℝ)*a (e 0) + (v i : ℝ)*a (e 1)) :
    listed a y := by
  rw [← Equiv.sum_comp e a,Fin.sum_univ_three] at ha
  rw [← Equiv.sum_comp f y,Fin.sum_univ_three] at hy
  have hx := he 0
  have hy' := he 1
  have hz := he 2
  rcases count_cases _ _ _ _ _ _ hs hs' (hp 0) (hp 1) (hp 2) h₃ h₄ with
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩ |
    ⟨a₀,b₀,a₁,b₁,a₂,b₂⟩
  all_goals norm_num [a₀,b₀,a₁,b₁,a₂,b₂] at hx hy' hz
  · refine Or.inl ⟨f.symm.trans ((Equiv.swap 1 2).trans e),?_⟩
    intro i
    obtain ⟨j,rfl⟩ := f.surjective i
    rw [Equiv.trans_apply,Equiv.symm_apply_apply]
    fin_cases j <;> linarith! only [ha,hy,hx,hy',hz]
  · refine Or.inr ⟨.fold,e,f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hx
      · exact hy'
      · exact hz
  · refine Or.inr ⟨.e60,(Equiv.swap 0 2).trans e,f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hx
      · exact hy'
      · exact hz
  · refine Or.inl ⟨f.symm.trans (((Equiv.swap 0 2).trans (Equiv.swap 0 1)).trans e),?_⟩
    intro i
    obtain ⟨j,rfl⟩ := f.surjective i
    rw [Equiv.trans_apply,Equiv.symm_apply_apply]
    fin_cases j <;> linarith! only [ha,hy,hx,hy',hz]
  · refine Or.inr ⟨.dbl,e,((Equiv.swap 0 2).trans (Equiv.swap 1 2)).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hy'
      · exact hz
      · exact hx
  · refine Or.inr ⟨.theta,e,f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hx
      · exact hy'
      · exact hz
  · refine Or.inr ⟨.e120,e,f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hx
      · exact hy'
      · exact hz
  · refine Or.inr ⟨.alpha,e,((Equiv.swap 0 2).trans (Equiv.swap 1 2)).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hy'
      · exact hz
      · exact hx
  · refine Or.inr ⟨.f1,(Equiv.swap 0 1).trans e,(Equiv.swap 1 2).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact (hx.trans (add_comm _ _))
      · exact hz
      · exact (hy'.trans (add_comm _ _))
  · refine Or.inr ⟨.i120,(Equiv.swap 0 1).trans e,f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact (hx.trans (add_comm _ _))
      · exact hy'
      · exact hz
  · refine Or.inr ⟨.fold,(Equiv.swap 0 1).trans e,((Equiv.swap 0 2).trans (Equiv.swap 1 2)).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hy'
      · exact hz
      · exact hx
  · refine Or.inl ⟨f.symm.trans (((Equiv.swap 0 2).trans (Equiv.swap 0 1)).trans e),?_⟩
    intro i
    obtain ⟨j,rfl⟩ := f.surjective i
    rw [Equiv.trans_apply,Equiv.symm_apply_apply]
    fin_cases j <;> linarith! only [ha,hy,hx,hy',hz]
  · refine Or.inr ⟨.other,e,f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hx
      · exact hy'
      · exact hz
  · refine Or.inr ⟨.f3,(Equiv.swap 0 1).trans e,(Equiv.swap 0 2).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hz
      · exact hy'
      · exact hx
  · refine Or.inr ⟨.w,e,((Equiv.swap 0 2).trans (Equiv.swap 1 2)).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hy'
      · exact hz
      · exact hx
  · refine Or.inr ⟨.f2,e,(Equiv.swap 1 2).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hx
      · exact hz
      · exact hy'
  · refine Or.inr ⟨.f4,e,(Equiv.swap 1 2).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hx
      · exact hz
      · exact hy'
  · refine Or.inl ⟨f.symm.trans (((Equiv.swap 0 2).trans (Equiv.swap 0 1)).trans e),?_⟩
    intro i
    obtain ⟨j,rfl⟩ := f.surjective i
    rw [Equiv.trans_apply,Equiv.symm_apply_apply]
    fin_cases j <;> linarith! only [ha,hy,hx,hy',hz]
  · refine Or.inr ⟨.f4,(Equiv.swap 0 1).trans e,(Equiv.swap 0 2).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hz
      · exact hy'
      · exact (hx.trans (add_comm _ _))
  · refine Or.inr ⟨.f1,e,(Equiv.swap 1 2).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hx
      · exact hz
      · exact hy'
  · refine Or.inl ⟨f.symm.trans (((Equiv.swap 0 2).trans (Equiv.swap 0 1)).trans e),?_⟩
    intro i
    obtain ⟨j,rfl⟩ := f.surjective i
    rw [Equiv.trans_apply,Equiv.symm_apply_apply]
    fin_cases j <;> linarith! only [ha,hy,hx,hy',hz]
  · refine Or.inr ⟨.beta,e,((Equiv.swap 0 2).trans (Equiv.swap 1 2)).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hy'
      · exact hz
      · exact hx
  · refine Or.inr ⟨.f3,e,(Equiv.swap 1 2).trans f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hx
      · exact hz
      · exact hy'
  · refine Or.inr ⟨.i120,e,f,?_,?_⟩
    · simp only [family,relation,Equiv.trans_apply]
      linarith! only [ha,hy,hx,hy',hz]
    · intro i
      fin_cases i
      · exact hx
      · exact hy'
      · exact hz

private theorem reorderRows (d : Fin 3 → ℕ) :
    ∃ e : Equiv.Perm (Fin 3), d (e 2) ≤ d (e 1) ∧ d (e 1) ≤ d (e 0) := by
  have h : (d 2 ≤ d 1 ∧ d 1 ≤ d 0) ∨ (d 1 ≤ d 2 ∧ d 2 ≤ d 0) ∨
      (d 0 ≤ d 1 ∧ d 1 ≤ d 2) ∨ (d 2 ≤ d 0 ∧ d 0 ≤ d 1) ∨
      (d 0 ≤ d 2 ∧ d 2 ≤ d 1) ∨ (d 1 ≤ d 0 ∧ d 0 ≤ d 2) := by omega
  rcases h with h|h|h|h|h|h
  · exact ⟨Equiv.refl _,h⟩
  · exact ⟨Equiv.swap 1 2,h⟩
  · exact ⟨Equiv.swap 0 2,h⟩
  · exact ⟨Equiv.swap 0 1,h⟩
  · exact ⟨(Equiv.swap 0 2).trans (Equiv.swap 1 2),h⟩
  · exact ⟨(Equiv.swap 0 2).trans (Equiv.swap 0 1),h⟩

private theorem missingLabel {a : Fin 3 → ℝ} (hpos : ∀ i, 0 < a i)
    (ha : ∑ i, a i = Real.pi) (d : Fin 3 → ℕ)
    (h : ∑ j, (d j : ℝ) * a j = Real.pi) (h' : ¬ ∀ j, d j = 1) :
    ∃ j, d j = 0 := by
  by_contra! hn
  push_neg at h'
  obtain ⟨j,hj⟩ := h'
  have hgt : ∑ i, a i < ∑ i, (d i : ℝ) * a i := by
    apply Finset.sum_lt_sum
    · intro i _
      exact le_mul_of_one_le_left (hpos i).le (by exact_mod_cast Nat.one_le_iff_ne_zero.mpr (hn i))
    · refine ⟨j,Finset.mem_univ _,lt_mul_of_one_lt_left (hpos j) ?_⟩
      exact_mod_cast (show 1 < d j by have := hn j; omega)
  rw [h,ha] at hgt
  exact lt_irrefl _ hgt

theorem partition {n : ℕ} {a y : Fin 3 → ℝ} (I : Inventory a y n)
    (hpos : ∀ i, 0 < a i) (hypos : ∀ i, 0 < y i)
    (ha : ∑ i, a i = Real.pi) (hy : ∑ i, y i = Real.pi)
    (h : ∀ j, ∑ i, I.e i j ≤ 3) :
    (∃ e : Equiv.Perm (Fin 3), ∀ i, y i = a (e i)) ∨
    ∃ k : Kind, ∃ e f : Equiv.Perm (Fin 3), relation (family k) (a (e 0)) (a (e 1)) (a (e 2)) ∧
      ∀ i, y (f i) = target k (a (e 0)) (a (e 1)) (a (e 2)) i := by
  let d (j : Fin 3) := ∑ i, I.e i j
  have he : ∑ j, (d j : ℝ) * a j = Real.pi := by
    simp only [d,Nat.cast_sum,Finset.sum_mul]
    rw [Finset.sum_comm]
    simp_rw [I.corners]
    exact hy
  by_cases h' : ∀ j, d j = 1
  · exact Or.inl (corner_permutation I hypos h')
  obtain ⟨j,hj⟩ := missingLabel hpos ha d he h'
  obtain ⟨e,h₁,h₂⟩ := reorderRows d
  obtain ⟨l,hl⟩ := e.surjective j
  have hz : d (e 2) = 0 := by
    rw [← hl] at hj
    have hh : l = 0 ∨ l = 1 ∨ l = 2 := by omega
    rcases hh with rfl|rfl|rfl <;> omega
  have he₂ (i) : I.e i (e 2) = 0 := Finset.sum_eq_zero_iff.mp hz i (Finset.mem_univ i)
  obtain ⟨f,h₄,h₃⟩ := reorderRows (fun i => 4 * I.e i (e 0) + I.e i (e 1))
  let u (i : Fin 3) := I.e (f i) (e 0)
  let v (i : Fin 3) := I.e (f i) (e 1)
  have hsum (j) : I.e (f 0) j + I.e (f 1) j + I.e (f 2) j = d j := by
    unfold d
    rw [← Equiv.sum_comp f (fun i => I.e i j),Fin.sum_univ_three]
  have hc (i) : y (f i) = (u i : ℝ) * a (e 0) + (v i : ℝ) * a (e 1) := by
    rw [← I.corners (f i), ← Equiv.sum_comp e (fun j => (I.e (f i) j : ℝ) * a j),
      Fin.sum_univ_three,he₂,Nat.cast_zero,zero_mul,add_zero]
  have hp (i) : 0 < u i + v i := by
    by_contra! hz'
    have h₅ := hypos (f i)
    simp [hc i,show u i = 0 by omega,show v i = 0 by omega] at h₅
  refine sorted_cases a y e f ha hy u v ?_ ?_ hp h₃ h₄ hc
  · exact (hsum (e 0)).le.trans (h (e 0))
  · exact (hsum (e 1)).le.trans (h₂.trans (hsum (e 0)).ge)

end EP634.Fan
