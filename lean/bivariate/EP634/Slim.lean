import EP634.ExecCubic
import EP634.CubicDegree

/-!
A sparse integer polynomial in 6n+3 coordinates.
The container starts at the origin with its second vertex on the x-axis.
Each tile's determinant is normalized to one. The container orientation
term becomes the constant one, replaced here by the squared area residual.
-/
namespace EP634.Slim
open EP634.Plane EP634.Plane.Poly MvPolynomial

abbrev Key (n : ℕ) := Fin 3 ⊕ (Fin n × Fin 6)

theorem card_key (n : ℕ) : Fintype.card (Key n) = 6 * n + 3 := by
  simp [Key, Nat.mul_comm, Nat.add_comm]

variable {n : ℕ} {R S : Type} [CommRing R] [CommRing S]

def unpack (x : Key n → R) : CoordsR n R
  | none => ![0, 0, x (.inl 0), 0, x (.inl 1), x (.inl 2), 0]
  | some i => ![x (.inr (i, 0)), x (.inr (i, 1)), x (.inr (i, 2)),
      x (.inr (i, 3)), x (.inr (i, 4)), x (.inr (i, 5)), 1]

noncomputable def form (x : Key n → R) : R :=
  (cubicR (unpack x) - 1) + (x (.inl 0) * x (.inl 2) - (n : R)) ^ 2

theorem map_unpack (f : R →+* S) (x : Key n → R) :
    (fun i j => f (unpack x i j)) = unpack (fun i => f (x i)) := by
  funext i j
  cases i <;> fin_cases j <;> simp [unpack]

theorem map_form (f : R →+* S) (x : Key n → R) :
    f (form x) = form (fun i => f (x i)) := by
  simp only [form, map_add, map_sub, map_cubicR, map_unpack, map_one,
    map_pow, map_mul, map_natCast]

private abbrev P (n : ℕ) := MvPolynomial (Key n) ℤ

private def substitute : Var n → P n
  | (none, j) => ![Exec.con 0, Exec.con 0, Exec.var (.inl 0), Exec.con 0,
      Exec.var (.inl 1), Exec.var (.inl 2), Exec.con 0] j
  | (some i, j) => ![Exec.var (.inr (i, 0)), Exec.var (.inr (i, 1)),
      Exec.var (.inr (i, 2)), Exec.var (.inr (i, 3)), Exec.var (.inr (i, 4)),
      Exec.var (.inr (i, 5)), Exec.con 1] j

private theorem substitute_eq (i : Option (Fin n)) (j : Fin 7) :
    substitute (i, j) = unpack (X : Key n → P n) i j := by
  cases i <;> simp [substitute, unpack]

/-- Executable substitution in the sparse support of the original polynomial. -/
def slimPoly (n : ℕ) : MvPolynomial (Key n) ℤ :=
  Exec.plus (Exec.minus (Exec.subst substitute (Exec.cubic n)) (Exec.con 1))
    (Exec.powE (Exec.minus (Exec.times (Exec.var (.inl 0)) (Exec.var (.inl 2)))
      (Exec.con n)) 2)

theorem slimPoly_eq (n : ℕ) : slimPoly n = form (X : Key n → P n) := by
  have h := map_cubicR (MvPolynomial.bind₁ (substitute (n := n))).toRingHom
    (fun i j => X (i,j) : CoordsR n (Exec.TilePoly n))
  change bind₁ substitute (cubicR (fun i j => X (i,j) : CoordsR n (Exec.TilePoly n))) =
    cubicR (fun i j => bind₁ (substitute (n := n)) (X (i,j))) at h
  simp only [bind₁_X_right, substitute_eq] at h
  simp only [slimPoly, Exec.plus_eq, Exec.minus_eq, Exec.powE_eq, Exec.times_eq,
    Exec.con_eq, Exec.var_eq, Exec.subst_eq, Exec.cubic_eq, C_1, map_natCast, h, form]

theorem eval_slim_ring (x : Key n → R) :
    MvPolynomial.eval₂ (Int.castRingHom R) x (slimPoly n) = form x := by
  rw [slimPoly_eq]
  have h := map_form (MvPolynomial.eval₂Hom (Int.castRingHom R) x) (X : Key n → P n)
  simp only [MvPolynomial.coe_eval₂Hom, MvPolynomial.eval₂_X] at h
  exact h

theorem eval_slim (x : Key n → ℝ) :
    MvPolynomial.eval₂ (Int.castRingHom ℝ) x (slimPoly n) = form x :=
  eval_slim_ring x

theorem degree_slim (n : ℕ) : (slimPoly n).totalDegree ≤ 18 * (n + 1) := by
  rw [slimPoly_eq, form]
  refine (totalDegree_add _ _).trans (max_le ?_ ?_)
  · refine (totalDegree_sub _ _).trans (max_le ?_ ?_)
    · apply EP634.Proj.degree_cubic_linear_affine
      intro i j
      cases i <;> fin_cases j <;> simp [unpack]
    · simp
  · apply (totalDegree_pow _ _).trans
    have hc : totalDegree (n : P n) = 0 := by
      simpa using (totalDegree_C (σ := Key n) (n : ℤ))
    refine (Nat.mul_le_mul_left 2 ((totalDegree_sub _ _).trans
      (max_le_max (totalDegree_mul _ _) hc.le))).trans ?_
    simp only [totalDegree_X]
    omega

end EP634.Slim
