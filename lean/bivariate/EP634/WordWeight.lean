import EP634.Raw
import EP634.WeightOps
import EP634.FormWeight

/-!
The coefficient norm can grow at most elevenfold per move of the traversal.
The argument covers every possible input word, including unmatched blanks,
and the default triangle used when the list is shorter than the tile count.
-/
namespace EP634.Code
open EP634.Plane EP634.Box MvPolynomial
variable {n : ℕ}

private abbrev PolyWordWeight := MvPolynomial Key ℤ

private def PairLE (p : PolyWordWeight × PolyWordWeight) (B : ℕ) : Prop := weight p.1 ≤ B ∧ weight p.2 ≤ B

private def TriLE (t : Tri PolyWordWeight) (B : ℕ) : Prop :=
  PairLE t.1 B ∧ PairLE t.2.1 B ∧ PairLE t.2.2 B

private theorem pair_mono {p : PolyWordWeight × PolyWordWeight} {B D : ℕ} (h : PairLE p B) (hBD : B ≤ D) :
    PairLE p D := ⟨h.1.trans hBD, h.2.trans hBD⟩

private theorem tri_mono_weight {t : Tri PolyWordWeight} {B D : ℕ} (h : TriLE t B) (hBD : B ≤ D) :
    TriLE t D := ⟨pair_mono h.1 hBD, pair_mono h.2.1 hBD, pair_mono h.2.2 hBD⟩

private theorem vertex_le {t : Tri PolyWordWeight} {B : ℕ} (h : TriLE t B) (i : Fin 3) :
    PairLE (vertex t i) B := by
  fin_cases i
  · exact h.1
  · exact h.2.1
  · exact h.2.2

private theorem turn_le {a b c : PolyWordWeight × PolyWordWeight} {B : ℕ}
    (ha : PairLE a B) (hb : PairLE b B) (hc : PairLE c B) (i : Fin 3) :
    TriLE (turn i a b c) B := by
  fin_cases i
  · exact ⟨ha,hb,hc⟩
  · exact ⟨hc,ha,hb⟩
  · exact ⟨hb,hc,ha⟩

private theorem flatten_le {t : Tri PolyWordWeight} {B : ℕ} (h : TriLE t B) (i : Fin 6) :
    weight (flatten t i) ≤ B := by
  fin_cases i
  · exact h.1.1
  · exact h.1.2
  · exact h.2.1.1
  · exact h.2.1.2
  · exact h.2.2.1
  · exact h.2.2.2

private theorem hinge_le {a b : PolyWordWeight × PolyWordWeight} {B : ℕ} (ha : PairLE a B) (hb : PairLE b B)
    (p u : Key) {v w : PolyWordWeight} (hv : weight v ≤ 3) (hw : weight w ≤ 2) (s : Bool) :
    PairLE (hinge a b (X p) (X u) v w s) (B*11) := by
  have hk : weight (orientSign s ((X p : PolyWordWeight) * X u)) ≤ 1 := by
    have h := weight_mul (X p : PolyWordWeight) (X u)
    cases s <;> simpa [orientSign, weight_neg, weight_X] using h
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

private theorem root_le : TriLE (root (X : Key → PolyWordWeight)) 1 := by
  simp only [TriLE,PairLE,root,weight_zero,weight_X]
  omega

private theorem step_le (l : Tag) {t : Tri PolyWordWeight} {B : ℕ} (ht : TriLE t B) :
    TriLE (step (X : Key → PolyWordWeight) l t) (B*11) := by
  have htwo : weight (2 : PolyWordWeight) = 2 := by simpa using weight_natCast (ι := Key) 2
  have ha := vertex_le ht l.1.1
  have hb := vertex_le ht l.1.2
  unfold step
  apply turn_le _ (pair_mono ha (by omega)) _
  · apply hinge_le ha hb
    · exact (weight_mul _ _).trans (by rw [htwo,weight_X]; decide)
    · rw [weight_zero]; decide
  · apply hinge_le ha hb
    · apply (weight_sub _ _).trans
      apply (Nat.add_le_add_right (weight_add _ _) _).trans
      rw [weight_X,weight_X,weight_X]
    · rw [weight_neg,htwo]


