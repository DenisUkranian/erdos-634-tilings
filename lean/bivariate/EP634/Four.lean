import EP634.FourBase

/-!
# Simultaneous substitution for the six edge factors

The first three variables are the tile side lengths multiplied by √2.
An auxiliary variable with 2 d² P² = 1 clears all denominators while
retaining either sign of the target base. Here P is the product of all
six scaled lengths. Two area checks cut out both Heron quartics.
-/

namespace EP634.Four
open MvPolynomial
open EP634.Heron (H act)

section Executable
open EP634.Exec (var con times plus minus powE sumE prodE)
local infixl:70 " ⊠ " => times
local infixl:65 " ⊞ " => plus
local infixl:65 " ⊟ " => minus

private def sidesE (i : Fin 3) : P4 := var (Fin.castAdd 1 i)
private def actionE (M : Mat) (i : Fin 3) : P4 := sumE fun j => con (M i j) ⊠ sidesE j
private def valsE (M : Mat) : Fin 6 → P4 := Fin.append sidesE (actionE M)
private def omitE (v : Fin 6 → P4) (i : Fin 6) : P4 :=
  prodE fun j => if j = i then con 1 else v j

private def liftE (M : Mat) (i : Fin 7) : P4 :=
  let v := valsE M
  let P := prodE v
  if h : i.val < 6 then con 2 ⊠ powE (var 3) 2 ⊠ P ⊠ omitE v ⟨i.val,h⟩
  else var 3 ⊠ powE P 2

private def heronE (x : Fin 3 → P4) : P4 :=
  (x 0 ⊞ x 1 ⊞ x 2) ⊠ (con 0 ⊟ x 0 ⊞ x 1 ⊞ x 2) ⊠
    (x 0 ⊟ x 1 ⊞ x 2) ⊠ (x 0 ⊞ x 1 ⊟ x 2)

@[noinline, nospecialize] def q (n : ℕ) (M : Mat) (p : P7) : P4 :=
  powE (Exec.subst (liftE M) p) 2 ⊞
    powE (con 2 ⊠ powE (var 3) 2 ⊠ powE (prodE (valsE M)) 2 ⊟ con 1) 2 ⊞
    powE (heronE sidesE ⊟ con 16) 2 ⊞
    powE (heronE (actionE M) ⊟ con 16 ⊠ powE (con n) 2) 2

private theorem sidesE_eq : sidesE = sides X := by
  funext i
  simp only [sidesE, Exec.var_eq, sides]

private theorem actionE_eq (M : Mat) : actionE M = action M (sides X) := by
  funext i
  simp only [actionE, sidesE_eq, Exec.sumE_eq, Exec.times_eq, Exec.con_eq, action]
  simp

private theorem valsE_eq (M : Mat) : valsE M = vals M X := by
  rw [valsE, sidesE_eq, actionE_eq]
  rfl

private theorem omitE_eq (v : Fin 6 → P4) (i : Fin 6) :
    omitE v i = ∏ j ∈ Finset.univ.erase i, v j := by
  simp only [omitE, Exec.prodE_eq, Exec.con_eq, C_1]
  rw [← Finset.prod_erase Finset.univ (f := fun j => if j = i then 1 else v j)
    (a := i) (by simp)]
  refine Finset.prod_congr rfl (fun j hj => ?_)
  exact if_neg (Finset.mem_erase.mp hj).1

private theorem liftE_eq (M : Mat) : liftE M = lift M X := by
  funext i
  simp [liftE, lift, valsE_eq, omitE_eq, map_ofNat]

private theorem heronE_eq (x : Fin 3 → P4) : heronE x = heron x := by
  simp [heronE, heron]

theorem q_eq (n : ℕ) (M : Mat) (p : P7) : q n M p = qR n M p := by
  simp [q, qR, liftE_eq, valsE_eq, heronE_eq, actionE_eq, sidesE_eq, map_ofNat]

end Executable

section Maps
variable {R S : Type} [CommRing R] [CommRing S]

private theorem map_action (f : R →+* S) (M : Mat) (x : Fin 3 → R) (i : Fin 3) :
    f (action M x i) = action M (fun j => f (x j)) i := by
  simp only [action, map_sum, map_mul, map_intCast]

private theorem map_heron (f : R →+* S) (x : Fin 3 → R) :
    f (heron x) = heron (fun j => f (x j)) := by
  simp only [heron, map_mul, map_neg, map_add, map_sub]

private theorem map_vals (f : R →+* S) (M : Mat) (y : Fin 4 → R) (i : Fin 6) :
    f (vals M y i) = vals M (fun j => f (y j)) i := by
  fin_cases i
  · rfl
  · rfl
  · rfl
  · exact map_action f M (sides y) 0
  · exact map_action f M (sides y) 1
  · exact map_action f M (sides y) 2

private theorem map_lift (f : R →+* S) (M : Mat) (y : Fin 4 → R) :
    (fun i => f (lift M y i)) = lift M (fun j => f (y j)) := by
  funext i
  simp only [lift]
  split <;> simp only [map_mul, map_pow, map_ofNat, map_prod, map_vals]

