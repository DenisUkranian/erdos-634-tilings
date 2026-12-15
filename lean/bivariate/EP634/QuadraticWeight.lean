import EP634.SevenWeight
import EP634.SevenEval

/-!
# Quadratic bit length after specialization

Only the initial triangle has a scalar factor depending on n.
The other nine entries supplied to the transition function have weight
at most one. Blanks do not emit output, so the i-th output has passed
through at most i+1 transitions, even when the input is malformed.
-/
namespace EP634.Code
open EP634.Plane EP634.Box MvPolynomial
variable {n : ℕ}
namespace SevenGrowth
private abbrev P := MvPolynomial (Fin 7) ℤ

private theorem mono_mul {a b : P} (ha : weight a ≤ 1) (hb : weight b ≤ 1) :
    weight (a*b) ≤ 1 := (weight_mul _ _).trans (Nat.mul_le_mul ha hb)

private theorem square_six (a b c d e f : Fin 7) :
    weight (((X a : P) * X b * X c * X d * X e * X f)^2) ≤ 1 := by
  apply (weight_pow _ _).trans
  have h (i : Fin 7) : weight (X i : P) ≤ 1 := (weight_X _).le
  exact Nat.pow_le_pow_left
    (mono_mul (mono_mul (mono_mul (mono_mul (mono_mul (h a) (h b)) (h c)) (h d)) (h e)) (h f)) 2

private theorem aux_weight (n : ℕ) (i : Fin 3 ⊕ Fin 6) :
    weight (seven n (X : Fin 7 → P) (.inr i)) ≤ 1 := by
  rcases i with i | i
  · fin_cases i
    · exact square_six 6 5 1 2 3 4
    · exact square_six 6 5 0 2 3 4
    · exact square_six 6 5 0 1 3 4
  · exact (weight_X (Fin.castAdd 1 i)).le

private def PairLE (p : P × P) (B : ℕ) : Prop := weight p.1 ≤ B ∧ weight p.2 ≤ B

private def TriLE (t : Tri P) (B : ℕ) : Prop :=
  PairLE t.1 B ∧ PairLE t.2.1 B ∧ PairLE t.2.2 B

private theorem pair_mono {p : P × P} {B D : ℕ} (h : PairLE p B) (hBD : B ≤ D) :
    PairLE p D := ⟨h.1.trans hBD, h.2.trans hBD⟩

private theorem tri_mono {t : Tri P} {B D : ℕ} (h : TriLE t B) (hBD : B ≤ D) :
    TriLE t D := ⟨pair_mono h.1 hBD, pair_mono h.2.1 hBD, pair_mono h.2.2 hBD⟩

private theorem vertex_le {t : Tri P} {B : ℕ} (h : TriLE t B) (i : Fin 3) :
    PairLE (vertex t i) B := by
  fin_cases i
  · exact h.1
  · exact h.2.1
  · exact h.2.2

private theorem turn_le {a b c : P × P} {B : ℕ}
    (ha : PairLE a B) (hb : PairLE b B) (hc : PairLE c B) (i : Fin 3) :
    TriLE (turn i a b c) B := by
  fin_cases i
  · exact ⟨ha,hb,hc⟩
  · exact ⟨hc,ha,hb⟩
  · exact ⟨hb,hc,ha⟩

private theorem flatten_le {t : Tri P} {B : ℕ} (h : TriLE t B) (i : Fin 6) :
    weight (flatten t i) ≤ B := by
  fin_cases i
  · exact h.1.1
  · exact h.1.2
  · exact h.2.1.1
  · exact h.2.1.2
  · exact h.2.2.1
  · exact h.2.2.2

private theorem hinge_le {a b : P × P} {B : ℕ} (ha : PairLE a B) (hb : PairLE b B)
    {p u v w : P} (hp : weight p ≤ 1) (hu : weight u ≤ 1)
    (hv : weight v ≤ 3) (hw : weight w ≤ 2) (s : Bool) :
    PairLE (hinge a b p u v w s) (B*11) := by
  have hk : weight (orientSign s (p * u)) ≤ 1 := by
    cases s <;> simpa [orientSign,weight_neg] using mono_mul hp hu
  have hd₁ := (weight_sub b.1 a.1).trans (Nat.add_le_add hb.1 ha.1)
  have hd₂ := (weight_sub b.2 a.2).trans (Nat.add_le_add hb.2 ha.2)
  have hB : B + 1 * (3 * (B+B) + 2 * (B+B)) ≤ B*11 := by omega
  constructor
  · exact (weight_add _ _).trans ((Nat.add_le_add ha.1 ((weight_mul _ _).trans
      (Nat.mul_le_mul hk ((weight_sub _ _).trans (Nat.add_le_add
        ((weight_mul _ _).trans (Nat.mul_le_mul hv hd₁))
        ((weight_mul _ _).trans (Nat.mul_le_mul hw hd₂))))))).trans hB)
  · exact (weight_add _ _).trans ((Nat.add_le_add ha.2 ((weight_mul _ _).trans
      (Nat.mul_le_mul hk ((weight_add _ _).trans (Nat.add_le_add
        ((weight_mul _ _).trans (Nat.mul_le_mul hv hd₂))
        ((weight_mul _ _).trans (Nat.mul_le_mul hw hd₁))))))).trans hB)

