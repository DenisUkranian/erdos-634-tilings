import EP634.Cubic

/-!
A sparse integer polynomial in 6n+3 coordinates.
The container starts at the origin with its second vertex on the x-axis.
Each tile's determinant is normalized to one. The container orientation
term becomes the constant one, replaced here by the squared area residual.
-/
namespace EP634.Slim
open EP634.Plane EP634.Plane.Poly

abbrev Key (n : ℕ) := Fin 3 ⊕ (Fin n × Fin 6)

theorem card_key (n : ℕ) : Fintype.card (Key n) = 6 * n + 3 := by
  simp [Key, Nat.mul_comm, Nat.add_comm]

variable {n : ℕ} {R S : Type} [CommRing R] [CommRing S]

def unpack (x : Key n → R) : CoordsR n R
  | none => ![0, 0, x (.inl 0), 0, x (.inl 1), x (.inl 2), 0]
  | some i => ![x (.inr (i, 0)), x (.inr (i, 1)), x (.inr (i, 2)),
      x (.inr (i, 3)), x (.inr (i, 4)), x (.inr (i, 5)), 1]

noncomputable def form (x : Key n → R) : R :=
  (cubicR (unpack x) - 1) + (x (.inl 0) * x (.inl 2) - (n : R)) ^ 2

end EP634.Slim
