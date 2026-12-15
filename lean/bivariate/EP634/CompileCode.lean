import EP634.Raw

/-!
# Compiling the traversal to sparse integer polynomials

The list of decoded triples is shared by all coordinate lookups.
Each sparse operation is certified against the corresponding ring operation.
-/
namespace EP634.Code
open EP634.Plane MvPolynomial
variable {n : ℕ}

private abbrev PolyCompileCode := MvPolynomial Key ℤ

private def rootE : Tri PolyCompileCode :=
  ((Exec.con 0, Exec.con 0), (Exec.var (.inl 0), Exec.con 0),
    (Exec.var (.inl 1), Exec.var (.inl 2)))

private def hingeE (a b : PolyCompileCode × PolyCompileCode) (p u v w : PolyCompileCode) (s : Bool) : PolyCompileCode × PolyCompileCode :=
  let k := if s then Exec.times p u else Exec.minus (Exec.con 0) (Exec.times p u)
  let dx := Exec.minus b.1 a.1
  let dy := Exec.minus b.2 a.2
  (Exec.plus a.1 (Exec.times k (Exec.minus (Exec.times v dx) (Exec.times w dy))),
   Exec.plus a.2 (Exec.times k (Exec.plus (Exec.times v dy) (Exec.times w dx))))

private def stepE (l : Tag) (t : Tri PolyCompileCode) : Tri PolyCompileCode :=
  let a := vertex t l.1.1
  let b := vertex t l.1.2
  let p : PolyCompileCode := Exec.var (.inr (.inr l.2.1))
  let r : PolyCompileCode := Exec.var (.inr (.inr (Fin.castAdd 3 l.2.2.1)))
  let u : PolyCompileCode := Exec.var (.inr (.inl l.2.2.1))
  let v : PolyCompileCode := Exec.var (.inr (.inl l.2.2.2.1))
  let w : PolyCompileCode := Exec.var (.inr (.inl l.2.2.2.2.1))
  let s := l.2.2.2.2.2.1
  turn l.2.2.2.2.2.2 (hingeE a b p r (Exec.times (Exec.con 2) u) (Exec.con 0) s)
    a (hingeE a b p r (Exec.minus (Exec.plus u v) w) (Exec.con (-2)) s)

private theorem rootE_eq : rootE = root (X : Key → PolyCompileCode) := by
  simp [rootE, root]

private theorem hingeE_eq (a b : PolyCompileCode × PolyCompileCode) (p u v w : PolyCompileCode) (s : Bool) :
    hingeE a b p u v w s = hinge a b p u v w s := by
  simp only [hingeE, hinge, orientSign, Exec.times_eq, Exec.plus_eq, Exec.minus_eq,
    Exec.con_eq, C_0, zero_sub]

private theorem stepE_eq : stepE = step (X : Key → PolyCompileCode) := by
  funext l t
  simp [stepE, step, hingeE_eq]

/-- Coordinates reconstructed by a single traversal, ready for substitution. -/
def rawE (w : Word n) : Slim.Key n → MvPolynomial Key ℤ :=
  let tiles := decode stepE rootE (List.ofFn w)
  fun k => match k with
  | .inl i => Exec.var (.inl i)
  | .inr (i,j) => flatten (tiles[i.val]?.getD rootE) j

theorem rawE_eq (w : Word n) :
    rawE w = raw (List.ofFn w) (X : Key → MvPolynomial Key ℤ) := by
  funext k
  rcases k with i | ⟨i,j⟩ <;> simp only [rawE, raw_root, raw_tile, recover, stepE_eq, rootE_eq, Exec.var_eq]

/-- An executable polynomial in the twelve shared variables. -/
def compiled (w : Word n) : MvPolynomial Key ℤ :=
  Exec.subst (rawE w) (Slim.slimPoly n)

theorem compiled_eq (w : Word n) : compiled w = poly w := by
  rw [compiled, Exec.subst_eq, rawE_eq, poly]

end EP634.Code
