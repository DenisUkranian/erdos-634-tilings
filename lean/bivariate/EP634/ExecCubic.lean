import EP634.Cubic
import EP634.Executable

/-!
# Executable construction of a single polynomial for the dissection problem

All multiplications and sums take place in the sparse table representation.
Sample coordinates are integers. No division is used in the computation.
-/

namespace EP634.Exec
open EP634.Plane EP634.Plane.Poly

abbrev TilePoly (n : ℕ) := MvPolynomial (Var n) ℤ
variable {n : ℕ}

def detE (a b c : TilePoly n × TilePoly n) : TilePoly n :=
  minus (times (minus b.1 a.1) (minus c.2 a.2)) (times (minus b.2 a.2) (minus c.1 a.1))

def distE (a b : TilePoly n × TilePoly n) : TilePoly n :=
  plus (powE (minus a.1 b.1) 2) (powE (minus a.2 b.2) 2)

private def sidesE (r : Fin 7 → TilePoly n) : TilePoly n × TilePoly n × TilePoly n :=
  (distE (r 2, r 3) (r 4, r 5), distE (r 4, r 5) (r 0, r 1), distE (r 0, r 1) (r 2, r 3))

private def errE (u v : TilePoly n × TilePoly n × TilePoly n) : TilePoly n :=
  plus (powE (minus u.1 v.1) 2)
    (plus (powE (minus u.2.1 v.2.1) 2) (powE (minus u.2.2 v.2.2) 2))

private def shapeE (u v : TilePoly n × TilePoly n × TilePoly n) : TilePoly n :=
  let (a,b,c) := u
  times (errE v (a,b,c)) (times (errE v (b,c,a)) (times (errE v (c,a,b))
    (times (errE v (a,c,b)) (times (errE v (b,a,c)) (errE v (c,b,a))))))

def orientE (r : Fin 7 → TilePoly n) : TilePoly n :=
  minus (times (detE (r 0,r 1) (r 2,r 3) (r 4,r 5)) (powE (r 6) 2)) (con 1)

/-- The diagonal comparison is always zero, so no expansion is required. -/
def pairE (x : CoordsR n (TilePoly n)) (i j : Fin n) : TilePoly n :=
  if i = j then con 0
  else powE (shapeE (sidesE (x (some i))) (sidesE (x (some j)))) 2

private def projFactorE (a b p : TilePoly n × TilePoly n) (s z : ℕ) : TilePoly n :=
  minus (times (distE a b) (minus (minus (con z) p.1) (times p.2 (con s))))
    (plus (times (powE (minus b.1 a.1) 2) (powE (con s) 2))
      (times (times (minus b.1 a.1) (minus b.2 a.2)) (powE (con s) 3)))

private def mismatchE (x : CoordsR n (TilePoly n)) (s : Nodes n) (z : Values n) :
    TilePoly n :=
  minus
    (prodE fun i : Slot n => projFactorE (srcR x i) (dstR x i) (srcR x i) s.val z.val)
    (prodE fun i : Slot n => projFactorE (srcR x i) (dstR x i) (dstR x i) s.val z.val)

def cubic (n : ℕ) : TilePoly n :=
  let x : CoordsR n (TilePoly n) := fun i j => var (i,j)
  plus (sumE fun i => powE (orientE (x i)) 2)
    (plus (sumE fun i : Fin n => sumE (pairE x i))
      (sumE fun s : Nodes n => sumE fun z : Values n => powE (mismatchE x s z) 2))

private theorem errE_eq (u v : TilePoly n × TilePoly n × TilePoly n) :
    errE u v = err u v := by
  simp only [errE, err, plus_eq, powE_eq, minus_eq]

private theorem shapeE_eq (u v : TilePoly n × TilePoly n × TilePoly n) :
    shapeE u v = shape u v := by
  rcases u with ⟨a,b,c⟩
  simp only [shapeE, shape, times_eq, errE_eq]

private theorem sidesE_eq (r : Fin 7 → TilePoly n) : sidesE r = sidesR r := by
  simp only [sidesE, sidesR, distE, d2R, plus_eq, powE_eq, minus_eq]

theorem pairE_eq (x : CoordsR n (TilePoly n)) (i j : Fin n) :
    pairE x i j = (shape (sidesR (x (some i))) (sidesR (x (some j))))^2 := by
  by_cases h : i = j
  · subst j
    simp [pairE,shape,err]
  · simp only [pairE,if_neg h,powE_eq,shapeE_eq,sidesE_eq]

private theorem projFactorE_eq (a b p : TilePoly n × TilePoly n) (s z : ℕ) :
    projFactorE a b p s z = projFactor a b p s z := by
  simp only [projFactorE, projFactor, distE, d2R, minus_eq, times_eq, plus_eq,
    powE_eq, con_eq, map_natCast]

private theorem mismatchE_eq (x : CoordsR n (TilePoly n)) (s : Nodes n) (z : Values n) :
    mismatchE x s z = mismatch x s z := by
  simp only [mismatchE, mismatch, minus_eq, prodE_eq, projFactorE_eq]

theorem cubic_eq (n : ℕ) :
    cubic n = cubicR (fun i j => MvPolynomial.X (i,j) : CoordsR n (TilePoly n)) := by
  simp only [cubic, cubicR, orientE, orient, detE, detR, plus_eq, times_eq, minus_eq,
    sumE_eq, powE_eq, pairE_eq, mismatchE_eq, con_eq, MvPolynomial.C_1, var_eq]

theorem eval_cubic (x : Var n → ℝ) :
    MvPolynomial.eval₂ (Int.castRingHom ℝ) x (cubic n) = cubicR (Function.curry x) := by
  rw [cubic_eq]
  have h := map_cubicR (MvPolynomial.eval₂Hom (Int.castRingHom ℝ) x)
    (fun i j => MvPolynomial.X (i,j) : CoordsR n (TilePoly n))
  simp only [MvPolynomial.coe_eval₂Hom, MvPolynomial.eval₂_X] at h
  exact h

end EP634.Exec
