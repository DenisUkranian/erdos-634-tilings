import EP634.Project

/-!
# Reconstruction at a common endpoint on a line

An oriented edge ab and a tile cad share a supporting line at a.
Given the three squared lengths of cad, a single sign selects the
direction of ac. The determinant of cad fixes the side on which d lies.
Once inverse edge factors have been supplied, the formulas are polynomial.
-/
noncomputable section
namespace EP634.Plane

def invEdge (x : ℝ) : ℝ := (Real.sqrt (2*x))⁻¹

def orientSign {R : Type} [CommRing R] (s : Bool) (v : R) : R :=
  if s then v else -v

def hinge {R : Type} [CommRing R] (a b : R × R) (P U v w : R) (s : Bool) : R × R :=
  let K := orientSign s (P*U)
  (a.1 + K * (v * (b.1 - a.1) - w * (b.2 - a.2)),
   a.2 + K * (v * (b.2 - a.2) + w * (b.1 - a.1)))

theorem invEdge_sq {x : ℝ} (hx : 0 < x) : 2 * x * (invEdge x)^2 = 1 := by
  rw [invEdge,inv_pow,Real.sq_sqrt (by positivity)]
  exact mul_inv_cancel₀ (by positivity)

private theorem hinge_sign {B C t : ℝ} (hB : 0 < B) (hC : 0 < C) (ht : t^2 = B*C) :
    ∃ s : Bool, 2*t*orientSign s (invEdge B * invEdge C) = 1 := by
  have h : (2*t*(invEdge B * invEdge C))^2 = 1 := by
    calc
      _ = 4*t^2*(invEdge B)^2*(invEdge C)^2 := by ring
      _ = (2*B*(invEdge B)^2) * (2*C*(invEdge C)^2) := by rw [ht]; ring
      _ = 1 := by rw [invEdge_sq hB,invEdge_sq hC,one_mul]
  rcases sq_eq_one_iff.mp h with h|h
  · exact ⟨true,h⟩
  · exact ⟨false,by simp [orientSign,h]⟩

theorem hinge_exists {a b c d : Point} (hab : a ≠ b) (hl : line a b = line c a)
    (hd : det c a d = 1) :
    ∃ s : Bool, c = hinge a b (invEdge (dist2 a b)) (invEdge (dist2 c a)) (2 * dist2 c a) 0 s ∧
      d = hinge a b (invEdge (dist2 a b)) (invEdge (dist2 c a))
        (dist2 c a + dist2 a d - dist2 d c) (-2) s := by
  have hca : c ≠ a := by
    intro h
    simp [h,det] at hd
  have he : c ∈ line c a := by simp [line,det]
  rw [← hl] at he
  change det a b c = 0 at he
  unfold det at he hd
  let t := (b.1-a.1)*(c.1-a.1) + (b.2-a.2)*(c.2-a.2)
  have ht : t^2 = dist2 a b * dist2 c a := by
    unfold t dist2
    linear_combination -((b.1-a.1)*(c.2-a.2) - (b.2-a.2)*(c.1-a.1)) * he
  obtain ⟨s,hs⟩ := hinge_sign (dist2_pos_ne hab) (dist2_pos_ne hca) ht
  let K := orientSign s (invEdge (dist2 a b) * invEdge (dist2 c a))
  have cancel {p q : ℝ} (hp : 2*t*p = q) : p = K*q := by
    rw [← hp]
    calc
      p = (2*t*K)*p := by change 2*t*K = 1 at hs; rw [hs,one_mul]
      _ = _ := by ring
  refine ⟨s,Prod.ext ?_ ?_,Prod.ext ?_ ?_⟩ <;>
    simp only [hinge] <;> apply sub_eq_iff_eq_add'.mp <;> apply cancel <;> unfold t dist2
  · linear_combination -2*(c.2-a.2) * he
  · linear_combination 2*(c.1-a.1) * he
  · linear_combination -2*(d.2-a.2) * he + 2*(b.2-a.2) * hd
  · linear_combination 2*(d.1-a.1) * he - 2*(b.1-a.1) * hd

end EP634.Plane
end