private theorem decodeAux_le (l : List (Option Tag)) {B : ℕ} {p : Tri PolyWordWeight} {S : List (Tri PolyWordWeight)}
    (hp : TriLE p B) (hs : ∀ x ∈ S, TriLE x B) :
    ∀ y ∈ decodeAux (step (X : Key → PolyWordWeight)) p S l, TriLE y (B * 11^l.length) := by
  induction l generalizing B p S with
  | nil => simp [decodeAux]
  | cons a l ih =>
    intro y hy
    rw [List.length_cons, pow_succ', ← Nat.mul_assoc]
    have hB : B ≤ B*11 := by omega
    cases a with
    | none =>
      cases S with
      | nil =>
        rw [decodeAux] at hy
        exact ih (tri_mono_weight hp hB) (by simp) y hy
      | cons x xs =>
        rw [decodeAux] at hy
        exact ih (tri_mono_weight (hs x (by simp)) hB)
          (fun z hz => tri_mono_weight (hs z (List.mem_cons_of_mem _ hz)) hB) y hy
    | some a =>
      rw [decodeAux, List.mem_cons] at hy
      rcases hy with rfl | hy
      · exact tri_mono_weight (step_le a hp) (Nat.le_mul_of_pos_right _ (by positivity))
      · apply ih (step_le a hp) _ y hy
        intro z hz
        rcases List.mem_cons.mp hz with rfl | hz
        · exact tri_mono_weight hp hB
        · exact tri_mono_weight (hs z hz) hB

private theorem recover_le (l : List (Option Tag)) (i : Fin n) :
    TriLE (recover l (X : Key → PolyWordWeight) i) (11^l.length) := by
  unfold recover
  cases h : (decode (step (X : Key → PolyWordWeight)) (root X) l)[i.val]? with
  | none => exact tri_mono_weight root_le (by change 0 < 11^l.length; positivity)
  | some y =>
    have hy := List.mem_of_getElem? h
    have hh := decodeAux_le l (S := []) root_le (by simp) y hy
    rw [one_mul] at hh
    exact hh

theorem weight_raw (w : Word n) (i : Slim.Key n) :
    weight (raw (List.ofFn w) (X : Key → MvPolynomial Key ℤ) i) ≤ 2 ^ (8*n) := by
  rcases i with i | ⟨i,j⟩
  · rw [raw_root, weight_X]
    exact Nat.one_le_pow _ _ (by decide)
  · rw [raw_tile]
    apply (flatten_le (recover_le _ i) j).trans
    rw [List.length_ofFn, show 8*n = 4*(2*n) by omega, pow_mul 2 4]
    exact Nat.pow_le_pow_left (show 11 ≤ 2 ^ 4 by decide) (2*n)

theorem poly_eq_form (w : Word n) :
    poly w = Slim.form (n := n) (raw (List.ofFn w) (X : Key → MvPolynomial Key ℤ)) := by
  rw [poly, Slim.slimPoly_eq]
  have h := Slim.map_form (bind₁ (raw (List.ofFn w) (X : Key → PolyWordWeight) (n := n))).toRingHom
    (X : Slim.Key n → MvPolynomial (Slim.Key n) ℤ)
  change bind₁ _ (Slim.form _) = Slim.form (fun i => bind₁ _ (X i)) at h
  simp only [bind₁_X_right] at h
  exact h

theorem weight_poly_quadratic (w : Word n) :
    weight (poly w) ≤ 2 ^ (20000 * (n+1)^2) := by
  rw [poly_eq_form]
  exact Slim.weight_form_quadratic (n := n) _ (weight_raw w)

theorem weight_poly (w : Word n) :
    weight (poly w) ≤ 2 ^ (100000 * (n+1)^3) := by
  rw [poly_eq_form]
  exact Slim.weight_form (n := n) _ (weight_raw w)

end EP634.Code
