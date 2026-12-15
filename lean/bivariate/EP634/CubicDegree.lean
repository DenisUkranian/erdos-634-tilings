import EP634.Cubic
import Mathlib.Algebra.MvPolynomial.Degrees

/-! The circuit in Section 2 has total degree at most 18(n+1). -/
namespace EP634.Proj
open EP634.Plane EP634.Plane.Poly MvPolynomial
variable {σ : Type} {n : ℕ}
private abbrev P (σ : Type) := MvPolynomial σ ℤ

section Estimates
variable {a b : P σ} {r s : ℕ}

private theorem plusD (ha : a.totalDegree ≤ r) (hb : b.totalDegree ≤ r) :
    (a+b).totalDegree ≤ r :=
  (totalDegree_add _ _).trans (max_le ha hb)

private theorem minusD (ha : a.totalDegree ≤ r) (hb : b.totalDegree ≤ r) :
    (a-b).totalDegree ≤ r := by
  rw [sub_eq_add_neg, ← neg_one_mul]
  have h : totalDegree (-1 : P σ) = 0 := by
    simp
  exact plusD ha ((totalDegree_mul _ _).trans (by rw [h,zero_add]; exact hb))

private theorem mulD (ha : a.totalDegree ≤ r) (hb : b.totalDegree ≤ s) :
    (a*b).totalDegree ≤ r+s :=
  (totalDegree_mul _ _).trans (add_le_add ha hb)

private theorem powD (ha : a.totalDegree ≤ r) (k : ℕ) :
    (a^k).totalDegree ≤ k*r :=
  (totalDegree_pow _ _).trans (Nat.mul_le_mul_left _ ha)

private theorem constD (z : ℕ) : totalDegree (z : P σ) ≤ 0 := by
  simpa using (totalDegree_C (σ := σ) (z : ℤ)).le

private def affine (p : P σ × P σ) : Prop :=
  p.1.totalDegree ≤ 1 ∧ p.2.totalDegree ≤ 1

private theorem distD {p q : P σ × P σ} (hp : affine p) (hq : affine q) :
    (d2R p q).totalDegree ≤ 2 :=
  plusD (powD (minusD hp.1 hq.1) 2) (powD (minusD hp.2 hq.2) 2)

private theorem detD {p q r : P σ × P σ} (hp : affine p) (hq : affine q) (hr : affine r) :
    (detR p q r).totalDegree ≤ 2 :=
  minusD (mulD (minusD hq.1 hp.1) (minusD hr.2 hp.2))
    (mulD (minusD hq.2 hp.2) (minusD hr.1 hp.1))

private theorem orientD {r : Fin 7 → P σ} (h : ∀ i, (r i).totalDegree ≤ 1) :
    (orient r).totalDegree ≤ 4 := by
  have hp (i j : Fin 7) : affine (r i,r j) := ⟨h i,h j⟩
  exact minusD (mulD (detD (hp 0 1) (hp 2 3) (hp 4 5)) (powD (h 6) 2))
    (totalDegree_one.le.trans (Nat.zero_le _))

private def quad (u : P σ × P σ × P σ) : Prop :=
  u.1.totalDegree ≤ 2 ∧ u.2.1.totalDegree ≤ 2 ∧ u.2.2.totalDegree ≤ 2

private theorem sidesD {r : Fin 7 → P σ} (h : ∀ i, (r i).totalDegree ≤ 1) :
    quad (sidesR r) := by
  have hp (i j : Fin 7) : affine (r i,r j) := ⟨h i,h j⟩
  exact ⟨distD (hp 2 3) (hp 4 5),distD (hp 4 5) (hp 0 1),distD (hp 0 1) (hp 2 3)⟩

private theorem errD {u v : P σ × P σ × P σ} (hu : quad u) (hv : quad v) :
    (err u v).totalDegree ≤ 4 :=
  plusD (powD (minusD hu.1 hv.1) 2) (plusD
    (powD (minusD hu.2.1 hv.2.1) 2)
    (powD (minusD hu.2.2 hv.2.2) 2))

