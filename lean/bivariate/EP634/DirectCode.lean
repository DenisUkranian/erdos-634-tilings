import EP634.CompileCode

/-!
# Direct twelve-variable compilation

The geometric circuit takes coordinate polynomials as inputs. All arithmetic
takes place in the final twelve variables, so neither the 7(n+1)-variable
polynomial nor its 6n+3-variable specialization needs to be expanded first.
-/
namespace EP634.Code
open EP634.Plane EP634.Plane.Poly MvPolynomial
open EP634.Exec (plus plus_eq minus minus_eq con con_eq times times_eq powE powE_eq
  sumE sumE_eq prodE prodE_eq)

variable {n : ℕ}
namespace Direct

abbrev P := MvPolynomial Key ℤ

def detE (a b c : P × P) : P :=
  minus (times (minus b.1 a.1) (minus c.2 a.2)) (times (minus b.2 a.2) (minus c.1 a.1))

def distE (a b : P × P) : P :=
  plus (powE (minus a.1 b.1) 2) (powE (minus a.2 b.2) 2)

private def sidesE (r : Fin 7 → P) : P × P × P :=
  (distE (r 2, r 3) (r 4, r 5), distE (r 4, r 5) (r 0, r 1), distE (r 0, r 1) (r 2, r 3))

private def errE (u v : P × P × P) : P :=
  plus (powE (minus u.1 v.1) 2)
    (plus (powE (minus u.2.1 v.2.1) 2) (powE (minus u.2.2 v.2.2) 2))

private def shapeE (u v : P × P × P) : P :=
  let (a,b,c) := u
  times (errE v (a,b,c)) (times (errE v (b,c,a)) (times (errE v (c,a,b))
    (times (errE v (a,c,b)) (times (errE v (b,a,c)) (errE v (c,b,a))))))

def orientE (r : Fin 7 → P) : P :=
  minus (times (detE (r 0,r 1) (r 2,r 3) (r 4,r 5)) (powE (r 6) 2)) (con 1)

/-- The diagonal comparison is always zero, so no expansion is required. -/
def pairE (x : CoordsR n P) (i j : Fin n) : P :=
  if i = j then con 0
  else powE (shapeE (sidesE (x (some i))) (sidesE (x (some j)))) 2

private def projFactorE (a b p : P × P) (s z : ℕ) : P :=
  minus (times (distE a b) (minus (minus (con z) p.1) (times p.2 (con s))))
    (plus (times (powE (minus b.1 a.1) 2) (powE (con s) 2))
      (times (times (minus b.1 a.1) (minus b.2 a.2)) (powE (con s) 3)))

private def mismatchE (x : CoordsR n P) (s : Nodes n) (z : Values n) :
    P :=
  minus
    (prodE fun i : Slot n => projFactorE (srcR x i) (dstR x i) (srcR x i) s.val z.val)
    (prodE fun i : Slot n => projFactorE (srcR x i) (dstR x i) (dstR x i) s.val z.val)

def run (x : CoordsR n P) : P :=
  plus (sumE fun i => powE (orientE (x i)) 2)
    (plus (sumE fun i : Fin n => sumE (pairE x i))
      (sumE fun s : Nodes n => sumE fun z : Values n => powE (mismatchE x s z) 2))

private theorem errE_eq (u v : P × P × P) :
    errE u v = err u v := by
  simp only [errE, err, plus_eq, powE_eq, minus_eq]

private theorem shapeE_eq (u v : P × P × P) :
    shapeE u v = shape u v := by
  rcases u with ⟨a,b,c⟩
  simp only [shapeE, shape, times_eq, errE_eq]

private theorem sidesE_eq (r : Fin 7 → P) : sidesE r = sidesR r := by
  simp only [sidesE, sidesR, distE, d2R, plus_eq, powE_eq, minus_eq]

theorem pairE_eq (x : CoordsR n P) (i j : Fin n) :
    pairE x i j = (shape (sidesR (x (some i))) (sidesR (x (some j))))^2 := by
  by_cases h : i = j
  · subst j
    simp [pairE,shape,err]
  · simp only [pairE,if_neg h,powE_eq,shapeE_eq,sidesE_eq]

private theorem projFactorE_eq (a b p : P × P) (s z : ℕ) :
    projFactorE a b p s z = projFactor a b p s z := by
  simp only [projFactorE, projFactor, distE, d2R, minus_eq, times_eq, plus_eq,
    powE_eq, con_eq, map_natCast]

private theorem mismatchE_eq (x : CoordsR n P) (s : Nodes n) (z : Values n) :
    mismatchE x s z = mismatch x s z := by
  simp only [mismatchE, mismatch, minus_eq, prodE_eq, projFactorE_eq]

theorem run_eq (x : CoordsR n P) : run x = cubicR x := by
  simp only [run, cubicR, orientE, orient, detE, detR, plus_eq, times_eq, minus_eq,
    sumE_eq, powE_eq, pairE_eq, mismatchE_eq, con_eq, MvPolynomial.C_1]

def unpackE (x : Slim.Key n → P) : CoordsR n P
  | none => ![con 0, con 0, x (.inl 0), con 0, x (.inl 1), x (.inl 2), con 0]
  | some i => ![x (.inr (i,0)), x (.inr (i,1)), x (.inr (i,2)),
      x (.inr (i,3)), x (.inr (i,4)), x (.inr (i,5)), con 1]

theorem unpackE_eq (x : Slim.Key n → P) : unpackE x = Slim.unpack x := by
  funext i
  cases i <;> simp [unpackE, Slim.unpack]

def formE (x : Slim.Key n → P) : P :=
  plus (minus (run (unpackE x)) (con 1))
    (powE (minus (times (x (.inl 0)) (x (.inl 2))) (con n)) 2)

theorem formE_eq (x : Slim.Key n → P) : formE x = Slim.form x := by
  simp only [formE, plus_eq, minus_eq, times_eq, powE_eq, con_eq, map_natCast,
    run_eq, unpackE_eq, Slim.form, C_1]

end Direct

/-- Compute the polynomial directly from the shared reconstructed coordinates. -/
def direct (w : Word n) : MvPolynomial Key ℤ :=
  Direct.formE (rawE w)

theorem direct_eq (w : Word n) : direct w = poly w := by
  rw [direct, Direct.formE_eq, poly, ← rawE_eq, Slim.slimPoly_eq]
  have h := Slim.map_form (bind₁ (rawE w)).toRingHom
    (X : Slim.Key n → MvPolynomial (Slim.Key n) ℤ)
  change bind₁ (rawE w) (Slim.form (X : Slim.Key n → MvPolynomial (Slim.Key n) ℤ)) =
    Slim.form (fun i => bind₁ (rawE w) (X i)) at h
  simp only [bind₁_X_right] at h
  exact h.symm

theorem direct_eq_compiled (w : Word n) : direct w = compiled w := by
  rw [direct_eq, compiled_eq]

end EP634.Code
