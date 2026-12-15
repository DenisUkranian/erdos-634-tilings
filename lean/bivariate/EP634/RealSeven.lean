import EP634.Seven

/-!
# Seven-parameter representation of a normalized tiling

The first six entries are the inverse edge factors rᵢ. The seventh is
the signed base coordinate divided by r₀ r₁ r₂ r₃ r₄. This single quotient
clears every denominator in the lengths, and the law of cosines and the
area identity then recover the last vertex of the outer triangle.
-/
noncomputable section
namespace EP634.Code
open EP634.Plane

private theorem positive_sides (t : Triangle) (h : t.Pos) :
    0 < t.sides.1 ∧ 0 < t.sides.2.1 ∧ 0 < t.sides.2.2 := by
  unfold Triangle.Pos det at h
  refine ⟨dist2_pos_ne ?_,dist2_pos_ne ?_,dist2_pos_ne ?_⟩ <;>
    intro he <;> rw [he] at h <;> linarith

private theorem positive_six {T t : Triangle} {z : Fin 3 → ℝ} {f : Bool}
    (hT : T.Pos) (ht : t.Pos) (hc : Canon t z f) (i : Fin 6) :
    0 < six T z i := by
  obtain ⟨h3,h4,h5⟩ := positive_sides T hT
  have h := positive_sides t ht
  rw [show t.sides = _ from hc] at h
  cases f <;> simp only [Bool.false_eq_true, if_true, if_false] at h
  all_goals
    fin_cases i <;> first | exact h.1 | exact h.2.1 | exact h.2.2 | exact h3 | exact h4 | exact h5

private theorem sevenSq_mul (r : Fin 7 → ℝ) (i : Fin 5) :
    sevenSq r i * (r (Fin.castAdd 2 i)) ^ 2 = sevenX r ^ 2 * r 5 ^ 2 := by
  fin_cases i <;> simp [sevenSq,sevenX,Fin.castAdd] <;> ring

theorem exists_seven {n : ℕ} (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (F : Fin n → Bool) (hn : 0 < n) (ha : T.a = (0,0)) (hb : T.b.2 = 0)
    (hd : det T.a T.b T.c = (n:ℝ))
    (hu : ∀ i, det (ts i).a (ts i).b (ts i).c = 1)
    (hc : ∀ i, Canon (ts i) z (F i)) : ∃ r : Fin 7 → ℝ, seven n r = data T z := by
  have hT : T.Pos := by unfold Triangle.Pos; rw [hd]; exact_mod_cast hn
  let k : Fin n := ⟨0,hn⟩
  have ht : (ts k).Pos := by unfold Triangle.Pos; rw [hu k]; norm_num
  let u (i : Fin 6) := invEdge (six T z i)
  have hu' (i : Fin 6) : 2 * six T z i * (u i)^2 = 1 :=
    invEdge_sq (positive_six hT ht (hc k) i)
  have hne (i : Fin 6) : u i ≠ 0 := by
    intro h
    have hi := hu' i
    rw [h] at hi
    norm_num at hi
  let d := u 0 * u 1 * u 2 * u 3 * u 4
  have hd' : d ≠ 0 := mul_ne_zero (mul_ne_zero (mul_ne_zero
    (mul_ne_zero (hne 0) (hne 1)) (hne 2)) (hne 3)) (hne 4)
  let r : Fin 7 → ℝ := ![u 0,u 1,u 2,u 3,u 4,u 5,T.b.1 / d]
  have hr (i : Fin 6) : r (Fin.castAdd 1 i) = u i := by fin_cases i <;> rfl
  have hx : sevenX r = T.b.1 := by
    calc
      _ = (T.b.1 / d) * d := by
        change T.b.1 / d * u 0 * u 1 * u 2 * u 3 * u 4 = _
        unfold d
        ring
      _ = _ := div_mul_cancel₀ _ hd'
  have h5 : 2 * T.b.1 ^ 2 * r 5 ^ 2 = 1 := by
    have hh := hu' 5
    change 2 * dist2 T.a T.b * r 5 ^ 2 = 1 at hh
    simpa [dist2,ha,hb] using hh
  have hs (i : Fin 5) : sevenSq r i = six T z (Fin.castAdd 1 i) := by
    have hi : 2 * sevenSq r i * (r (Fin.castAdd 2 i)) ^ 2 = 1 := by
      rw [mul_assoc,sevenSq_mul,hx,← mul_assoc]
      exact h5
    have he : r (Fin.castAdd 2 i) = u (Fin.castAdd 1 i) := hr (Fin.castAdd 1 i)
    rw [he] at hi
    exact mul_left_cancel₀ (by norm_num : (2 : ℝ) ≠ 0)
      (mul_right_cancel₀ (pow_ne_zero 2 (hne _)) (hi.trans (hu' _).symm))
  have h34 : T.b.1 ^ 2 + sevenSq r 4 - sevenSq r 3 = 2 * T.b.1 * T.c.1 := by
    rw [hs,hs]
    change T.b.1 ^ 2 + dist2 T.c T.a - dist2 T.b T.c = _
    simp only [dist2,ha,hb]
    ring
  have hdet : T.b.1 * T.c.2 = (n:ℝ) := by simpa [det,ha,hb] using hd
  refine ⟨r,?_⟩
  funext a
  rcases a with i | j | k
  · fin_cases i
    · exact hx
    · change (sevenX r ^ 2 + sevenSq r 4 - sevenSq r 3) * r 5 ^ 2 * sevenX r = T.c.1
      rw [hx,h34]
      linear_combination T.c.1 * h5
    · change 2 * (n : ℝ) * r 5 ^ 2 * sevenX r = T.c.2
      rw [hx, ← hdet]
      linear_combination T.c.2 * h5
  · change sevenSq r (Fin.castAdd 2 j) = z j
    rw [hs]
    fin_cases j <;> rfl
  · exact hr k

end EP634.Code
end
