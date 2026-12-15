import EP634.Slim
import EP634.WeightOps

/-!
# Coefficient growth in the normalized constraint

A bound of the form 2^d on the coefficient 1-norm composes by adding
exponents at multiplication and by adding one extra bit at addition.
The only products with a variable number of factors are the two banks
of the projection test, each of length 3(n+1).
-/

namespace EP634.Slim
open EP634.Plane EP634.Plane.Poly EP634.Box MvPolynomial

namespace Weight
variable {ι α : Type} {n : ℕ}
private abbrev P (ι : Type) := MvPolynomial ι ℤ
private def W (p : P ι) (d : ℕ) : Prop := weight p ≤ 2^d
variable {p q : P ι} {r s : ℕ}

private theorem widen (hp : W p r) (h : r ≤ s) : W p s :=
  Nat.le_trans hp (Nat.pow_le_pow_right (by decide : 0 < 2) h)

private theorem merge (hp : W p r) (hq : W q s) :
    weight p + weight q ≤ 2^(r+s+1) := by
  have hp' : weight p ≤ 2^(r+s) := widen hp (Nat.le_add_right r s)
  have hq' : weight q ≤ 2^(r+s) := widen hq (Nat.le_add_left s r)
  rw [pow_succ, Nat.mul_two]
  exact Nat.add_le_add hp' hq'

private theorem wa (hp : W p r) (hq : W q s) : W (p+q) (r+s+1) :=
  (weight_add p q).trans (merge hp hq)

private theorem ws (hp : W p r) (hq : W q s) : W (p-q) (r+s+1) :=
  (weight_sub p q).trans (merge hp hq)

private theorem wm (hp : W p r) (hq : W q s) : W (p*q) (r+s) := by
  unfold W
  rw [pow_add]
  exact (weight_mul p q).trans (Nat.mul_le_mul hp hq)

private theorem wp (hp : W p r) (k : ℕ) : W (p^k) (k*r) := by
  unfold W
  rw [Nat.mul_comm k, pow_mul]
  exact (weight_pow p k).trans (Nat.pow_le_pow_left hp k)

private theorem wc (z : ℕ) : W (z : P ι) z := by
  unfold W
  rw [weight_natCast]
  exact (Nat.lt_two_pow_self).le

private theorem wo : W (1 : P ι) 0 := by
  unfold W
  rw [weight_one,pow_zero]

private theorem wsum [Fintype α] {a : α → P ι} (ha : ∀ i, W (a i) r) :
    W (∑ i, a i) (r + Fintype.card α) := by
  unfold W
  apply (weight_sum _ _).trans
  calc
    _ ≤ ∑ _ : α, (2:ℕ)^r := Finset.sum_le_sum fun i _ => ha i
    _ = 2^r * Fintype.card α := by simp [Nat.mul_comm]
    _ ≤ 2^(r+Fintype.card α) := by
      rw [pow_add]
      exact Nat.mul_le_mul_left _ (Nat.lt_two_pow_self).le

private theorem wprod [Fintype α] {a : α → P ι} (ha : ∀ i, W (a i) r) :
    W (∏ i, a i) (r * Fintype.card α) := by
  unfold W
  apply (weight_prod _ _).trans
  calc
    _ ≤ ∏ _ : α, (2:ℕ)^r := Finset.prod_le_prod (fun _ _ => Nat.zero_le _) fun i _ => ha i
    _ = 2^(r * Fintype.card α) := by rw [Finset.prod_const,Finset.card_univ,pow_mul]

private def pair (a : P ι × P ι) (d : ℕ) : Prop := W a.1 d ∧ W a.2 d

private theorem wd {a b : P ι × P ι} (ha : pair a r) (hb : pair b r) :
    W (d2R a b) (8*r+5) := by
  refine widen (wa (wp (ws ha.1 hb.1) 2) (wp (ws ha.2 hb.2) 2)) ?_
  omega

private theorem wt {a b c : P ι × P ι} (ha : pair a r) (hb : pair b r) (hc : pair c r) :
    W (detR a b c) (8*r+5) := by
  refine widen (ws (wm (ws hb.1 ha.1) (ws hc.2 ha.2))
    (wm (ws hb.2 ha.2) (ws hc.1 ha.1))) ?_
  omega

private theorem woR {x : Fin 7 → P ι} (h : ∀ i, W (x i) r) :
    W (orient x) (10*r+6) := by
  have hp (i j : Fin 7) : pair (x i,x j) r := ⟨h i,h j⟩
  refine widen (ws (wm (wt (hp 0 1) (hp 2 3) (hp 4 5)) (wp (h 6) 2)) wo) ?_
  omega

private def triple (a : P ι × P ι × P ι) (d : ℕ) : Prop :=
  W a.1 d ∧ W a.2.1 d ∧ W a.2.2 d

private theorem sideW {x : Fin 7 → P ι} (h : ∀ i, W (x i) r) :
    triple (sidesR x) (8*r+5) := by
  have hp (i j : Fin 7) : pair (x i,x j) r := ⟨h i,h j⟩
  exact ⟨wd (hp 2 3) (hp 4 5), wd (hp 4 5) (hp 0 1), wd (hp 0 1) (hp 2 3)⟩

private theorem errW {u v : P ι × P ι × P ι} (hu : triple u r) (hv : triple v r) :
    W (err u v) (12*r+8) := by
  refine widen (wa (wp (ws hu.1 hv.1) 2)
    (wa (wp (ws hu.2.1 hv.2.1) 2) (wp (ws hu.2.2 hv.2.2) 2))) ?_
  omega

