import EP634.IsoscelesQuartic
import EP634.SquareShapes
import EP634.ShapeTables

/-!
# An arithmetic obstruction for a fixed isosceles tile
Outside the square dilation case, the ratio of the base to the repeated
side is a root of an explicit nonzero integral polynomial of degree ≤ 4.
-/
noncomputable section
namespace EP634.Structure
open Code Heron Heron.Iso Polynomial

namespace IsoProof
variable {n : ℕ} {x b : Shape} {a u : Fin 3 → ℕ}

private theorem recover (h : 0 < n) {k : ℕ} (hk : (n:ℝ)^2 = (k:ℝ)^4) :
    n = k^2 := by
  have hh : (n:ℝ)^2 = ((k:ℝ)^2)^2 := by rw [hk]; ring
  have hn : (0:ℝ) < n := by exact_mod_cast h
  have he := (sq_eq_sq_iff_eq_or_eq_neg.mp hh).resolve_right (by linarith [sq_nonneg (k:ℝ)])
  exact_mod_cast he

theorem rigid (hn : 0 < n) (hx : x 0 = x 1)
    (hb : ∀ i, b i = (a i:ℝ)*x 0 + (u i:ℝ)*x 2)
    (h : Good ((n:ℝ)^2) (a 0) (a 1) (a 2) (u 0) (u 1) (u 2)) :
    standard n x b := by
  have h' := h.rigid (by positivity) (by positivity) (by positivity) (by positivity)
    (by positivity) (by positivity) (by positivity)
  rcases h' with ⟨h0,he,h1,h2,h3,h4⟩|⟨h0,he,h1,h2,h3,h4⟩|⟨h0,he,h1,h2,h3,h4⟩
  · refine ⟨a 1, Equiv.swap 0 2, recover hn h4,fun i => ?_⟩
    rw [hb]
    fin_cases i <;> simp [Equiv.swap_apply_def,h0,← he,h1,h2,h3,hx]
  · refine ⟨a 2, Equiv.swap 1 2, recover hn h4,fun i => ?_⟩
    rw [hb]
    fin_cases i <;> simp [Equiv.swap_apply_def,h0,← he,h1,h2,h3,hx]
  · refine ⟨a 0, Equiv.refl _, recover hn h4,fun i => ?_⟩
    rw [hb]
    fin_cases i <;> simp [h0,← he,h1,h2,h3,hx]

