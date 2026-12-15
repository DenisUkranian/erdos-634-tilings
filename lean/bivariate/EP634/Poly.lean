import EP634.Finite

/-!
Coordinate rows and the integral constraints for orientation and congruence.
-/

noncomputable section
namespace EP634.Plane.Poly

abbrev CoordsR (n : ℕ) (R : Type) := Option (Fin n) → Fin 7 → R
abbrev Coords (n : ℕ) := CoordsR n ℝ
abbrev Var (n : ℕ) := Option (Fin n) × Fin 7

variable {n : ℕ}

private def srcIndex (s : Slot n) : Fin 7 × Fin 7 :=
  match s.1 with
  | none => ![(0,1), (4,5), (2,3)] s.2
  | some _ => ![(0,1), (2,3), (4,5)] s.2

private def dstIndex (s : Slot n) : Fin 7 × Fin 7 :=
  match s.1 with
  | none => ![(4,5), (2,3), (0,1)] s.2
  | some _ => ![(2,3), (4,5), (0,1)] s.2

section Algebra
variable {R : Type} [CommRing R]

def srcR (x : CoordsR n R) (s : Slot n) : R × R :=
  (x s.1 (srcIndex s).1, x s.1 (srcIndex s).2)

def dstR (x : CoordsR n R) (s : Slot n) : R × R :=
  (x s.1 (dstIndex s).1, x s.1 (dstIndex s).2)

def detR (a b c : R × R) : R :=
  (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)

def d2R (a b : R × R) : R :=
  (a.1 - b.1)^2 + (a.2 - b.2)^2

def sidesR (r : Fin 7 → R) : R × R × R :=
  (d2R (r 2, r 3) (r 4, r 5), d2R (r 4, r 5) (r 0, r 1), d2R (r 0, r 1) (r 2, r 3))

def err (u v : R × R × R) : R :=
  (u.1 - v.1)^2 + ((u.2.1 - v.2.1)^2 + (u.2.2 - v.2.2)^2)

def shape (u v : R × R × R) : R :=
  let (a,b,c) := u
  err v (a,b,c) * (err v (b,c,a) * (err v (c,a,b) *
    (err v (a,c,b) * (err v (b,a,c) * err v (c,b,a)))))

def orient (r : Fin 7 → R) : R :=
  detR (r 0,r 1) (r 2,r 3) (r 4,r 5) * (r 6)^2 - 1

end Algebra

def face (x : Coords n) (i : Option (Fin n)) : Triangle :=
  ⟨(x i 0,x i 1), (x i 2,x i 3), (x i 4,x i 5)⟩

def target (x : Coords n) : Triangle := face x none

def tile (x : Coords n) (i : Fin n) : Triangle := face x (some i)

theorem src_eq (x : Coords n) (s : Slot n) :
    srcR x s = src (target x) (tile x) s := by
  rcases s with ⟨_ | i,k⟩ <;> fin_cases k <;> rfl

theorem dst_eq (x : Coords n) (s : Slot n) :
    dstR x s = dst (target x) (tile x) s := by
  rcases s with ⟨_ | i,k⟩ <;> fin_cases k <;> rfl

private theorem err_eq_zero (u v : ℝ × ℝ × ℝ) : err u v = 0 ↔ u = v := by
  unfold err
  rw [add_eq_zero_iff_of_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _)),
    add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)]
  simp only [sq_eq_zero_iff, sub_eq_zero, Prod.ext_iff]

theorem shape_eq_zero (x : Coords n) (i j : Fin n) :
    shape (sidesR (x (some i))) (sidesR (x (some j))) = 0 ↔
    (tile x i).Congruent (tile x j) := by
  change shape (tile x i).sides (tile x j).sides = 0 ↔ _
  simp only [shape, Triangle.Congruent, mul_eq_zero, err_eq_zero]

theorem sum_nonneg_real {ι : Type} [Fintype ι] {f : ι → ℝ}
    (h : ∀ i, 0 ≤ f i) : 0 ≤ ∑ i, f i :=
  Finset.sum_nonneg (fun i _ => h i)

theorem sum_zero_real {ι : Type} [Fintype ι] {f : ι → ℝ}
    (h : ∀ i, 0 ≤ f i) : (∑ i, f i) = 0 ↔ ∀ i, f i = 0 := by
  simp only [Finset.sum_eq_zero_iff_of_nonneg (fun i _ => h i), Finset.mem_univ, true_implies]

theorem pos_of_orient {x : Coords n} {i : Option (Fin n)}
    (h : orient (x i) = 0) : (face x i).Pos := by
  let t := face x i
  have he : det t.a t.b t.c * (x i 6)^2 = 1 := sub_eq_zero.mp h
  change 0 < det t.a t.b t.c
  by_contra! hn
  have hle := mul_nonpos_of_nonpos_of_nonneg hn (sq_nonneg (x i 6))
  linarith

def row (t : Triangle) : Fin 7 → ℝ :=
  ![t.a.1,t.a.2,t.b.1,t.b.2,t.c.1,t.c.2,Real.sqrt (det t.a t.b t.c)⁻¹]

theorem orient_row {t : Triangle} (ht : t.Pos) : orient (row t) = 0 := by
  change det t.a t.b t.c * (Real.sqrt (det t.a t.b t.c)⁻¹)^2 - 1 = 0
  rw [Real.sq_sqrt (inv_nonneg.mpr ht.le), mul_inv_cancel₀ ht.ne', sub_self]

def encode (T : Triangle) (tiles : Fin n → Triangle) : Coords n
  | none => row T
  | some i => row (tiles i)

end EP634.Plane.Poly
end
