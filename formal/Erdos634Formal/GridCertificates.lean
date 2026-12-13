import Mathlib

/-!
# Erdős 634: explicit congruent triangles in the standard grid

For each pair of indices (i,j) in Fin n × Fin n, the definition
below supplies an upward or a downward unit right-isosceles triangle.
We prove the squared side lengths, containment of each vertex in
the target triangle, and injectivity of the indexed placements.

The union / no-interior-overlap properties are NOT proved here, so
this file alone is not a geometric tiling theorem.
-/

namespace Erdos634
namespace Grid

abbrev Point := ℤ × ℤ

structure LatticeTriangle where
  a : Point
  b : Point
  c : Point
  deriving DecidableEq

def squaredDistance (p q : Point) : ℤ :=
  (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2

/-- The target right triangle has vertices (0,0), (n,0), (0,n). -/
def InTarget (n : ℕ) (p : Point) : Prop :=
  0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ (n : ℤ)

/-- A canonical index for each of the n² unit triangles in the usual
triangular lattice subdivision. Reflected (downward) cells are enumerated
by reflecting the part of the n×n index square above the diagonal. -/
def gridTriangle (n : ℕ) (i j : Fin n) : LatticeTriangle :=
  if i.val + j.val < n then
    { a := ((i.val : ℤ), (j.val : ℤ))
      b := ((i.val : ℤ) + 1, (j.val : ℤ))
      c := ((i.val : ℤ), (j.val : ℤ) + 1) }
  else
    { a := ((n : ℤ) - (i.val : ℤ), (n : ℤ) - (j.val : ℤ))
      b := ((n : ℤ) - (i.val : ℤ) - 1, (n : ℤ) - (j.val : ℤ))
      c := ((n : ℤ) - (i.val : ℤ), (n : ℤ) - (j.val : ℤ) - 1) }

/-- Every indexed cell has squared side lengths 1, 1, 2.
This proves pairwise side-length congruence without relying on diagrams. -/
theorem grid_sides (n : ℕ) (i j : Fin n) :
    squaredDistance (gridTriangle n i j).a (gridTriangle n i j).b = 1 ∧
    squaredDistance (gridTriangle n i j).a (gridTriangle n i j).c = 1 ∧
    squaredDistance (gridTriangle n i j).b (gridTriangle n i j).c = 2 := by
  by_cases h : i.val + j.val < n
  · simp [gridTriangle, h, squaredDistance] <;> ring
  · simp [gridTriangle, h, squaredDistance] <;> ring

/-- All three vertices of every indexed cell belong to the target. -/
theorem grid_vertices_inside (n : ℕ) (i j : Fin n) :
    InTarget n (gridTriangle n i j).a ∧
    InTarget n (gridTriangle n i j).b ∧
    InTarget n (gridTriangle n i j).c := by
  have hi := i.isLt
  have hj := j.isLt
  by_cases h : i.val + j.val < n
  · simp [InTarget, gridTriangle, h] <;> omega
  · simp [InTarget, gridTriangle, h] <;> omega

/-- Distinct indices give distinct oriented geometric triangles. -/
theorem grid_injective (n : ℕ) :
    Function.Injective (fun ij : Fin n × Fin n =>
      gridTriangle n ij.1 ij.2) := by
  intro ij kl heq
  rcases ij with ⟨i, j⟩
  rcases kl with ⟨k, l⟩
  have ha := congrArg (fun t : LatticeTriangle => t.a) heq
  have hb := congrArg (fun t : LatticeTriangle => t.b) heq
  have hax := congrArg Prod.fst ha
  have hay := congrArg Prod.snd ha
  have hbx := congrArg Prod.fst hb
  by_cases hi : i.val + j.val < n
  · by_cases hk : k.val + l.val < n
    · simp [gridTriangle, hi, hk] at hax hay
      have hik : i.val = k.val := by exact_mod_cast hax
      have hjl : j.val = l.val := by exact_mod_cast hay
      cases Fin.ext hik
      cases Fin.ext hjl
      rfl
    · simp [gridTriangle, hi, hk] at hax hbx
      omega
  · by_cases hk : k.val + l.val < n
    · simp [gridTriangle, hi, hk] at hax hbx
      omega
    · simp [gridTriangle, hi, hk] at hax hay
      have hik : i.val = k.val := by omega
      have hjl : j.val = l.val := by omega
      cases Fin.ext hik
      cases Fin.ext hjl
      rfl

/-- The number of distinct indexed congruent placements is exactly n². -/
theorem number_of_distinct_cells (n : ℕ) :
    (Finset.univ.image (fun ij : Fin n × Fin n =>
      gridTriangle n ij.1 ij.2)).card = n ^ 2 := by
  rw [Finset.card_image_iff.mpr (grid_injective n)]
  simp [Fintype.card_prod, pow_two]

end Grid
end Erdos634
