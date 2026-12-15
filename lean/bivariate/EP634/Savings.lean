import EP634.Mono
import EP634.Thin

/-! A comparison of the exact cardinalities of the two integer search spaces. -/
namespace EP634.Box
open EP634.Opt
variable {ι : Type} [Fintype ι] [DecidableEq ι]

def radius (q : MvPolynomial ι ℤ) (A : ℕ) := bound q A + extent q

def radix (q : MvPolynomial ι ℤ) (A : ℕ) :=
  2 * radius q A * mesh (scaled q (scale q A)) (radius q A) + 1

abbrev Candidates (q : MvPolynomial ι ℤ) (A : ℕ) := ι → Fin (radix q A)

def cost (q : MvPolynomial ι ℤ) (A : ℕ) := (radix q A) ^ Fintype.card ι

theorem cost_card (q : MvPolynomial ι ℤ) (A : ℕ) :
    cost q A = Fintype.card (Candidates q A) := by
  simp only [cost, Candidates, Fintype.card_fun,Fintype.card_fin]

theorem cost_mono (q : MvPolynomial ι ℤ) {A B : ℕ} (h : A ≤ B) :
    cost q A ≤ cost q B := by
  have hu : radius q A ≤ radius q B := Nat.add_le_add_right (bound_mono q h) _
  have hm := mesh_scaled_mono q (scale_mono q h) hu
  unfold cost radix
  gcongr

def powerIndex (q : MvPolynomial ι ℤ) :=
  (width (system q) + 1) ^ (Fintype.card ι + 2)

theorem index_ge (q : MvPolynomial ι ℤ) : 2 ^ (Fintype.card ι + 2) ≤ powerIndex q := by
  have hw : 0 < width (system q) := by unfold width; positivity
  exact Nat.pow_le_pow_left (by omega) _

theorem coefficient_gain (q : MvPolynomial ι ℤ) :
    4 * 2^(powerIndex q - 3) * shortCap (system q) ≤ ceilingCap (system q) := by
  let a := shortCap (system q)
  have ha : 2 ≤ a := by
    have hw : 0 < maxWeight (system q) := by unfold maxWeight; omega
    have he : 0 < (width (system q) + 1) ^ (Fintype.card (Option ι) + 1) *
        maxWeight (system q) ^ ((Fintype.card (Option ι) + 1) * width (system q)) := by positivity
    unfold a shortCap
    rw [mul_assoc]
    omega
  have hj : 3 ≤ powerIndex q :=
    le_trans (show 3 ≤ 2^2 by decide) ((Nat.pow_le_pow_right (by decide : 0 < 2)
      (show 2 ≤ Fintype.card ι + 2 by omega)).trans (index_ge q))
  rw [cap_power, Fintype.card_option]
  change 4 * 2^(powerIndex q - 3) * a ≤ a ^ powerIndex q + 1
  calc
    _ = 2^(powerIndex q - 1) * a := by
      rw [show powerIndex q - 1 = 2 + (powerIndex q - 3) by omega,pow_add]; rfl
    _ ≤ a^(powerIndex q - 1) * a := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left ha _)
    _ = a^powerIndex q := by rw [← pow_succ, Nat.sub_add_cancel (show 1 ≤ powerIndex q by omega)]
    _ ≤ _ := Nat.le_succ _

private theorem mass_extra (r w A : ℕ) (hw : 1 ≤ w) (ha : 1 ≤ A) :
    2 + (r+2)*w ≤ w * mass r w A ((r+2)*w) := by
  have hh : r+4 ≤ 2^(r+2) := by
    have h : r < 2^r := Nat.lt_two_pow_self
    rw [pow_add]; omega
  have hj : r+4 ≤ (w+1)^(r+2) := hh.trans (Nat.pow_le_pow_left (by omega) _)
  have he : 1 ≤ ((r+2)*w+1)^(r*w) := Nat.one_le_pow _ _ (by omega)
  calc
    _ ≤ w * (r+4) := by nlinarith
    _ = w * ((r+4) * 1 * 1) := by ring
    _ ≤ _ := Nat.mul_le_mul_left w (Nat.mul_le_mul (Nat.mul_le_mul hj ha) he)

