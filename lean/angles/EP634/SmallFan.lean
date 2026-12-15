import EP634.InventoryBase

/-! Balance of the angle inventories. Short negative rows and small positive normals. -/
namespace EP634.Fan
open EP634.Plane EP634.Plane.Turn

abbrev Row := Fin 3 → ℤ

def weight (p : Row) (i : Fin 3) : ℤ :=
  if p i < 0 then ∑ j, max (p j) 0
  else if p i > 0 then ∑ j, max (-p j) 0 else 1

def coefficient (p : Row) : Row := ![p 2 - p 1, p 0 - p 2, p 1 - p 0]

def rowOf (a b c : Fin 6) : Row := ![(a:ℤ)-2,(b:ℤ)-2,(c:ℤ)-2]

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 4000 in
private theorem cases6 :
    ∀ a b c : Fin 6, let p := rowOf a b c
      (∑ i, p i) < 0 → (∃ i, 0 < p i) →
      (∀ i, 0 < weight p i) ∧ (∑ i, weight p i * p i) = 0 ∧
      ∀ i, (2 * (∑ j,weight p j) - 1) * |coefficient p i| ≤ 33 * weight p i := by
  decide +kernel

theorem weight_spec (p : Row) (hl : ∀ i, -2 ≤ p i)
    (hs : (∑ i, p i) < 0) (hp : ∃ i, 0 < p i) :
    (∀ i, 0 < weight p i) ∧ (∑ i, weight p i * p i) = 0 ∧
      ∀ i, (2 * (∑ j,weight p j) - 1) * |coefficient p i| ≤ 33 * weight p i := by
  have hu (i : Fin 3) : p i ≤ 3 := by
    have := hl 0
    have := hl 1
    have := hl 2
    rw [Fin.sum_univ_three] at hs
    fin_cases i <;> simp <;> omega
  let r (i : Fin 3) : Fin 6 := ⟨(p i + 2).toNat,by have := hu i; omega⟩
  have hr : rowOf (r 0) (r 1) (r 2) = p := by
    ext i
    have h : ∀ j : Fin 3, ((r j : ℕ) : ℤ)-2 = p j := by
      intro j
      simp only [r]
      have := hl j
      omega
    fin_cases i <;> first | exact h 0 | exact h 1 | exact h 2
  exact (hr ▸ cases6 (r 0) (r 1) (r 2) : (∑ i, p i) < 0 → (∃ i, 0 < p i) → _) hs hp

noncomputable section
def RationalAngles (x : Fin 3 → ℝ) : Prop :=
  ∃ d : ℕ, 0 < d ∧ d ≤ 33 ∧ ∃ z : Fin 3 → ℕ, (∀ i, 0 < z i) ∧
    ∑ i, z i = d ∧ ∀ i, x i * (d:ℝ) = (z i:ℝ) * Real.pi

variable {n : ℕ} {x y : Fin 3 → ℝ}

def top (I : Inventory x y n) (i : Fin 3) : ℤ := (∑ j, (I.e j i : ℤ)) - 1

def localRow (I : Inventory x y n) (a : Point) (i : Fin 3) : ℤ := (I.c a i : ℤ) - I.k a

theorem lower (I : Inventory x y n) (a : Point) (ha : a ∈ I.S) (i) :
    -2 ≤ localRow I a i := by
  have := I.bound a ha
  unfold localRow
  omega

theorem top_lower (I : Inventory x y n) (i) : -1 ≤ top I i := by
  have h : 0 ≤ ∑ j, (I.e j i : ℤ) := Finset.sum_nonneg fun _ _ => by positivity
  unfold top
  omega

theorem top_rel (I : Inventory x y n) (hx : ∑ i, x i = Real.pi)
    (hy : ∑ i, y i = Real.pi) : ∑ i, (top I i : ℝ)* x i = 0 := by
  simp only [top,Int.cast_sub,Int.cast_sum,Int.cast_natCast,Int.cast_one,sub_mul,one_mul,
    Finset.sum_sub_distrib,Finset.sum_mul]
  rw [Finset.sum_comm]
  simp_rw [I.corners]
  rw [hx,hy,sub_self]

theorem local_rel (I : Inventory x y n) (hx : ∑ i, x i = Real.pi) (a : Point) (ha : a ∈ I.S) :
    ∑ i, (localRow I a i : ℝ) * x i = 0 := by
  simp only [localRow,Int.cast_sub,Int.cast_natCast,sub_mul,Finset.sum_sub_distrib,
    ← Finset.mul_sum,I.inner a ha,hx,sub_self]

theorem collective (I : Inventory x y n) (w : Row) :
    (∑ i, w i * top I i) + (∑ a ∈ I.S, ∑ i, w i * localRow I a i) = 0 := by
  rw [Finset.sum_comm (s:=I.S),← Finset.sum_add_distrib]
  apply Finset.sum_eq_zero
  intro i _
  have h₁ : (∑ j,(I.e j i : ℤ)) + ∑ a ∈ I.S, (I.c a i : ℤ) = n := by exact_mod_cast I.totals i
  have h₂ : (∑ a ∈ I.S, (I.k a : ℤ)) + 1 = n := by exact_mod_cast I.mass
  rw [← Finset.mul_sum,← mul_add]
  simp only [top, localRow, Finset.sum_sub_distrib]
  rw [show (∑ j,(I.e j i : ℤ)) - 1 + ((∑ a ∈ I.S,(I.c a i : ℤ)) - ∑ a ∈ I.S,(I.k a : ℤ)) = 0 by omega,mul_zero]

theorem negative (I : Inventory x y n) (w : Row) (h : 0 < ∑ i, w i * top I i) :
    ∃ a ∈ I.S, (∑ i, w i * localRow I a i) < 0 := by
  by_contra! hn
  have hp : 0 ≤ ∑ a ∈ I.S, ∑ i, w i * localRow I a i := Finset.sum_nonneg hn
  linarith [collective I w]

theorem mixed (p : Row) (hx : ∀ i, 0 < x i) (h : (∑ i,(p i : ℝ)*x i) = 0)
    (hneg : (∑ i,p i) < 0) : ∃ i, 0 < p i := by
  by_contra! hn
  have hz := (Finset.sum_eq_zero_iff_of_nonpos (s:=Finset.univ) (f:=fun i => (p i : ℝ)*x i)
    (fun i _ => mul_nonpos_of_nonpos_of_nonneg (by exact_mod_cast hn i) (hx i).le)).mp h
  have h0 (i : Fin 3) : p i = 0 := by
    exact_mod_cast (mul_eq_zero.mp (hz i (Finset.mem_univ _))).resolve_right (hx i).ne'
  simp [h0] at hneg

end
end EP634.Fan
