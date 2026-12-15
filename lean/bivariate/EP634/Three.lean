import EP634.ThreeBase

/-!
# A three-variable integer polynomial for the two signs at once
After reducing modulo t d² = 1, even and odd powers contribute E + d O.
The equation t E² = O² tests both signs without introducing complex roots
because the two Heron constraints ensure t > 0 for every positive n.
-/

namespace EP634.Three
open MvPolynomial EP634.Four
open EP634.Heron (H act)

section Executable
open EP634.Exec (var con times plus minus powE sumE prodE)
local infixl:70 " ⊠ " => times
local infixl:65 " ⊞ " => plus
local infixl:65 " ⊟ " => minus

private def actionE (M : Mat) (i : Fin 3) : P3 := sumE fun j => con (M i j) ⊠ var j
private def tE (M : Mat) : P3 := con 2 ⊠ powE (prodE (Fin.append var (actionE M))) 2

private def heronE (x : Fin 3 → P3) : P3 :=
  (x 0 ⊞ x 1 ⊞ x 2) ⊠ (con 0 ⊟ x 0 ⊞ x 1 ⊞ x 2) ⊠
    (x 0 ⊟ x 1 ⊞ x 2) ⊠ (x 0 ⊞ x 1 ⊟ x 2)

private def partE (M : Mat) (f : P4) (e : ℕ) : P3 :=
  sumE fun d : f.support => if d.val 3 % 2 = e then
    con (f.coeff d.val) ⊠ (prodE fun i : Fin 3 => powE (var i) (d.val (Fin.castAdd 1 i))) ⊠
      powE (tE M) (f.totalDegree/2 - d.val 3 / 2) else con 0

@[noinline, nospecialize] def q3 (n : ℕ) (M : Mat) (p : P7) : P3 :=
  let f := q n M p
  powE (tE M ⊠ powE (partE M f 0) 2 ⊟ powE (partE M f 1) 2) 2 ⊞
    powE (heronE var ⊟ con 16) 2 ⊞
    powE (heronE (actionE M) ⊟ con 16 ⊠ powE (con n) 2) 2

private theorem actionE_eq (M : Mat) : actionE M = action M X := by
  funext i
  simp [actionE, action]

private theorem var_eq : (var : Fin 3 → P3) = X := funext Exec.var_eq

private theorem tE_eq (M : Mat) : tE M = t M X := by
  simp [tE,t,actionE_eq,var_eq,map_ofNat]

private theorem heronE_eq (x : Fin 3 → P3) : heronE x = heron x := by
  simp [heronE, heron]

private theorem partE_eq (M : Mat) (f : P4) (e : ℕ) : partE M f e = part M f e := by
  simp only [partE, part, Exec.sumE_eq, Exec.times_eq, Exec.con_eq, Exec.prodE_eq,
    Exec.powE_eq, Exec.var_eq, tE_eq, C_0]
  exact Finset.sum_coe_sort f.support (fun d => if d 3 % 2 = e then
    C (f.coeff d) * (∏ i : Fin 3, X i ^ (d (Fin.castAdd 1 i))) *
      (t M X)^(f.totalDegree/2 - d 3 / 2) else (0 : P3))

theorem q3_eq (n : ℕ) (M : Mat) (p : P7) : q3 n M p = q3R n M p := by
  simp [q3, q3R, tE_eq, partE_eq, heronE_eq, actionE_eq, var_eq, map_ofNat]

end Executable

private abbrev ev {k : ℕ} (x : Fin k → ℝ) := eval₂Hom (Int.castRingHom ℝ) x

