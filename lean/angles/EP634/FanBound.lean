import EP634.SmallFan
import EP634.AngleDet

/-! A short list of corner sums or a common denominator at most thirty-three. -/
noncomputable section
namespace EP634.Fan
open EP634.Plane EP634.Plane.Turn

variable {n : ℕ} {x y : Fin 3 → ℝ}

theorem transverse {p q : Row} (hl : ∀ i, -2 ≤ p i)
    (hs : (∑ i,p i) < 0) (hp : ∃ i, 0 < p i)
    (hq : ∀ i, -1 ≤ q i) (ht : 0 < ∑ i,q i) (hlarge : ∃ i, 2 < q i) :
    AngleDet.cross p q ≠ 0 := by
  intro hh
  obtain ⟨j,hj⟩ := hp
  have hne : p ≠ 0 := fun h => by simp [h] at hj
  obtain ⟨r,hr⟩ := AngleDet.dependent hne hh
  have hpt : (∑ i, (p i:ℝ)) < 0 := by exact_mod_cast hs
  have hqt : 0 < (∑ i, (q i:ℝ)) := by exact_mod_cast ht
  simp_rw [hr,← Finset.mul_sum] at hqt
  have hrn : r < 0 := lt_of_not_ge fun hn =>
    (not_le.mpr hqt) (mul_nonpos_of_nonneg_of_nonpos hn hpt.le)
  have hj' : (1:ℝ) ≤ p j := by exact_mod_cast (show 1 ≤ p j by omega)
  have hjq : (-1:ℝ) ≤ q j := by exact_mod_cast hq j
  rw [hr] at hjq
  have hrs : -1 ≤ r := by linarith [mul_le_mul_of_nonpos_left hj' hrn.le]
  obtain ⟨i,hi⟩ := hlarge
  have hi' : (2:ℝ) < q i := by exact_mod_cast hi
  have hip : (-2:ℝ) ≤ p i := by exact_mod_cast hl i
  rw [hr] at hi'
  linarith [mul_le_mul_of_nonpos_left hip hrn.le]

theorem corner_bound (I : Inventory x y n) (hpos : ∀ i, 0 < x i)
    (hx : ∑ i,x i = Real.pi) (hy : ∑ i,y i = Real.pi) :
    (∀ j, ∑ i,I.e i j ≤ 3) ∨ RationalAngles x := by
  by_cases h : ∀ j, ∑ i, I.e i j ≤ 3
  · exact Or.inl h
  right
  push_neg at h
  obtain ⟨i,hi⟩ := h
  have hlarge : 2 < top I i := by
    have : (3:ℤ) < ∑ j,(I.e j i : ℤ) := by exact_mod_cast hi
    unfold top
    omega
  have ht : 0 < ∑ j, top I j := by
    have ha := top_lower I 0
    have hb := top_lower I 1
    have hc := top_lower I 2
    rw [Fin.sum_univ_three]
    fin_cases i <;> simp at hlarge <;> omega
  obtain ⟨a,ha,hneg⟩ := negative I (fun _ => 1) (by simpa using ht)
  let p := localRow I a
  have hs : (∑ j, p j) < 0 := by simpa [p] using hneg
  have hp := local_rel I hx a ha
  have hm := mixed p hpos hp hs
  have hl := lower I a ha
  obtain ⟨hw,hzero,hcoeff⟩ := weight_spec p hl hs hm
  have key (q : Row) (hq : ∀ j,-2 ≤ q j) (hrel : ∑ j,(q j : ℝ)*x j = 0)
      (hcr : AngleDet.cross p q ≠ 0)
      (hwq : (∑ j, weight p j * q j) < 0 ∨ ((∀ j,-1 ≤ q j) ∧ (∑ j, weight p j * q j) ≤ 0)) :
      RationalAngles x := by
    obtain ⟨hd,he⟩ := AngleDet.independent hpos (by simpa [Fin.sum_univ_three] using hx)
      hp hrel hcr
    exact ⟨_,hd, AngleDet.denominator_small hw hq hwq hcoeff,he⟩
  by_cases hwtop : (∑ j, weight p j * top I j) ≤ 0
  · exact key (top I) (fun j => by have := top_lower I j; omega) (top_rel I hx hy)
      (transverse hl hs hm (top_lower I) ht ⟨i,hlarge⟩) (.inr ⟨top_lower I,hwtop⟩)
  obtain ⟨b,hb,hwq⟩ := negative I (weight p) (not_le.mp hwtop)
  refine key (localRow I b) (lower I b hb) (local_rel I hx b hb) ?_ (.inl hwq)
  intro hcr
  have hne : p ≠ 0 := fun h => by simp [h] at hs
  obtain ⟨r,hr⟩ := AngleDet.dependent hne hcr
  have h' : (∑ j, (weight p j:ℝ) * localRow I b j) < 0 := by exact_mod_cast hwq
  have hz' : (∑ j,(weight p j:ℝ)*p j) = 0 := by exact_mod_cast hzero
  have hh : (∑ j, (weight p j:ℝ) * localRow I b j) = r * ∑ j,(weight p j:ℝ)*p j := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [hr,mul_left_comm]
  rw [hh,hz',mul_zero] at h'
  exact lt_irrefl _ h'

end EP634.Fan
end