private theorem shapeD {u v : P σ × P σ × P σ} (hu : quad u) (hv : quad v) :
    (shape u v).totalDegree ≤ 24 := by
  rcases u with ⟨a,b,c⟩
  have e := fun z hz => errD hv (u := v) (v := z) hz
  exact mulD (e (a,b,c) hu)
    (mulD (e (b,c,a) ⟨hu.2.1,hu.2.2,hu.1⟩)
    (mulD (e (c,a,b) ⟨hu.2.2,hu.1,hu.2.1⟩)
    (mulD (e (a,c,b) ⟨hu.1,hu.2.2,hu.2.1⟩)
    (mulD (e (b,a,c) ⟨hu.2.1,hu.1,hu.2.2⟩)
          (e (c,b,a) ⟨hu.2.2,hu.2.1,hu.1⟩)))))

private theorem factorD {a b p : P σ × P σ} (ha : affine a) (hb : affine b) (hp : affine p)
    (s z : ℕ) : (projFactor a b p s z).totalDegree ≤ 3 := by
  have hn := constD (σ := σ) s
  have hm : totalDegree (z : P σ) ≤ 1 := (constD z).trans (by decide)
  have h1 := mulD (distD ha hb) (minusD (minusD hm hp.1) (mulD hp.2 hn))
  have hu := minusD hb.1 ha.1
  have hv := minusD hb.2 ha.2
  have h21 := mulD (powD hu 2) (powD hn 2)
  have h22 := mulD (mulD hu hv) (powD hn 3)
  have h2 := plusD h21 h22
  exact minusD h1 (h2.trans (by decide))

end Estimates

private theorem prodD (p : Slot n → P σ) (hp : ∀ i, (p i).totalDegree ≤ 3) :
    (∏ i, p i).totalDegree ≤ 3 * Fintype.card (Slot n) := by
  apply le_trans (totalDegree_finset_prod _ _)
  refine (Finset.sum_le_sum (fun i _ => hp i)).trans ?_
  simp [Nat.mul_comm]

private theorem mismatchD {x : CoordsR n (P σ)} (hx : ∀ i j, (x i j).totalDegree ≤ 1)
    (s : Nodes n) (z : Values n) :
    (mismatch x s z).totalDegree ≤ 3 * Fintype.card (Slot n) := by
  have ha (i : Slot n) : affine (srcR x i) := ⟨hx _ _, hx _ _⟩
  have hb (i : Slot n) : affine (dstR x i) := ⟨hx _ _, hx _ _⟩
  exact minusD
    (prodD _ fun i => factorD (ha i) (hb i) (ha i) s.val z.val)
    (prodD _ fun i => factorD (ha i) (hb i) (hb i) s.val z.val)

theorem degree_cubic_linear_affine {x : CoordsR n (MvPolynomial σ ℤ)}
    (hx : ∀ i j, (x i j).totalDegree ≤ 1) :
    (cubicR x).totalDegree ≤ 18 * (n+1) := by
  have hc : Fintype.card (Slot n) = (n+1) * 3 := by simp [Slot]
  unfold cubicR
  refine plusD (totalDegree_finsetSum_le fun i _ => ?_) (plusD ?_ ?_)
  · exact (powD (orientD (hx i)) 2).trans (by omega)
  · refine totalDegree_finsetSum_le fun i _ => totalDegree_finsetSum_le fun j _ => ?_
    by_cases hij : i = j
    · subst j
      have hz (u : P σ × P σ × P σ) : shape u u = 0 := by
        rcases u with ⟨a,b,c⟩
        simp [shape,err]
      simp [hz]
    · have hn : 2 ≤ n := by
        have := Fin.val_ne_of_ne hij
        omega
      exact (powD (shapeD (sidesD (hx (some i))) (sidesD (hx (some j)))) 2).trans (by omega)
  · refine totalDegree_finsetSum_le fun s _ => totalDegree_finsetSum_le fun z _ => ?_
    exact (powD (mismatchD hx s z) 2).trans (by rw [hc]; omega)

theorem degree_cubic_linear (n : ℕ) :
    (cubicR (n := n) (R := MvPolynomial (Var n) ℤ) (fun i j => X (i,j))).totalDegree ≤
      18 * (n + 1) :=
  degree_cubic_linear_affine (fun _ _ => (totalDegree_X _).le)

end EP634.Proj
