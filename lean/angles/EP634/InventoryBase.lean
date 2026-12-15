import EP634.Plane

/-! Angle inventory data from the tile vertices and the three target corners. -/
noncomputable section
namespace EP634.Plane.Turn

def angles (θ : Point → Point → Point → ℝ) (t : Triangle) : Fin 3 → ℝ :=
  ![θ t.a t.b t.c, θ t.b t.c t.a, θ t.c t.a t.b]

structure Inventory (x y : Fin 3 → ℝ) (n : ℕ) where
  S : Finset Point
  e : Fin 3 → Fin 3 → ℕ
  c : Point → Fin 3 → ℕ
  k : Point → ℕ
  corners : ∀ i, ∑ j, (e i j : ℝ) * x j = y i
  inner : ∀ p ∈ S, ∑ j, (c p j : ℝ) * x j = (k p : ℝ) * Real.pi
  bound : ∀ p ∈ S, k p ≤ 2
  totals : ∀ j, (∑ i, e i j) + ∑ p ∈ S, c p j = n
  mass : (∑ p ∈ S, k p) + 1 = n

end EP634.Plane.Turn
end
