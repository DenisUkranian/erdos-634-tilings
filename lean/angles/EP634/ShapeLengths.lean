import EP634.HeronBase
import EP634.RealSeven

/-!
# Normalized lengths and the reduction to one extra coordinate
Scale lengths by √2, so the inverse factors in the traversal are their
reciprocals. Signed base coordinates are allowed in the seventh variable.
-/
noncomputable section
namespace EP634.Code
open EP634.Plane

namespace Lengths

theorem pos (t : Triangle) (h : t.Pos) :
    0 < t.sides.1 ∧ 0 < t.sides.2.1 ∧ 0 < t.sides.2.2 := by
  unfold Triangle.Pos det at h
  refine ⟨dist2_pos_ne ?_,dist2_pos_ne ?_,dist2_pos_ne ?_⟩ <;>
    intro he <;> rw [he] at h <;> linarith

theorem canon_pos {t : Triangle} {z : Fin 3 → ℝ} {f : Bool}
    (ht : t.Pos) (hc : Canon t z f) (i : Fin 3) : 0 < z i := by
  have h := pos t ht
  rw [show t.sides = _ from hc] at h
  cases f <;> simp only [Bool.false_eq_true, if_true, if_false] at h
  all_goals fin_cases i <;> first | exact h.1 | exact h.2.1 | exact h.2.2

theorem heron_formula (x : Fin 3 → ℝ) :
    Heron.H x = 4 * (x 0)^2 * (x 1)^2 - ((x 0)^2 + (x 1)^2 - (x 2)^2)^2 := by
  unfold Heron.H
  ring

theorem heron_triangle (t : Triangle) (x : Fin 3 → ℝ)
    (h0 : (x 0)^2 = 2*t.sides.1)
    (h1 : (x 1)^2 = 2*t.sides.2.1)
    (h2 : (x 2)^2 = 2*t.sides.2.2) :
    Heron.H x = 16 * det t.a t.b t.c ^ 2 := by
  rw [heron_formula,h0,h1,h2]
  simp only [Triangle.sides,dist2,det]
  ring

theorem heron_tile (t : Triangle) {z : Fin 3 → ℝ} {f : Bool}
    (ht : det t.a t.b t.c = 1) (hc : Canon t z f) (x : Fin 3 → ℝ)
    (hx : ∀ i, (x i)^2 = 2 * z i) :
    Heron.H x = 16 := by
  have hf : ∀ (y : Fin 3 → ℝ), (y 0)^2 = 2*t.sides.1 → (y 1)^2 = 2*t.sides.2.1 →
      (y 2)^2 = 2*t.sides.2.2 → Heron.H y = 16 := by
    intro y h0 h1 h2
    rw [heron_triangle t y h0 h1 h2,ht,one_pow,mul_one]
  rw [show t.sides = _ from hc] at hf
  cases f
  · exact hf x (hx 0) (hx 1) (hx 2)
  · have he : Heron.H x = Heron.H ![x 0,x 2,x 1] := by
      simp [Heron.H]
      ring
    exact he.trans (hf ![x 0,x 2,x 1] (hx 0) (hx 2) (hx 1))

