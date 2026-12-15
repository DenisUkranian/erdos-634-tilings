import EP634.Raw

/-!
# Evaluating a traversal polynomial

Mapping the coefficients of every point commutes with the polynomial
hinge construction, the stack operations, and recovery of coordinates.
No condition on the input word is needed.
-/

namespace EP634.Code
open EP634.Plane MvPolynomial

private theorem decodeAux_map {α β γ : Type} (u : α → β → β) (v : α → γ → γ)
    (g : β → γ) (h : ∀ a x, g (u a x) = v a (g x))
    (x : β) (s : List β) (l : List (Option α)) :
    (decodeAux u x s l).map g = decodeAux v (g x) (s.map g) l := by
  induction l generalizing x s with
  | nil => rfl
  | cons a l ih =>
    cases a with
    | some a => simp only [decodeAux, List.map_cons, ih, h]
    | none => cases s <;> simp only [decodeAux, List.map_nil, List.map_cons, ih]

variable {R S : Type} [CommRing R] [CommRing S] (f : R →+* S)

private def ptMap (p : R × R) : S × S := (f p.1, f p.2)
private def triMap (t : Tri R) : Tri S := (ptMap f t.1, ptMap f t.2.1, ptMap f t.2.2)

private theorem hinge_map (a b : R × R) (P U v w : R) (s : Bool) :
    ptMap f (hinge a b P U v w s) = hinge (ptMap f a) (ptMap f b) (f P) (f U) (f v) (f w) s := by
  cases s <;> simp [ptMap, hinge, orientSign]

private theorem turn_map (i : Fin 3) (a b c : R × R) :
    triMap f (turn i a b c) = turn i (ptMap f a) (ptMap f b) (ptMap f c) := by
  fin_cases i <;> rfl

private theorem vertex_map (t : Tri R) (i : Fin 3) :
    ptMap f (vertex t i) = vertex (triMap f t) i := by
  fin_cases i <;> rfl

private theorem root_map (x : Key → R) :
    triMap f (root x) = root (fun k => f (x k)) := by
  simp only [root, triMap, ptMap, map_zero]

private theorem step_map (x : Key → R) (a : Tag) (t : Tri R) :
    triMap f (step x a t) = step (fun k => f (x k)) a (triMap f t) := by
  simp only [step, turn_map, hinge_map, vertex_map, map_mul, map_add, map_sub,
    map_neg, map_zero, map_ofNat]

private theorem recover_map {n : ℕ} (l : List (Option Tag)) (x : Key → R) (i : Fin n) :
    triMap f (recover l x i) = recover l (fun k => f (x k)) i := by
  have h : (decode (step x) (root x) l).map (triMap f) =
      decode (step (fun k => f (x k))) (root (fun k => f (x k))) l := by
    unfold decode
    rw [decodeAux_map _ _ _ (step_map f x), root_map, List.map_nil]
  unfold recover
  rw [← h, List.getElem?_map, ← root_map, Option.getD_map]

private theorem flatten_map (t : Tri R) (j : Fin 6) :
    f (flatten t j) = flatten (triMap f t) j := by
  fin_cases j <;> rfl

theorem raw_map {n : ℕ} (l : List (Option Tag)) (x : Key → R) :
    (fun k => f (raw (n := n) l x k)) = raw l (fun k => f (x k)) := by
  funext k
  rcases k with i|⟨i,j⟩
  · rfl
  · simp only [raw_tile, flatten_map, recover_map]

theorem poly_eq {n : ℕ} (w : Word n) :
    poly w = Slim.form (n := n) (raw (List.ofFn w) (X : Key → MvPolynomial Key ℤ)) := by
  rw [poly, Slim.slimPoly_eq]
  let g := raw (n := n) (List.ofFn w) (X : Key → MvPolynomial Key ℤ)
  have h := Slim.map_form (bind₁ g).toRingHom (X : Slim.Key n → MvPolynomial (Slim.Key n) ℤ)
  change bind₁ g (Slim.form X) = Slim.form (fun i => bind₁ g (X i)) at h
  simp only [bind₁_X_right] at h
  exact h

theorem eval_poly_ring {n : ℕ} (w : Word n) (x : Key → R) :
    MvPolynomial.eval₂ (Int.castRingHom R) x (poly w) =
      Slim.form (n := n) (raw (List.ofFn w) x) := by
  rw [poly_eq]
  have h := Slim.map_form (eval₂Hom (Int.castRingHom R) x)
    (raw (n := n) (List.ofFn w) (X : Key → MvPolynomial Key ℤ))
  rw [raw_map] at h
  simp only [coe_eval₂Hom, eval₂_X] at h
  exact h

theorem eval_poly {n : ℕ} (w : Word n) (x : Key → ℝ) :
    MvPolynomial.eval₂ (Int.castRingHom ℝ) x (poly w) =
      Slim.form (n := n) (raw (List.ofFn w) x) :=
  eval_poly_ring w x

end EP634.Code