private theorem ev_act (M : Mat) (x : Fin 3 → ℝ) (i : Fin 3) :
    ev x (action M X i) = act M x i := by
  simp only [action, ev, map_sum, map_mul, map_intCast, eval₂Hom_X', act]

private theorem ev_t (M : Mat) (x : Fin 3 → ℝ) :
    ev x (t M X) = t M x := by
  have he (i : Fin 6) : ev x (Fin.append X (action M X) i) =
      Fin.append x (action M x) i := by
    refine Fin.addCases (m:=3) (n:=3) ?_ ?_ i
    · intro j
      rw [Fin.append_left, Fin.append_left]
      exact eval₂Hom_X' _ _ _
    · intro j
      rw [Fin.append_right, Fin.append_right]
      exact ev_act M x j
  simp only [t, map_mul, map_ofNat, map_pow, map_prod, he]

private theorem ev_part (M : Mat) (x : Fin 3 → ℝ) (f : P4) (e : ℕ) :
    ev x (part M f e) = ∑ d ∈ f.support, if d 3 % 2 = e then
      ((f.coeff d : ℤ) : ℝ) * (∏ i : Fin 3, x i ^ (d (Fin.castAdd 1 i))) *
        (t M x)^(f.totalDegree/2 - d 3 / 2) else 0 := by
  rw [part,map_sum]
  refine Finset.sum_congr rfl (fun d _ => ?_)
  split
  · rw [map_mul, map_mul, map_prod, map_pow, ev_t]
    simp only [ev, eval₂Hom_C, Int.coe_castRingHom, map_pow, eval₂Hom_X']
  · exact map_zero _

theorem powers (T u : ℝ) (ht : T * u^2 = 1) (k D : ℕ) (hk : k ≤ D) :
    T^(D/2) * u^k = T^(D/2 - k/2) * u^(k%2) := by
  calc
    _ = T^(D/2 - k/2) * T^(k/2) * (u^(k%2) * (u^2)^(k/2)) := by
      rw [← pow_add, Nat.sub_add_cancel (Nat.div_le_div_right hk), ← pow_mul,
        ← pow_add, Nat.mod_add_div]
    _ = T^(D/2 - k/2) * u^(k%2) * (T*u^2)^(k/2) := by rw [mul_pow]; ring
    _ = _ := by rw [ht, one_pow, mul_one]

private theorem parity (M : Mat) (f : P4) (y : Fin 4 → ℝ)
    (ht : t M (sides y) * (y 3)^2 = 1) :
    (t M (sides y))^(f.totalDegree/2) * ev y f =
      ev (sides y) (part M f 0) + y 3 * ev (sides y) (part M f 1) := by
  rw [ev_part,ev_part, Finset.mul_sum, ← Finset.sum_add_distrib]
  conv_lhs => rhs; rw [f.as_sum,map_sum]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun d hd => ?_)
  have hl := le_totalDegree hd
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_castSucc] at hl
  have hl' : d 3 ≤ f.totalDegree := (Nat.le_add_left _ _).trans hl
  rw [ev, eval₂Hom_monomial, Finsupp.prod_fintype _ _ (by simp), Fin.prod_univ_castSucc]
  change t M (sides y) ^ (f.totalDegree / 2) * (((f.coeff d : ℤ) : ℝ) *
    ((∏ i : Fin 3, sides y i ^ d (Fin.castAdd 1 i)) * y 3 ^ d 3)) = _
  rw [← mul_assoc ((f.coeff d : ℤ) : ℝ), mul_left_comm, powers _ _ ht _ _ hl']
  rcases Nat.mod_two_eq_zero_or_one (d 3) with h|h <;> simp [h]
  ring

theorem norm_iff (T E O : ℝ) (hT : 0 < T) :
    T * E^2 = O^2 ↔ ∃ d : ℝ, T * d^2 = 1 ∧ E + d*O = 0 := by
  constructor
  · intro h
    let u := (Real.sqrt T)⁻¹
    have hu : T * u^2 = 1 := by
      rw [show u = _ from rfl, inv_pow, Real.sq_sqrt hT.le]
      exact mul_inv_cancel₀ hT.ne'
    have he : E^2 = (u*O)^2 := by
      rw [mul_pow, ← h, ← mul_assoc, mul_comm (u^2), hu, one_mul]
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp he with he|he
    · exact ⟨-u, by rw [neg_sq,hu], by rw [he, neg_mul, add_neg_cancel]⟩
    · exact ⟨u, hu, by rw [he,neg_add_cancel]⟩
  · rintro ⟨d,hd,h⟩
    rw [eq_neg_of_add_eq_zero_left h, neg_sq, mul_pow, ← mul_assoc, hd, one_mul]

private theorem sides_ne {x : Fin 3 → ℝ} (h : 0 < H x) (i : Fin 3) : x i ≠ 0 := by
  intro hz
  unfold H at h
  fin_cases i <;> dsimp at hz <;> rw [hz] at h
  · nlinarith [sq_nonneg ((x 1)^2 - (x 2)^2)]
  · nlinarith [sq_nonneg ((x 0)^2 - (x 2)^2)]
  · nlinarith [sq_nonneg ((x 0)^2 - (x 1)^2)]

private theorem t_pos {M : Mat} {x : Fin 3 → ℝ} (hx : 0 < H x) (ha : 0 < H (act M x)) :
    0 < t M x := by
  refine mul_pos (by norm_num) (sq_pos_of_ne_zero (Finset.prod_ne_zero_iff.mpr ?_))
  intro i _
  refine Fin.addCases (m:=3) (n:=3) ?_ ?_ i
  · intro j
    rw [Fin.append_left]
    exact sides_ne hx j
  · intro j
    rw [Fin.append_right]
    exact sides_ne ha j

private theorem q3_test (n : ℕ) (M : Mat) (p : P7) (x : Fin 3 → ℝ) :
    ev x (q3 n M p) = 0 ↔
    t M x * (ev x (part M (q n M p) 0))^2 = (ev x (part M (q n M p) 1))^2 ∧
    H x = 16 ∧ H (act M x) = 16 * (n:ℝ)^2 := by
  have hx : ev x (heron X) = H x := by
    simp only [heron, ev, H, map_mul, map_add, map_sub, map_neg, eval₂Hom_X']
  have ha : ev x (heron (action M X)) = H (act M x) := by
    simp only [heron, H, map_mul, map_add, map_sub, map_neg, ev_act]
  rw [q3_eq]
  simp only [q3R, map_add, map_pow, map_sub, map_mul, map_ofNat, map_natCast, ev_t, hx, ha]
  rw [add_eq_zero_iff_of_nonneg (by positivity) (sq_nonneg _),
    add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)]
  simp only [sq_eq_zero_iff, and_assoc, sub_eq_zero]

theorem q3_iff (n : ℕ) (M : Mat) (p : P7) (x : Fin 3 → ℝ) (hn : 0 < n) :
    eval₂ (Int.castRingHom ℝ) x (q3 n M p) = 0 ↔
    ∃ y, sides y = x ∧ eval₂ (Int.castRingHom ℝ) y (q n M p) = 0 := by
  change ev x (q3 n M p) = 0 ↔ _
  rw [q3_test]
  constructor
  · rintro ⟨h,hx,ha⟩
    have ht : 0 < t M x := t_pos (by rw [hx]; norm_num) (by rw [ha]; positivity)
    obtain ⟨d,hd,he⟩ := (norm_iff _ _ _ ht).mp h
    let y : Fin 4 → ℝ := ![x 0, x 1, x 2,d]
    have hy : sides y = x := by funext i; fin_cases i <;> rfl
    have hd' : t M (sides y) * (y 3)^2 = 1 := by rw [hy]; exact hd
    have hp := parity M (q n M p) y hd'
    rw [hy] at hp
    exact ⟨y,hy,(mul_eq_zero.mp (hp.trans he)).resolve_left (pow_ne_zero _ ht.ne')⟩
  · rintro ⟨y,rfl,h⟩
    obtain ⟨_,hd,hx,ha⟩ := (q_iff n M p y).mp h
    have ht : 0 < t M (sides y) := t_pos (by rw [hx]; norm_num) (by rw [ha]; positivity)
    have hd' : t M (sides y) * (y 3)^2 = 1 := by
      rw [t, mul_assoc, mul_comm _ ((y 3)^2), ← mul_assoc]
      exact hd
    refine ⟨(norm_iff _ _ _ ht).mpr ⟨y 3,hd',?_⟩,hx,ha⟩
    rw [← parity M (q n M p) y hd']
    exact mul_eq_zero_of_right _ h

end EP634.Three