private theorem shapeW {u v : P ι × P ι × P ι} (hu : triple u r) (hv : triple v r) :
    W (shape u v) (72*r+48) := by
  rcases u with ⟨a,b,c⟩
  have e := fun z hz => errW hv (u := v) (v := z) hz
  refine widen (wm (e (a,b,c) hu)
    (wm (e (b,c,a) ⟨hu.2.1,hu.2.2,hu.1⟩)
    (wm (e (c,a,b) ⟨hu.2.2,hu.1,hu.2.1⟩)
    (wm (e (a,c,b) ⟨hu.1,hu.2.2,hu.2.1⟩)
    (wm (e (b,a,c) ⟨hu.2.1,hu.1,hu.2.2⟩)
          (e (c,b,a) ⟨hu.2.2,hu.2.1,hu.1⟩)))))) ?_
  omega

private theorem factorW {a b p : P ι × P ι} (ha : pair a r) (hb : pair b r) (hp : pair p r)
    {s z : ℕ} (hs : s ≤ r) (hz : z ≤ r) : W (projFactor a b p s z) (25*r+13) := by
  have hn := widen (wc (ι := ι) s) hs
  have hm := widen (wc (ι := ι) z) hz
  have h1 := wm (wd ha hb) (ws (ws hm hp.1) (wm hp.2 hn))
  have hu := ws hb.1 ha.1
  have hv := ws hb.2 ha.2
  have h2 := wa (wm (wp hu 2) (wp hn 2)) (wm (wm hu hv) (wp hn 3))
  refine widen (ws h1 h2) ?_
  omega

private theorem mismatchW {x : CoordsR n (P ι)} (h : ∀ i j, W (x i j) (10*(n+1)))
    (s : Nodes n) (z : Values n) :
    W (mismatch x s z) (2*(25*(10*(n+1))+13) * (3*(n+1)) + 1) := by
  have hc : Fintype.card (Slot n) = (n+1)*3 := by simp [Slot]
  have hs : s.val ≤ 10*(n+1) := by
    have hi : s.val < 3 * Fintype.card (Slot n) + 1 := s.isLt
    omega
  have hz : z.val ≤ 10*(n+1) := by
    have hi : z.val < Fintype.card (Slot n) + 1 := z.isLt
    omega
  have ha (i : Slot n) : pair (srcR x i) (10*(n+1)) := ⟨h _ _,h _ _⟩
  have hb (i : Slot n) : pair (dstR x i) (10*(n+1)) := ⟨h _ _,h _ _⟩
  refine widen (ws
    (wprod (fun i => factorW (ha i) (hb i) (ha i) hs hz))
    (wprod (fun i => factorW (ha i) (hb i) (hb i) hs hz))) ?_
  rw [hc]
  exact le_of_eq (by ring)

private theorem cubicW {x : CoordsR n (P ι)} (h : ∀ i j, W (x i j) (10*(n+1))) :
    W (cubicR x) (18000*(n+1)^2) := by
  have h1 := wsum (fun i => wp (woR (h i)) 2)
  have h2 := wsum (fun i => wsum (fun j =>
    wp (shapeW (sideW (h (some i))) (sideW (h (some j)))) 2))
  have h3 := wsum (fun s => wsum (fun z => wp (mismatchW h s z) 2))
  refine widen (wa h1 (wa h2 h3)) ?_
  simp only [Nodes,Values,Slot,Fintype.card_prod,Fintype.card_option,Fintype.card_fin]
  ring_nf
  omega

private theorem unpackW (x : Key n → P ι) (h : ∀ i, W (x i) (8*n)) :
    ∀ i j, W (unpack x i j) (10*(n+1)) := by
  have hx (k : Key n) : W (x k) (10*(n+1)) := widen (h k) (by omega)
  have hz : W (0 : P ι) (10*(n+1)) := by unfold W; rw [weight_zero]; exact Nat.zero_le _
  have ho : W (1 : P ι) (10*(n+1)) := widen wo (Nat.zero_le _)
  intro i j
  cases i <;> fin_cases j <;> first | exact hx _ | exact hz | exact ho

end Weight
open Weight

theorem weight_form_quadratic {n : ℕ} {ι : Type} (x : Key n → MvPolynomial ι ℤ)
    (hx : ∀ i, Box.weight (x i) ≤ 2 ^ (8*n)) :
    Box.weight (form x) ≤ 2 ^ (20000*(n+1)^2) := by
  have h (i : Key n) : W (x i) (8*n) := hx i
  refine widen (wa (ws (cubicW (unpackW x h)) wo)
    (wp (ws (wm (h (.inl 0)) (h (.inl 2))) (wc n)) 2)) ?_
  ring_nf
  omega

theorem weight_form {n : ℕ} {ι : Type} (x : Key n → MvPolynomial ι ℤ)
    (hx : ∀ i, Box.weight (x i) ≤ 2 ^ (8*n)) :
    Box.weight (form x) ≤ 2 ^ (100000*(n+1)^3) :=
  (weight_form_quadratic x hx).trans (Nat.pow_le_pow_right (by decide : 0 < 2)
    (Nat.mul_le_mul (by decide) (Nat.pow_le_pow_right (Nat.succ_pos n) (by decide))))

end EP634.Slim
