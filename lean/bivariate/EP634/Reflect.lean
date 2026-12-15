import EP634.Width

/-!
# Doubling the exponent rows by central reflection

Each exponent in the union of the image supports has coordinate sum at
most b. Reflection in the box [0,b]^m carries it to a point with sum
at least (m-1)b. For m ≥ 3 and b positive, the two images are disjoint.
The same strict two-to-one count also holds in the constant case.
-/
namespace EP634.Box
open MvPolynomial
variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem row_sum_le (g : Option ι → MvPolynomial ι ℤ) {e : ι →₀ ℕ} (he : e ∈ rows g) :
    (∑ i, e i) ≤ (Fintype.card ι + 1) * width g * degree g := by
  obtain ⟨j,_,hj⟩ := Finset.mem_biUnion.mp he
  have ht := MvPolynomial.le_totalDegree hj
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at ht
  apply ht.trans
  rw [imageMon_eq]
  apply (totalDegree_finset_prod _ _).trans
  calc
    _ ≤ ∑ _a : Option ι, width g * degree g := by
      apply Finset.sum_le_sum
      intro a _
      apply (totalDegree_pow _ _).trans
      exact Nat.mul_le_mul (Nat.le_of_lt_succ (j a).isLt)
        (Finset.le_sup (f := fun b => (g b).totalDegree) (Finset.mem_univ a))
    _ = _ := by simp [Fintype.card_option, Nat.mul_assoc]

private theorem reflect_card_bound (m d w : ℕ) (hw : w = ((m+1)*d+1)^m) :
    ((m+1)*w*d+1)^m < (w+1)^(m+1) := by
  have hwpos : 0 < w := hw ▸ by positivity
  calc
    _ ≤ (((m+1)*d+1)*w)^m := by
      apply Nat.pow_le_pow_left
      rw [Nat.mul_right_comm (m+1) w d, Nat.add_mul _ 1 w, one_mul]
      omega
    _ = w^(m+1) := by rw [Nat.mul_pow, ← hw, ← Nat.pow_succ']
    _ < _ := Nat.pow_lt_pow_left (Nat.lt_succ_self w) (by omega)

private theorem double_pos_box (g : Option ι → MvPolynomial ι ℤ) (hm : 3 ≤ Fintype.card ι)
    {b : ℕ} (hb : 0 < b)
    (hr : ∀ e : rows g, ∀ i, e.val i ≤ b)
    (hs : ∀ e : rows g, (∑ i, e.val i) ≤ b) :
    2 * (rows g).card ≤ (b+1)^Fintype.card ι := by
  have sep (e e' : rows g) (h : ∀ i, e.val i = b - e'.val i) : False := by
    have hadd : (∑ i, e.val i) + (∑ i, e'.val i) = Fintype.card ι * b := by
      rw [← Finset.sum_add_distrib]
      calc
        _ = ∑ _i : ι, b := Finset.sum_congr rfl fun i _ => by rw [h,Nat.sub_add_cancel (hr e' i)]
        _ = _ := by simp
    have hlo := Nat.mul_le_mul_right b hm
    have h1 := hs e
    have h2 := hs e'
    omega
  let f : Bool × (rows g) → ι → Fin (b+1) := fun p i =>
    if p.1 then ⟨b - p.2.val i, Nat.lt_succ_of_le (Nat.sub_le _ _)⟩
    else ⟨p.2.val i,Nat.lt_succ_of_le (hr _ i)⟩
  have hf : Function.Injective f := by
    rintro ⟨a,e⟩ ⟨a',e'⟩ h
    have eq (i : ι) := congrArg Fin.val (congrFun h i)
    cases a <;> cases a' <;> simp only [f, if_true, Bool.false_eq_true, if_false] at eq
    · exact Prod.ext rfl (Subtype.ext (Finsupp.ext eq))
    · exact (sep e e' eq).elim
    · exact (sep e' e (fun i => (eq i).symm)).elim
    · refine Prod.ext rfl ?_
      apply Subtype.ext
      apply Finsupp.ext
      intro i
      change e.val i = e'.val i
      have heq := eq i
      have h1 := hr e i
      have h2 := hr e' i
      omega
  have h := Fintype.card_le_of_injective f hf
  simpa only [Fintype.card_prod,Fintype.card_bool,Fintype.card_coe,Fintype.card_fun,
    Fintype.card_fin] using h

theorem twice_rows_lt (g : Option ι → MvPolynomial ι ℤ) (hm : 3 ≤ Fintype.card ι) :
    2 * (rows g).card < Fintype.card (Col g) := by
  let b := (Fintype.card ι + 1) * width g * degree g
  by_cases hb : b = 0
  · have hsub : rows g ⊆ {0} := by
      intro e he
      apply Finset.mem_singleton.mpr
      apply Finsupp.ext
      intro i
      have hi : e i ≤ b := row_le g he i
      simpa [hb] using hi
    have hh : (rows g).card ≤ 1 := by simpa using Finset.card_le_card hsub
    unfold Col
    rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_option]
    have hw : 0 < width g := by unfold width; positivity
    have h4 : 2^2 ≤ (width g + 1) ^ (Fintype.card ι + 1) :=
      (Nat.pow_le_pow_left (show 2 ≤ width g + 1 by omega) 2).trans
        (Nat.pow_le_pow_right (by omega) (by omega))
    omega
  · apply lt_of_le_of_lt (double_pos_box g hm (Nat.pos_of_ne_zero hb)
      (fun e i => row_le g e.property i) (fun e => row_sum_le g e.property))
    unfold Col
    rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_option]
    exact reflect_card_bound _ _ _ rfl

end EP634.Box
