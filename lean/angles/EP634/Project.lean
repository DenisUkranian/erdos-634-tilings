import EP634.Finite

/-!
# A cubic key for a line through a marked endpoint

The degree-zero and degree-one coefficients are the marked point.
The remaining coefficients form the first row of the orthogonal
projection onto the direction of the edge. Its trace is one.
Thus vertical edges and reversed directions use the same test.
-/
noncomputable section
namespace EP634.Plane
open Polynomial

def key (a b p : Point) : Polynomial ℝ :=
  C p.1 + C p.2 * X + C ((b.1-a.1)^2 / dist2 a b) * X^2 +
    C ((b.1-a.1)*(b.2-a.2) / dist2 a b) * X^3

theorem key_degree (a b p : Point) : (key a b p).natDegree ≤ 3 := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro i hi
  simp only [key, coeff_add, coeff_C, coeff_C_mul_X, coeff_C_mul_X_pow]
  simp [show i ≠ 0 by omega, show i ≠ 1 by omega, show i ≠ 2 by omega, hi.ne']

theorem dist2_pos_ne {a b : Point} (hab : a ≠ b) : 0 < dist2 a b := by
  unfold dist2
  by_cases hx : a.1 = b.1
  · have hy : a.2 ≠ b.2 := fun h => hab (Prod.ext hx h)
    exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (sub_ne_zero.mpr hy))
  · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (sub_ne_zero.mpr hx)) (sq_nonneg _)

private theorem edges_ne {T : Triangle} (ht : T.Pos) :
    T.a ≠ T.b ∧ T.b ≠ T.c ∧ T.c ≠ T.a := by
  unfold Triangle.Pos det at ht
  refine ⟨?_,?_,?_⟩ <;> intro h <;> rw [h] at ht <;> linarith

theorem slot_ne {n : ℕ} {T : Triangle} {tiles : Fin n → Triangle}
    (ht : T.Pos) (ho : ∀ i, (tiles i).Pos) (i : Slot n) :
    src T tiles i ≠ dst T tiles i := by
  rcases i with ⟨_ | j,k⟩
  · obtain ⟨ha,hb,hc⟩ := edges_ne ht
    fin_cases k
    · exact hc.symm
    · exact hb.symm
    · exact ha.symm
  · obtain ⟨ha,hb,hc⟩ := edges_ne (ho j)
    fin_cases k
    · exact ha
    · exact hb
    · exact hc

private lemma cancel_cross (a b v : Point) (ha : a ≠ 0) (h : cross a b = 0)
    (hv : cross a v = 0) : cross b v = 0 := by
  have h1 : a.1 * cross b v = 0 := by
    unfold cross at *
    linear_combination b.1 * hv - v.1 * h
  have h2 : a.2 * cross b v = 0 := by
    unfold cross at *
    linear_combination b.2 * hv - v.2 * h
  by_contra hc
  exact ha (Prod.ext ((mul_eq_zero.mp h1).resolve_right hc)
    ((mul_eq_zero.mp h2).resolve_right hc))

private theorem same_line {a b c : Point} (hab : a ≠ b) (hca : c ≠ a) :
    line a b = line c a ↔ cross (b-a) (a-c) = 0 := by
  constructor
  · intro h
    have hc : c ∈ line c a := by simp [line,det]
    rw [← h] at hc
    change det a b c = 0 at hc
    unfold cross
    simp only [Prod.fst_sub,Prod.snd_sub]
    unfold det at hc
    linarith
  · intro h
    have h' : cross (a-c) (b-a) = 0 := by unfold cross at *; linarith
    ext p
    change cross (b-a) (p-a) = 0 ↔ det c a p = 0
    have hid : det c a p = cross (a-c) (p-a) := by
      simp only [det,cross,Prod.fst_sub,Prod.snd_sub]
      ring
    rw [hid]
    exact ⟨cancel_cross _ _ _ (sub_ne_zero.mpr hab.symm) h,
      cancel_cross _ _ _ (sub_ne_zero.mpr hca.symm) h'⟩

private lemma normal (x y u v : ℝ) (h1 : 0 < x^2 + y^2) (h2 : 0 < u^2 + v^2) :
    (x^2 / (x^2+y^2) = u^2 / (u^2+v^2) ∧
      x*y / (x^2+y^2) = u*v / (u^2+v^2)) ↔ x*v-y*u = 0 := by
  rw [div_eq_div_iff h1.ne' h2.ne',div_eq_div_iff h1.ne' h2.ne']
  constructor
  · rintro ⟨hx,hy⟩
    have h : (x*v-y*u)^2 * (u^2+v^2) = 0 := by
      linear_combination (v^2-u^2) * hx - 2*u*v * hy
    exact sq_eq_zero_iff.mp ((mul_eq_zero.mp h).resolve_right h2.ne')
  · intro h
    constructor
    · linear_combination (x*v+y*u) * h
    · linear_combination (y*v-x*u) * h

private theorem direction_eq {a b c : Point} (hab : a ≠ b) (hca : c ≠ a) :
    ((b.1-a.1)^2 / dist2 a b = (a.1-c.1)^2 / dist2 c a ∧
     (b.1-a.1)*(b.2-a.2) / dist2 a b = (a.1-c.1)*(a.2-c.2) / dist2 c a) ↔
       line a b = line c a := by
  have hd : ∀ a b : Point, dist2 a b = (b.1-a.1)^2 + (b.2-a.2)^2 := by
    intro p q
    unfold dist2
    ring
  have h1 := dist2_pos_ne hab
  have h2 := dist2_pos_ne hca
  rw [hd] at h1 h2
  rw [hd a b,hd c a,same_line hab hca]
  exact normal _ _ _ _ h1 h2

theorem key_eq_iff {a b c d : Point} (hab : a ≠ b) (hcd : c ≠ d) :
    key a b a = key c d d ↔ a = d ∧ line a b = line c d := by
  constructor
  · intro h
    have hx := congrArg (fun p : Polynomial ℝ => p.coeff 0) h
    have hy := congrArg (fun p : Polynomial ℝ => p.coeff 1) h
    have hu := congrArg (fun p : Polynomial ℝ => p.coeff 2) h
    have hv := congrArg (fun p : Polynomial ℝ => p.coeff 3) h
    norm_num [key,coeff_C_mul_X_pow] at hx hy hu hv
    have had := Prod.ext hx hy
    subst d
    exact ⟨rfl,(direction_eq hab hcd).mp ⟨hu,hv⟩⟩
  · rintro ⟨rfl,h⟩
    obtain ⟨hu,hv⟩ := (direction_eq hab hcd).mpr h
    rw [key,key,hu,hv]

end EP634.Plane
end
