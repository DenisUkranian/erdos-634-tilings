import EP634.Raw
import EP634.BindDegree

/-!
# Total degree of a coded tiling polynomial

A descent adds at most three to the degree of every coordinate.
Only descents emit triangles. The i-th output (starting at zero)
therefore has degree at most 1 + 3(i+1), even for malformed words.
The decoder reads only the first n outputs.
-/
namespace EP634.Code
open EP634.Plane MvPolynomial
private abbrev PolyCodeDegree := MvPolynomial Key ℤ

private def pointD (d : ℕ) (p : PolyCodeDegree × PolyCodeDegree) : Prop :=
  p.1.totalDegree ≤ d ∧ p.2.totalDegree ≤ d

private def triD (d : ℕ) (t : Tri PolyCodeDegree) : Prop :=
  pointD d t.1 ∧ pointD d t.2.1 ∧ pointD d t.2.2

variable {d e : ℕ} {p q : PolyCodeDegree} {t : Tri PolyCodeDegree}

private theorem point_mono {a : PolyCodeDegree × PolyCodeDegree} (ha : pointD d a) (h : d ≤ e) :
    pointD e a := ⟨ha.1.trans h,ha.2.trans h⟩

private theorem tri_mono (ht : triD d t) (h : d ≤ e) : triD e t :=
  ⟨point_mono ht.1 h,point_mono ht.2.1 h,point_mono ht.2.2 h⟩

private theorem plusD (hp : p.totalDegree ≤ d) (hq : q.totalDegree ≤ d) :
    (p+q).totalDegree ≤ d := (totalDegree_add _ _).trans (max_le hp hq)

private theorem minusD (hp : p.totalDegree ≤ d) (hq : q.totalDegree ≤ d) :
    (p-q).totalDegree ≤ d := (totalDegree_sub _ _).trans (max_le hp hq)

private theorem timesD (hp : p.totalDegree ≤ d) (hq : q.totalDegree ≤ e) :
    (p*q).totalDegree ≤ d+e := (totalDegree_mul _ _).trans (add_le_add hp hq)

private theorem hingeD {a b : PolyCodeDegree × PolyCodeDegree} (ha : pointD d a) (hb : pointD d b)
    {r u v w : PolyCodeDegree} (hr : r.totalDegree ≤ 1) (hu : u.totalDegree ≤ 1)
    (hv : v.totalDegree ≤ 1) (hw : w.totalDegree ≤ 1) (s : Bool) :
    pointD (d+3) (hinge a b r u v w s) := by
  have hk : (orientSign s (r*u)).totalDegree ≤ 2 := by
    cases s <;> simp only [orientSign,Bool.false_eq_true,if_false,if_true,totalDegree_neg] <;>
      exact timesD hr hu
  have hx := minusD hb.1 ha.1
  have hy := minusD hb.2 ha.2
  have hd : 2 + (1+d) ≤ d+3 := by omega
  exact ⟨plusD (ha.1.trans (by omega))
      ((timesD hk (minusD (timesD hv hx) (timesD hw hy))).trans hd),
    plusD (ha.2.trans (by omega))
      ((timesD hk (plusD (timesD hv hy) (timesD hw hx))).trans hd)⟩

private theorem vertexD (ht : triD d t) (i : Fin 3) : pointD d (vertex t i) := by
  fin_cases i
  · exact ht.1
  · exact ht.2.1
  · exact ht.2.2

private theorem turnD (i : Fin 3) {a b c : PolyCodeDegree × PolyCodeDegree}
    (ha : pointD d a) (hb : pointD d b) (hc : pointD d c) :
    triD d (turn i a b c) := by
  fin_cases i
  · exact ⟨ha,hb,hc⟩
  · exact ⟨hc,ha,hb⟩
  · exact ⟨hb,hc,ha⟩

private theorem stepD (ht : triD d t) (l : Tag) :
    triD (d+3) (step X l t) := by
  have a := vertexD ht l.1.1
  have b := vertexD ht l.1.2
  have varD (i : Key) : (X i : PolyCodeDegree).totalDegree ≤ 1 := (totalDegree_X i).le
  have two : (2 : PolyCodeDegree).totalDegree ≤ 0 := by
    simpa using (totalDegree_C (σ := Key) (2 : ℤ)).le
  have negTwo : (-2 : PolyCodeDegree).totalDegree ≤ 1 := by rw [totalDegree_neg]; exact two.trans (by decide)
  unfold step
  exact turnD _
    (hingeD a b (varD _) (varD _) (timesD two (varD _)) (by simp) _)
    (point_mono a (by omega))
    (hingeD a b (varD _) (varD _) (minusD (plusD (varD _) (varD _)) (varD _)) negTwo _)

private theorem decodeD (l : List (Option Tag)) {stack : List (Tri PolyCodeDegree)}
    (ht : triD d t) (hs : ∀ z ∈ stack, triD d z) (i : ℕ) {z : Tri PolyCodeDegree}
    (hz : (decodeAux (step X) t stack l)[i]? = some z) :
    triD (d+3*(i+1)) z := by
  induction l generalizing d t stack i with
  | nil => simp [decodeAux] at hz
  | cons l ls ih =>
    cases l with
    | none =>
      cases stack with
      | nil => exact ih ht hs i hz
      | cons y ys =>
        obtain ⟨hy,hys⟩ := List.forall_mem_cons.mp hs
        exact ih hy hys i hz
    | some a =>
      have ht' := stepD ht a
      cases i with
      | zero =>
        simp only [decodeAux,List.getElem?_cons_zero,Option.some.injEq] at hz
        subst z
        exact ht'
      | succ i =>
        have hs' : ∀ y ∈ t :: stack, triD (d+3) y := by
          rw [List.forall_mem_cons]
          exact ⟨tri_mono ht (by omega),fun y hy => tri_mono (hs y hy) (by omega)⟩
        exact tri_mono (ih ht' hs' i hz) (by omega)

private theorem recoverD {n : ℕ} (l : List (Option Tag)) (i : Fin n) :
    triD (3*n+1) (recover l X i) := by
  have h : triD 1 (root X) := by simp [triD,pointD,root]
  unfold recover decode
  cases he : (decodeAux (step (X : Key → PolyCodeDegree)) (root X) [] l)[i.val]? with
  | none => exact tri_mono h (by omega)
  | some z => exact tri_mono (decodeD l h (by simp) i.val he) (by omega)

private theorem flattenD (ht : triD d t) (i : Fin 6) :
    (flatten t i).totalDegree ≤ d := by
  fin_cases i
  · exact ht.1.1
  · exact ht.1.2
  · exact ht.2.1.1
  · exact ht.2.1.2
  · exact ht.2.2.1
  · exact ht.2.2.2

theorem degree_raw {n : ℕ} (l : List (Option Tag)) (i : Slim.Key n) :
    (raw l (X : Key → MvPolynomial Key ℤ) i).totalDegree ≤ 3*n+1 := by
  rcases i with i|⟨i,j⟩
  · simp [raw_root]
  · exact flattenD (recoverD l i) j

theorem degree_poly_sharp {n : ℕ} (w : Word n) :
    (poly w).totalDegree ≤ (3*n+1) * (18*(n+1)) :=
  degree_bind (degree_raw (List.ofFn w)) (Slim.degree_slim n)

theorem degree_poly {n : ℕ} (w : Word n) :
    (poly w).totalDegree ≤ (6*n+1) * (18*(n+1)) :=
  (degree_poly_sharp w).trans (Nat.mul_le_mul_right _ (by omega))

end EP634.Code