private theorem radius_gain (q : MvPolynomial ι ℤ) {A B k : ℕ}
    (ha : 1 ≤ A) (h : 4*k*A ≤ B) : 2*k * radius q A ≤ radius q B := by
  let r := Fintype.card ι
  let w := width (system q)
  let D := extent q
  let u := fun c => w * mass r w c D
  have hw : 1 ≤ w := by change 0 < w; unfold w width; positivity
  have hd : D = (r+2)*w := by simp only [D,extent,Fintype.card_option,r,w]
  have he : 2 + D ≤ u A := by unfold u; rw [hd]; exact mass_extra r w A hw ha
  have hu : 4*k*u A ≤ u B := by
    calc
      _ = u (4*k*A) := by unfold u mass; ring
      _ ≤ _ := by unfold u mass; gcongr
  change 2*k*(2+u A+D) ≤ 2+u B+D
  calc
    _ ≤ 2*k*(2*u A) := Nat.mul_le_mul_left _ (by omega)
    _ = 4*k*u A := by ring
    _ ≤ _ := by omega


private theorem radix_aux (u U m M k : ℕ) (hu : 2*k*u ≤ U)
    (hm : m ≤ M) (h1 : 0 < u) (h2 : 0 < m) :
    k*(2*u*m + 1) ≤ 2*U*M+1 := by
  have hl : 0 < 2*u*m := by positivity
  calc
    _ ≤ k * (2 * (2 * u * m)) := Nat.mul_le_mul_left _ (by omega)
    _ = 2 * (2*k*u) * m := by ring
    _ ≤ 2 * U * M := Nat.mul_le_mul (Nat.mul_le_mul_left _ hu) hm
    _ ≤ _ := Nat.le_succ _

private theorem radix_gain (q : MvPolynomial ι ℤ) {A B k : ℕ}
    (ha : 1 ≤ A) (hk : 1 ≤ k) (h : 4*k*A ≤ B) : k * radix q A ≤ radix q B := by
  have hh : A ≤ B := (Nat.le_mul_of_pos_left A (by omega : 0 < 4*k)).trans h
  have hu := radius_gain q ha h
  have hm := mesh_scaled_mono q (scale_mono q hh)
    (Nat.add_le_add_right (bound_mono q hh) (extent q))
  have h1 : 0 < radius q A := by simp only [radius, bound]; omega
  exact radix_aux _ _ _ _ _ hu hm h1 (Nat.succ_pos _)

/-- Saving in actual summands, at fixed input polynomial. -/
theorem grid_gain (q : MvPolynomial ι ℤ) {A : ℕ} (ha : A ≤ shortCap (system q)) :
    2^((powerIndex q - 3) * Fintype.card ι) * cost q A ≤ cost q (ceilingCap (system q)) := by
  have hr := radix_gain q (A := shortCap (system q)) (Nat.succ_pos _)
    (Nat.one_le_pow _ _ (by decide)) (coefficient_gain q)
  have ht := Nat.pow_le_pow_left hr (Fintype.card ι)
  rw [Nat.mul_pow, ← pow_mul] at ht
  exact (Nat.mul_le_mul_left _ (cost_mono q ha)).trans ht

theorem grid_hundred (q : MvPolynomial ι ℤ) (hr : 5 ≤ Fintype.card ι) {A : ℕ}
    (ha : A ≤ shortCap (system q)) :
    100 * cost q A < cost q (ceilingCap (system q)) := by
  have he : 128 ≤ powerIndex q :=
    (Nat.pow_le_pow_right (by decide : 0 < 2) (show 7 ≤ Fintype.card ι + 2 by omega)).trans
      (index_ge q)
  have hi : 7 ≤ (powerIndex q - 3) * Fintype.card ι :=
    (show 7 ≤ 125 * 5 by decide).trans (Nat.mul_le_mul (by omega) hr)
  have hlt : 100 < 2^((powerIndex q - 3) * Fintype.card ι) :=
    (show 100 < 2^7 by decide).trans_le (Nat.pow_le_pow_right (by decide) hi)
  have hc : 0 < cost q A := pow_pos (Nat.succ_pos _) _
  exact lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right hlt hc) (grid_gain q ha)

end EP634.Box
