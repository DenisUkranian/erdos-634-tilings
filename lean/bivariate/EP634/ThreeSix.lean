import EP634.Equivalence

/-!
# Three and six congruent tiles

Join the centroid of an equilateral triangle to its vertices. Bisect each
resulting isosceles triangle along the altitude to the original side for
the six-tile construction. Boundary addition verifies both dissections.
-/
noncomputable section
namespace EP634.Plane
namespace Equilateral

private def A : Point := (0,0)
private def B : Point := (12,0)
private def C : Point := (6,6*Real.sqrt 3)
private def G : Point := (6,2*Real.sqrt 3)
private def D : Point := (6,0)
private def E : Point := (9,3*Real.sqrt 3)
private def F : Point := (3,3*Real.sqrt 3)
private def target : Triangle := ⟨A,B,C⟩

private def tiles3 : Fin 3 → Triangle := ![⟨G,A,B⟩,⟨G,B,C⟩,⟨G,C,A⟩]
private def tiles6 : Fin 6 → Triangle :=
  ![⟨G,A,D⟩,⟨G,D,B⟩,⟨G,B,E⟩,⟨G,E,C⟩,⟨G,C,F⟩,⟨G,F,A⟩]

private theorem pos_target : target.Pos := by
  norm_num [target,Triangle.Pos,A,B,C,det]

private theorem pos3 (i : Fin 3) : (tiles3 i).Pos := by
  have h : 0 < Real.sqrt 3 := by positivity
  fin_cases i <;> norm_num [tiles3,Triangle.Pos,G,A,B,C,det]; linarith

private theorem pos6 (i : Fin 6) : (tiles6 i).Pos := by
  have h : 0 < Real.sqrt 3 := by positivity
  fin_cases i <;> norm_num [tiles6,Triangle.Pos,G,A,B,C,D,E,F,det] <;> linarith

private theorem sides3 (i : Fin 3) : (tiles3 i).sides = (144,48,48) := by
  have h : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  fin_cases i <;> norm_num [tiles3,Triangle.sides,G,A,B,C,dist2] <;>
    (repeat' apply And.intro) <;> nlinarith only [h]

private theorem sides6 (i : Fin 6) :
    (tiles6 i).sides = (36,12,48) ∨ (tiles6 i).sides = (36,48,12) := by
  have h : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  fin_cases i
  · left; norm_num [tiles6,Triangle.sides,G,A,D,dist2]
    (repeat' apply And.intro) <;> nlinarith only [h]
  · right; norm_num [tiles6,Triangle.sides,G,D,B,dist2]
    (repeat' apply And.intro) <;> nlinarith only [h]
  · left; norm_num [tiles6,Triangle.sides,G,B,E,dist2]
    (repeat' apply And.intro) <;> nlinarith only [h]
  · right; norm_num [tiles6,Triangle.sides,G,E,C,dist2]
    (repeat' apply And.intro) <;> nlinarith only [h]
  · left; norm_num [tiles6,Triangle.sides,G,C,F,dist2]
    (repeat' apply And.intro) <;> nlinarith only [h]
  · right; norm_num [tiles6,Triangle.sides,G,F,A,dist2]
    (repeat' apply And.intro) <;> nlinarith only [h]

private theorem flip (H : Line → Point → ℤ) (a b : Point) : edge H b a = -edge H a b := by
  have hl : line b a = line a b := by
    ext x
    change det b a x = 0 ↔ det a b x = 0
    have hd : det b a x = -det a b x := by unfold det; ring
    rw [hd,neg_eq_zero]
  unfold edge
  rw [hl,neg_sub]

private theorem fan (H : Line → Point → ℤ) :
    boundary H ⟨G,A,B⟩ + boundary H ⟨G,B,C⟩ + boundary H ⟨G,C,A⟩ = boundary H target := by
  simp only [boundary,target]
  rw [flip H G A,flip H G B,flip H G C]
  abel

private theorem split (H : Line → Point → ℤ) (a b m : Point)
    (hx : 2*m.1 = a.1+b.1) (hy : 2*m.2 = a.2+b.2) :
    boundary H ⟨G,a,m⟩ + boundary H ⟨G,m,b⟩ = boundary H ⟨G,a,b⟩ := by
  have hm : m = ((a.1+b.1)/2,(a.2+b.2)/2) :=
    Prod.ext (show m.1 = (a.1+b.1)/2 by linarith) (show m.2 = (a.2+b.2)/2 by linarith)
  have hl : line a m = line a b := by
    ext x
    change det a m x = 0 ↔ det a b x = 0
    have hd : 2*det a m x = det a b x := by rw [hm]; simp only [det]; ring
    constructor <;> intro h <;> linarith
  have hr : line m b = line a b := by
    ext x
    change det m b x = 0 ↔ det a b x = 0
    have hd : 2*det m b x = det a b x := by rw [hm]; simp only [det]; ring
    constructor <;> intro h <;> linarith
  simp only [boundary]
  rw [flip H G m]
  unfold edge
  rw [hl,hr]
  abel

theorem three : Tileable 3 := by
  apply (tileable_iff_matched 3).mpr
  refine ⟨by decide,target,tiles3,pos_target,pos3,?_,?_⟩
  · intro i j
    simp only [Triangle.Congruent,sides3,or_true,true_or]
  · intro H
    rw [Fin.sum_univ_three]
    exact fan H

theorem six : Tileable 6 := by
  apply (tileable_iff_matched 6).mpr
  refine ⟨by decide,target,tiles6,pos_target,pos6,?_,?_⟩
  · intro i j
    unfold Triangle.Congruent
    rcases sides6 i with h|h <;> rcases sides6 j with k|k <;> rw [h,k] <;> simp
  · intro H
    have a := split H A B D (by norm_num [A,B,D]) (by norm_num [A,B,D])
    have b := split H B C E (by norm_num [B,C,E]) (by simp only [B,C,E]; ring)
    have c := split H C A F (by norm_num [C,A,F]) (by simp only [C,A,F]; ring)
    simp only [Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,add_zero]
    change boundary H ⟨G,A,D⟩ + (boundary H ⟨G,D,B⟩ +
      (boundary H ⟨G,B,E⟩ + (boundary H ⟨G,E,C⟩ +
      (boundary H ⟨G,C,F⟩ + boundary H ⟨G,F,A⟩)))) = _
    rw [← add_assoc, ← add_assoc (boundary H ⟨G,B,E⟩), a, b, c, ← add_assoc]
    exact fan H

end Equilateral

theorem tileable_three : Tileable 3 := Equilateral.three
theorem tileable_six : Tileable 6 := Equilateral.six

end EP634.Plane
end
