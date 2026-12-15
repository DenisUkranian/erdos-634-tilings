import EP634.FanFoldSquare

/-!
Remove the gauge fixing of the first two target vertices. To restore it,
rotate the chosen first edge to the horizontal direction while preserving
all distances and signed areas.
-/
noncomputable section
namespace EP634.Fan.Unframed
open Code Plane Structure

def Placed (n : ℕ) (x b : Shape) : Prop :=
  0 < n ∧ (∀ i, 0 < x i) ∧ (∀ i, 0 < b i) ∧
  ∃ (T : Triangle) (ts : Fin n → Triangle) (F : Fin n → Bool),
    det T.a T.b T.c = (n:ℝ) ∧
    (∀ i, det (ts i).a (ts i).b (ts i).c = 1) ∧ Covers T ts ∧
    (∀ i, Canon (ts i) (sqSides x) (F i)) ∧
    ∀ i, (b i)^2 = 2*six T (sqSides x) (Fin.natAdd 3 i)

private def rotate (o : Point) (u v : ℝ) (p : Point) : Point :=
  (u*(p.1-o.1)+v*(p.2-o.2),u*(p.2-o.2)-v*(p.1-o.1))

private def turn (o : Point) (u v : ℝ) (t : Triangle) : Triangle :=
  ⟨rotate o u v t.a,rotate o u v t.b,rotate o u v t.c⟩

private theorem parameters {T : Triangle} (ht : T.Pos) :
    ∃ u v : ℝ, u^2+v^2 = 1 ∧ (rotate T.a u v T.b).2 = 0 := by
  let x := T.b.1-T.a.1
  let y := T.b.2-T.a.2
  have hd : 0 < x^2+y^2 := by
    by_cases h : x = 0
    · have hg : y ≠ 0 := by
        intro h'
        change 0 < x*(T.c.2-T.a.2)-y*(T.c.1-T.a.1) at ht
        simp [h,h'] at ht
      exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero hg)
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero h) (sq_nonneg _)
  let d := Real.sqrt (x^2+y^2)
  have hd₀ : d ≠ 0 := (Real.sqrt_pos_of_pos hd).ne'
  have hd' : d^2 = x^2+y^2 := Real.sq_sqrt hd.le
  refine ⟨x/d,y/d,?_,?_⟩
  · rw [div_pow,div_pow,← add_div,← hd',div_self (pow_ne_zero 2 hd₀)]
  · change x/d*y-y/d*x=0
    ring

section
variable {u v : ℝ} (o : Point) (h : u^2+v^2=1)
include h

private theorem area (x y z : Point) :
    det (rotate o u v x) (rotate o u v y) (rotate o u v z) = det x y z := by
  simp only [det,rotate]
  linear_combination ((y.1-x.1)*(z.2-x.2)-(y.2-x.2)*(z.1-x.1))*h

private theorem length (x y : Point) :
    dist2 (rotate o u v x) (rotate o u v y) = dist2 x y := by
  simp only [dist2,rotate]
  linear_combination ((x.1-y.1)^2+(x.2-y.2)^2)*h

private theorem surj : Function.Surjective (rotate o u v) := by
  intro p
  refine ⟨(o.1+u*p.1-v*p.2,o.2+u*p.2+v*p.1),?_⟩
  apply Prod.ext <;> simp only [rotate]
  · linear_combination p.1*h
  · linear_combination p.2*h

private theorem cover {n : ℕ} {T : Triangle} {ts : Fin n → Triangle}
    (hc : Covers T ts) : Covers (turn o u v T) (fun i => turn o u v (ts i)) := by
  constructor
  · intro p
    obtain ⟨q,rfl⟩ := surj o h p
    simp only [Triangle.Closed,turn,area o h]
    exact hc.1 q
  · intro i j p
    obtain ⟨q,rfl⟩ := surj o h p
    simp only [Triangle.Inside,turn,area o h]
    exact hc.2 i j q
end

variable {n : ℕ} {x b : Shape}
theorem forget (h : ValidShape n x b) : Placed n x b := by
  obtain ⟨hn,hx,hb,T,ts,F,_,_,a,u,c,d,e⟩ := h
  exact ⟨hn,hx,hb,T,ts,F,a,u,c,d,e⟩

theorem align (h : Placed n x b) : ValidShape n x b := by
  obtain ⟨hn,hx,hb,T,ts,F,a,g,c,d,e⟩ := h
  obtain ⟨u,v,h,hb'⟩ := parameters (T:=T) (by unfold Triangle.Pos; rw [a]; positivity)
  let f := turn T.a u v
  refine ⟨hn,hx,hb,f T,f ∘ ts,F,?_,hb',?_,?_,cover T.a h c,?_,?_⟩
  · simp [f,turn,rotate]
  · exact (area T.a h T.a T.b T.c).trans a
  · exact fun i => (area T.a h _ _ _).trans (g i)
  · intro i
    simp only [f,Function.comp_apply,Canon,turn,Triangle.sides,length T.a h]
    exact d i
  · intro i
    rw [e]
    fin_cases i <;> change 2 * _ = 2 * dist2 (rotate T.a u v _) (rotate T.a u v _) <;>
      rw [length T.a h] <;> rfl

end EP634.Fan.Unframed
end
