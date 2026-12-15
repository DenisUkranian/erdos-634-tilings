import EP634.TwoVertex

/-!
# Quadratic scale elimination in two variables
A chart with parameters b gives the unscaled side triple vertex σ b.
The two signs of the scale d satisfying K(b)d²=1 are real everywhere.
Splitting by total degree parity tests both signs simultaneously.
-/
namespace EP634.Two
open MvPolynomial
open EP634.Three (P3)

section Executable
open EP634.Exec (var con times plus minus powE sumE prodE)
local infixl:70 " ⊠ " => times
local infixl:65 " ⊞ " => plus
local infixl:65 " ⊟ " => minus

private def AE : P2 := con 1 ⊞ powE (var 0) 2
private def zE : P2 := con 2 ⊞ powE (var 1) 2
private def WE : Fin 3 → P2 :=
  ![(zE ⊟ con 1) ⊠ powE AE 2, (zE ⊟ con 1) ⊠ zE, powE AE 2 ⊞ zE]
private def KE : P2 := (zE ⊟ con 1) ⊠ zE ⊠ AE ⊠ WE 2
private def vertexE (σ : Equiv.Perm (Fin 3)) (i : Fin 3) : P2 :=
  ![WE 1 ⊞ WE 2, WE 0 ⊞ WE 2, WE 0 ⊞ WE 1] (σ i)

private def partE (σ : Equiv.Perm (Fin 3)) (p : P3) (e : ℕ) : P2 :=
  sumE fun d : p.support => if (∑ i, d.val i) % 2 = e then
    con (p.coeff d.val) ⊠ (prodE fun i => powE (vertexE σ i) (d.val i)) ⊠
      powE KE (p.totalDegree/2 - (∑ i, d.val i)/2) else con 0

@[noinline, nospecialize] def q2 (σ : Equiv.Perm (Fin 3)) (p : P3) : P2 :=
  KE ⊠ powE (partE σ p 0) 2 ⊟ powE (partE σ p 1) 2

private theorem KE_eq : KE = K X := by
  simp [KE, WE, AE, zE, K, W, A, z, map_ofNat]

private theorem vertexE_eq (σ : Equiv.Perm (Fin 3)) (i : Fin 3) :
    vertexE σ i = vertex σ X i := by
  simp [vertexE, vertex, WE, W, AE, zE, A, z, map_ofNat]

private theorem partE_eq (σ : Equiv.Perm (Fin 3)) (p : P3) (e : ℕ) :
    partE σ p e = part σ p e := by
  simp only [partE, part, Exec.sumE_eq, Exec.times_eq, Exec.con_eq, Exec.prodE_eq,
    Exec.powE_eq, vertexE_eq, KE_eq, C_0]
  exact Finset.sum_coe_sort p.support (fun d => if (∑ i, d i) % 2 = e then
    C (p.coeff d) * (∏ i, (vertex σ X i) ^ d i) *
      (K X)^(p.totalDegree/2 - (∑ i, d i)/2) else (0 : P2))

theorem q2_eq (σ : Equiv.Perm (Fin 3)) (p : P3) : q2 σ p = q2R σ p := by
  simp only [q2, q2R, KE_eq, partE_eq, Exec.times_eq, Exec.minus_eq, Exec.powE_eq]

end Executable

abbrev ev {k : ℕ} (x : Fin k → ℝ) := eval₂Hom (Int.castRingHom ℝ) x

theorem ev_K (b : Fin 2 → ℝ) : ev b (K X) = K b := by
  simp [ev, K, W, A, z, map_ofNat]

theorem ev_vertex (σ : Equiv.Perm (Fin 3)) (b : Fin 2 → ℝ) (i : Fin 3) :
    ev b (vertex σ X i) = vertex σ b i := by
  unfold vertex
  generalize σ i = j
  fin_cases j <;> simp [ev, W, A, z, map_ofNat]

private theorem ev_part (σ : Equiv.Perm (Fin 3)) (b : Fin 2 → ℝ) (p : P3) (e : ℕ) :
    ev b (part σ p e) = ∑ d ∈ p.support, if (∑ i, d i) % 2 = e then
      ((p.coeff d : ℤ) : ℝ) * (∏ i, (vertex σ b i) ^ (d i)) *
        (K b)^(p.totalDegree/2 - (∑ i, d i)/2) else 0 := by
  rw [part,map_sum]
  refine Finset.sum_congr rfl (fun d _ => ?_)
  split
  · rw [map_mul, map_mul, map_prod, map_pow, ev_K]
    simp only [map_pow, ev_vertex, ev, eval₂Hom_C, Int.coe_castRingHom]
  · exact map_zero _

theorem parity (σ : Equiv.Perm (Fin 3)) (p : P3) (b : Fin 2 → ℝ)
    (u : ℝ) (ht : K b * u^2 = 1) :
    (K b)^(p.totalDegree/2) * ev (fun i => u * vertex σ b i) p =
      ev b (part σ p 0) + u * ev b (part σ p 1) := by
  rw [ev_part,ev_part, Finset.mul_sum, ← Finset.sum_add_distrib]
  conv_lhs => rhs; rw [p.as_sum,map_sum]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun d hd => ?_)
  have hl := le_totalDegree hd
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at hl
  rw [ev, eval₂Hom_monomial, Finsupp.prod_fintype _ _ (by simp)]
  simp only [mul_pow, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, Int.coe_castRingHom]
  rw [mul_comm (u ^ (∑ i, d i)), ← mul_assoc ((p.coeff d : ℤ) : ℝ), mul_left_comm,
    Three.powers _ _ ht _ _ hl]
  rcases Nat.mod_two_eq_zero_or_one (∑ i, d i) with h|h <;> simp [h]
  ring

theorem q2_iff (σ : Equiv.Perm (Fin 3)) (p : P3) (b : Fin 2 → ℝ) :
    eval₂ (Int.castRingHom ℝ) b (q2 σ p) = 0 ↔
    ∃ d : ℝ, K b * d^2 = 1 ∧ eval₂ (Int.castRingHom ℝ) (fun i => d * vertex σ b i) p = 0 := by
  change ev b (q2 σ p) = 0 ↔ _
  rw [q2_eq, q2R, map_sub, map_mul, ev_K, map_pow, map_pow, sub_eq_zero,
    Three.norm_iff _ _ _ (K_pos b)]
  refine exists_congr (fun d => and_congr_right (fun hd => ?_))
  rw [← parity σ p b d hd, mul_eq_zero, or_iff_right (pow_ne_zero _ (K_pos b).ne')]
  rfl

end EP634.Two