theorem ratio (hx : x 0 = x 1) (hx' : 0 < x 0) (h : H b = (n:ℝ)^2 * H x)
    (hb : ∀ i, b i = (a i:ℝ)*x 0 + (u i:ℝ)*x 2) :
    G ((a 0:ℝ)+(u 0:ℝ)*(x 2/x 0)) ((a 1:ℝ)+(u 1:ℝ)*(x 2/x 0))
      ((a 2:ℝ)+(u 2:ℝ)*(x 2/x 0)) =
        (n:ℝ)^2 * (x 2/x 0)^2 * (4-(x 2/x 0)^2) := by
  have hd (i : Fin 3) :
      (a i:ℝ)+(u i:ℝ)*(x 2/x 0) = b i / x 0 := by rw [hb]; field_simp
  rw [hd,hd,hd]
  unfold G
  have hh : H b = (n:ℝ)^2 * (x 2)^2 * (4*(x 0)^2-(x 2)^2) := by
    rw [h]
    unfold H
    rw [← hx]
    ring
  unfold H at hh
  field_simp
  linear_combination (x 0)^6 * hh

end IsoProof

abbrev IsoRow := (Fin 3 × Fin 2) →₀ ℕ

def compress {n : ℕ} (A : Table n) : IsoRow :=
  Finsupp.equivFunOnFinite.symm (fun ij =>
    if ij.2 = 0 then (A ij.1 0).val + (A ij.1 1).val else (A ij.1 2).val)

def isoRows (n : ℕ) : Finset IsoRow := (tables n).image compress

theorem isoRows_card (n : ℕ) : (isoRows n).card ≤ (n+8).choose 6 := by
  have h := Box.simplex_count (isoRows n) (n+2) (by
    intro r hr
    obtain ⟨A,hA,rfl⟩ := Finset.mem_image.mp hr
    have hle := (Finset.mem_filter.mp hA).2.2.2.2
    refine le_trans ?_ hle
    rw [Fintype.sum_prod_type]
    exact le_of_eq (Finset.sum_congr rfl (fun i _ => by rw [Fin.sum_univ_two,Fin.sum_univ_three]; rfl)))
  rw [Fintype.card_prod,Fintype.card_fin,Fintype.card_fin,
    show 3*2=6 by rfl,show 6+(n+2)=n+8 by omega] at h
  exact h

def isoPolynomial (n : ℕ) (r : IsoRow) : ℤ[X] :=
  quartic ((n:ℤ)^2) (r (0,0)) (r (1,0)) (r (2,0)) (r (0,1)) (r (1,1)) (r (2,1))

def isoTarget (r : IsoRow) (x : Shape) : Shape :=
  fun i => (r (i,0):ℝ)*x 0 + (r (i,1):ℝ)*x 2

theorem iso_table {n : ℕ} {x b : Shape} (h : ValidShape n x b) (hx : x 0 = x 1) :
    standard n x b ∨ ∃ r ∈ isoRows n, b = isoTarget r x ∧
      isoPolynomial n r ≠ 0 ∧ aeval (x 2 / x 0) (isoPolynomial n r) = 0 := by
  obtain ⟨h1,h2,M,hM,hb,_⟩ := constraint h
  obtain ⟨m,hm,rfl⟩ := Finset.mem_image.mp hM
  let a := fun i => (m i 0).val + (m i 1).val
  let u := fun i => (m i 2).val
  have he (i) : b i = (a i:ℝ)*x 0 + (u i:ℝ)*x 2 := by
    rw [hb]
    simp [act,liftTable,Fin.sum_univ_three,hx,a,u,add_mul]
  have hr := IsoProof.ratio hx (h.2.1 0) (n := n) (by rw [h1,h2,mul_comm]) he
  let p := quartic ((n:ℤ)^2) (a 0) (a 1) (a 2) (u 0) (u 1) (u 2)
  by_cases hp : p = 0
  · have hg := good_of_zero _ _ _ _ _ _ _ hp
    push_cast at hg
    exact Or.inl (IsoProof.rigid h.1 hx he hg)
  · right
    refine ⟨compress m, Finset.mem_image.mpr ⟨m,hm,rfl⟩,funext he,hp,?_⟩
    change aeval (x 2 / x 0) p = 0
    unfold p
    rw [eval_quartic]
    push_cast
    exact sub_eq_zero.mpr hr

theorem isosceles_quartic {n : ℕ} {x b : Shape} (h : ValidShape n x b) (hx : x 0 = x 1) :
    standard n x b ∨ ∃ p : ℤ[X], p ≠ 0 ∧ p.natDegree ≤ 4 ∧ aeval (x 2 / x 0) p = 0 := by
  rcases iso_table h hx with hs|⟨r,_,_,hp,he⟩
  · exact .inl hs
  · exact .inr ⟨isoPolynomial n r,hp,deg_quartic _ _ _ _ _ _ _,he⟩

theorem isosceles_counts {n : ℕ} {x : Shape} (hp : ∀ i, 0 < x i) (hH : H x = 16)
    (hx : x 0 = x 1) (ht : Transcendental ℤ (x 2 / x 0)) :
    (∃ b, ValidShape n x b) ↔ 0 < n ∧ ∃ k : ℕ, n = k^2 := by
  constructor
  · rintro ⟨b,h⟩
    rcases isosceles_quartic h hx with ⟨k,_,hk,_⟩|⟨p,hp,_,he⟩
    · exact ⟨h.1,k,hk⟩
    · exact (ht ⟨p,hp,he⟩).elim
  · rintro ⟨hn,k,rfl⟩
    have hk : 0 < k := Nat.pos_of_ne_zero (by intro he; rw [he] at hn; simp at hn)
    exact ⟨_,square_shapes hk hp hH⟩

end EP634.Structure
end