private theorem root_le (n : ℕ) :
    TriLE (root (seven n (X : Fin 7 → P))) (2^(n+2)) := by
  have z : weight (0 : P) ≤ 2^(n+2) := by rw [weight_zero]; exact Nat.zero_le _
  exact ⟨⟨z,z⟩,⟨weight_seven_exp n (.inl 0),z⟩,
    ⟨weight_seven_exp n (.inl 1),weight_seven_exp n (.inl 2)⟩⟩

private theorem step_le (n : ℕ) (l : Tag) {t : Tri P} {B : ℕ} (ht : TriLE t B) :
    TriLE (step (seven n X) l t) (B*11) := by
  have htwo : weight (2 : P) = 2 := by simpa using weight_natCast (ι := Fin 7) 2
  have ha := vertex_le ht l.1.1
  have hb := vertex_le ht l.1.2
  unfold step
  apply turn_le _ (pair_mono ha (by omega)) _
  · apply hinge_le ha hb (aux_weight n _) (aux_weight n _)
    · exact (weight_mul _ _).trans
        ((Nat.mul_le_mul htwo.le (aux_weight n _)).trans (by decide))
    · rw [weight_zero]; decide
  · apply hinge_le ha hb (aux_weight n _) (aux_weight n _)
    · apply (weight_sub _ _).trans
      exact Nat.add_le_add
        ((weight_add _ _).trans (Nat.add_le_add (aux_weight n _) (aux_weight n _)))
        (aux_weight n _)
    · rw [weight_neg,htwo]

private theorem decode_le (n : ℕ) (l : List (Option Tag)) {stack : List (Tri P)}
    {B : ℕ} {t : Tri P} (ht : TriLE t B) (hs : ∀ z ∈ stack, TriLE z B) (i : ℕ) {z : Tri P}
    (hz : (decodeAux (step (seven n X)) t stack l)[i]? = some z) :
    TriLE z (B*11^(i+1)) := by
  induction l generalizing B t stack i with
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
      have ht' := step_le n a ht
      cases i with
      | zero =>
        simp only [decodeAux,List.getElem?_cons_zero,Option.some.injEq] at hz
        subst z
        exact ht'
      | succ i =>
        have hs' : ∀ y ∈ t :: stack, TriLE y (B*11) := by
          rw [List.forall_mem_cons]
          exact ⟨tri_mono ht (by omega),fun y hy => tri_mono (hs y hy) (by omega)⟩
        rw [pow_succ',← Nat.mul_assoc]
        exact ih ht' hs' i hz

private theorem recover_le (l : List (Option Tag)) (i : Fin n) :
    TriLE (recover l (seven n X) i) (2^(8*n)) := by
  have hi := i.isLt
  unfold recover decode
  cases he : (decodeAux (step (seven n (X : Fin 7 → P))) (root (seven n X)) [] l)[i.val]? with
  | none => exact tri_mono (root_le n) (Nat.pow_le_pow_right (by decide) (by omega))
  | some z =>
    apply tri_mono (decode_le n l (root_le n) (by simp) i.val he)
    apply (Nat.mul_le_mul_left _
      (Nat.pow_le_pow_left (show 11 ≤ 2^4 by decide) (i.val+1))).trans
    rw [← pow_mul,← pow_add]
    exact Nat.pow_le_pow_right (by decide) (by omega)

theorem raw_bound (hn : 0 < n) (l : List (Option Tag)) (i : Slim.Key n) :
    weight (raw l (seven n (X : Fin 7 → MvPolynomial (Fin 7) ℤ)) i) ≤ 2^(8*n) := by
  rcases i with i | ⟨i,j⟩
  · exact (weight_seven_exp n (.inl i)).trans (Nat.pow_le_pow_right (by decide) (by omega))
  · exact flatten_le (recover_le l i) j

end SevenGrowth

theorem weight_seven_poly_quadratic (w : Word n) :
    weight (sevenPoly w) ≤ 2^(21000*(n+1)^2) := by
  by_cases hn : 0 < n
  · have h := eval_sevenPoly_ring w (X : Fin 7 → MvPolynomial (Fin 7) ℤ)
    rw [show Int.castRingHom (MvPolynomial (Fin 7) ℤ) = C from Subsingleton.elim _ _,eval₂_eta] at h
    rw [h]
    exact (Slim.weight_form_quadratic _ (SevenGrowth.raw_bound hn _)).trans
      (Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_right _ (by decide)))
  · apply (weight_seven_poly_cubic w).trans
    apply Nat.pow_le_pow_right (by decide)
    rw [show n = 0 by omega]
    decide

end EP634.Code