theorem scaled_matrix {T : Triangle} {z : Fin 3 → ℝ} {M : Fin 3 → Fin 3 → ℤ}
    (hM : ∀ i, ∑ j, (M i j : ℝ) * Real.sqrt (z j) =
      Real.sqrt (six T z (Fin.natAdd 3 i))) :
    let x := fun i => Real.sqrt (2 * z i)
    ∀ i, Heron.act M x i = Real.sqrt (2 * six T z (Fin.natAdd 3 i)) := by
  intro x i
  unfold Heron.act x
  simp only [Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 2)]
  rw [← hM i,Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => mul_left_comm _ _ _

theorem last_factor (r : Fin 7 → ℝ) (v : Fin 6 → ℝ)
    (hr : ∀ i : Fin 6, r (Fin.castAdd 1 i) * v i = 1)
    (h5 : 2 * sevenX r ^ 2 * r 5 ^ 2 = 1) :
    2 * (r 6)^2 = (∏ i, v i)^2 := by
  let R := ∏ i : Fin 6, r (Fin.castAdd 1 i)
  have hprod : R * (∏ i, v i) = 1 := by
    unfold R
    rw [← Finset.prod_mul_distrib]
    simp only [hr,Finset.prod_const_one]
  have he : r 6 * R = sevenX r * r 5 := by
    simp [R,Fin.prod_univ_succ,sevenX,Fin.castAdd]
    ring
  calc
    _ = 2 * (r 6 * (R * ∏ i, v i)) ^ 2 := by rw [hprod,mul_one]
    _ = (2 * (sevenX r)^2 * (r 5)^2) * (∏ i, v i)^2 := by rw [← mul_assoc (r 6),he]; ring
    _ = _ := by rw [h5,one_mul]

end Lengths

theorem shape_lengths {n : ℕ} (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (F : Fin n → Bool) (hn : 0 < n) (ha : T.a = (0,0)) (hb : T.b.2 = 0)
    (hd : det T.a T.b T.c = (n:ℝ))
    (hu : ∀ i, det (ts i).a (ts i).b (ts i).c = 1)
    (hc : ∀ i, Canon (ts i) z (F i))
    (M : Fin 3 → Fin 3 → ℤ)
    (hM : ∀ i, ∑ j, (M i j : ℝ) * Real.sqrt (z j) =
      Real.sqrt (six T z (Fin.natAdd 3 i))) :
    let x := fun i => Real.sqrt (2 * z i)
    let v := Fin.append x (Heron.act M x)
    (∀ i, 0 < x i) ∧ Heron.H x = 16 ∧ Heron.H (Heron.act M x) = 16 * (n:ℝ)^2 ∧
    (∀ i, v i = Real.sqrt (2 * six T z i)) ∧ (∀ i, 0 < v i) ∧
    ∃ r : Fin 7 → ℝ, seven n r = data T z ∧
      (∀ i : Fin 6, r (Fin.castAdd 1 i) * v i = 1) ∧ 2 * (r 6)^2 = (∏ i, v i)^2 := by
  intro x v
  let j : Fin n := ⟨0,hn⟩
  have ht : (ts j).Pos := by unfold Triangle.Pos; rw [hu j]; norm_num
  have hT : T.Pos := by unfold Triangle.Pos; rw [hd]; exact_mod_cast hn
  have hz (i) : 0 < 2 * z i :=
    mul_pos (by norm_num) (Lengths.canon_pos ht (hc j) i)
  have hx (i) : 0 < x i := Real.sqrt_pos_of_pos (hz i)
  have hH : Heron.H x = 16 :=
    Lengths.heron_tile _ (hu j) (hc j) x fun i => Real.sq_sqrt (hz i).le
  have htgt (i : Fin 3) : 0 < 2 * six T z (Fin.natAdd 3 i) := by
    obtain ⟨h3,h4,h5⟩ := Lengths.pos T hT
    refine mul_pos (by norm_num) ?_
    fin_cases i <;> first | exact h3 | exact h4 | exact h5
  have hM' : ∀ i, Heron.act M x i = Real.sqrt (2 * six T z (Fin.natAdd 3 i)) :=
    Lengths.scaled_matrix hM
  have hM2 i : (Heron.act M x i)^2 = 2 * six T z (Fin.natAdd 3 i) := by
    rw [hM' i,Real.sq_sqrt (htgt i).le]
  have hHT : Heron.H (Heron.act M x) = 16 * (n:ℝ)^2 := by
    rw [Lengths.heron_triangle T _ (hM2 0) (hM2 1) (hM2 2),hd]
  have hv (i) : v i = Real.sqrt (2 * six T z i) := by
    refine Fin.addCases (m:=3) (n:=3) ?_ ?_ i
    · intro k
      rw [show v (Fin.castAdd 3 k) = x k from Fin.append_left _ _ _]
      fin_cases k <;> rfl
    · intro k
      exact (Fin.append_right _ _ _).trans (hM' k)
  have hvpos (i) : 0 < v i := by
    refine Fin.addCases (m:=3) (n:=3) ?_ ?_ i
    · intro k
      rw [show v (Fin.castAdd 3 k) = x k from Fin.append_left _ _ _]
      exact hx k
    · intro k
      rw [hv]
      exact Real.sqrt_pos_of_pos (htgt k)
  obtain ⟨r,hr⟩ := exists_seven T ts z F hn ha hb hd hu hc
  have hr' (i : Fin 6) : r (Fin.castAdd 1 i) * v i = 1 := by
    have he : r (Fin.castAdd 1 i) = invEdge (six T z i) :=
      congrFun hr (.inr (.inr i))
    rw [he,invEdge,← hv i,inv_mul_cancel₀ (hvpos i).ne']
  have hX : sevenX r = T.b.1 := congrFun hr (.inl 0)
  have h5 : 2 * sevenX r ^ 2 * r 5 ^ 2 = 1 := by
    have hsq := (hM2 2).symm
    change 2 * dist2 T.a T.b = (Heron.act M x 2)^2 at hsq
    have hv5 : v 5 = Heron.act M x 2 := Fin.append_right _ _ 2
    have hr5 : r 5 * v 5 = 1 := hr' 5
    simp only [dist2,ha,hb,zero_sub,neg_sq,sub_self,ne_eq,OfNat.ofNat_ne_zero,
      not_false_eq_true,zero_pow,add_zero] at hsq
    rw [hX,hsq,← hv5, mul_comm,← mul_pow,hr5,one_pow]
  exact ⟨hx,hH,hHT,hv,hvpos,r,hr,hr',Lengths.last_factor r v hr' h5⟩

end EP634.Code
end