end Maps

private theorem four_sq (a b c d : ℝ) :
    a^2 + b^2 + c^2 + d^2 = 0 ↔ a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  rw [add_eq_zero_iff_of_nonneg (by positivity) (sq_nonneg _),
    add_eq_zero_iff_of_nonneg (by positivity) (sq_nonneg _),
    add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)]
  simp only [sq_eq_zero_iff, and_assoc]

theorem q_iff (n : ℕ) (M : Mat) (p : P7) (y : Fin 4 → ℝ) :
    eval₂ (Int.castRingHom ℝ) y (q n M p) = 0 ↔
    eval₂ (Int.castRingHom ℝ) (lift M y) p = 0 ∧
    2 * (y 3)^2 * (∏ i, vals M y i)^2 = 1 ∧
    H (sides y) = 16 ∧ H (act M (sides y)) = 16 * (n:ℝ)^2 := by
  change eval₂Hom (Int.castRingHom ℝ) y (q n M p) = 0 ↔ _
  rw [q_eq,qR]
  simp only [map_add, map_pow, map_sub, map_mul, map_prod, map_ofNat, map_natCast, map_one,
    eval₂Hom_bind₁, map_lift, map_heron, map_vals, map_action]
  simp only [coe_eval₂Hom, eval₂_X, sides, four_sq, sub_eq_zero]
  rfl

theorem lift_mul (M : Mat) (y : Fin 4 → ℝ)
    (hd : 2 * (y 3)^2 * (∏ i, vals M y i)^2 = 1) (i : Fin 6) :
    lift M y (Fin.castAdd 1 i) * vals M y i = 1 := by
  have hi : (Fin.castAdd 1 i).val < 6 := i.isLt
  simp only [lift, dif_pos hi]
  change (2 * (y 3)^2 * (∏ j, vals M y j) * ∏ j ∈ Finset.univ.erase i, vals M y j)
    * vals M y i = 1
  rw [mul_assoc, Finset.prod_erase_mul _ _ (Finset.mem_univ i), mul_assoc, ← sq]
  exact hd

theorem lift_sq (M : Mat) (y : Fin 4 → ℝ)
    (hd : 2 * (y 3)^2 * (∏ i, vals M y i)^2 = 1) :
    2 * (lift M y 6)^2 = (∏ i, vals M y i)^2 := by
  change 2 * (y 3 * (∏ i, vals M y i)^2)^2 = (∏ i, vals M y i)^2
  rw [mul_pow, ← mul_assoc, sq ((∏ i, vals M y i)^2), ← mul_assoc, hd, one_mul]

private theorem inverse_sign {r P : ℝ} (hp : P ≠ 0) (hr : 2 * r^2 = P^2) :
    ∃ d : ℝ, 2 * d^2 * P^2 = 1 ∧ d * P^2 = r := by
  refine ⟨r / P^2, ?_, div_mul_cancel₀ _ (pow_ne_zero 2 hp)⟩
  rw [div_pow, ← mul_div_assoc, hr]
  field_simp
  ring

theorem exists_q (n : ℕ) (M : Mat) (p : P7) (x : Fin 3 → ℝ) (r : Fin 7 → ℝ)
    (hx : H x = 16) (ha : H (act M x) = 16 * (n:ℝ)^2)
    (hv : ∀ i, 0 < Fin.append x (act M x) i)
    (hr : ∀ i : Fin 6, r (Fin.castAdd 1 i) * Fin.append x (act M x) i = 1)
    (hs : 2*(r 6)^2 = (∏ i, Fin.append x (act M x) i)^2)
    (hp : eval₂ (Int.castRingHom ℝ) r p = 0) :
    ∃ y, sides y = x ∧ eval₂ (Int.castRingHom ℝ) y (q n M p) = 0 := by
  let v := Fin.append x (act M x)
  have hpos : 0 < ∏ i, v i := Finset.prod_pos (fun i _ => hv i)
  obtain ⟨d,hd,he⟩ := inverse_sign hpos.ne' hs
  let y : Fin 4 → ℝ := ![x 0, x 1, x 2, d]
  have hy : sides y = x := by funext i; fin_cases i <;> rfl
  have hvals : vals M y = v := by rw [vals, hy]; rfl
  have hden : 2 * (y 3)^2 * (∏ i, vals M y i)^2 = 1 := by rw [hvals]; exact hd
  have hsame : lift M y = r := by
    funext i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · change y 3 * (∏ i, vals M y i)^2 = r 6
      rw [hvals]
      exact he
    · have hi := lift_mul M y hden j
      rw [hvals] at hi
      exact mul_right_cancel₀ (hv j).ne' (hi.trans (hr j).symm)
  refine ⟨y,hy,(q_iff n M p y).mpr ?_⟩
  rw [hsame,hy]
  exact ⟨hp,hden,hx,ha⟩

end EP634.Four
