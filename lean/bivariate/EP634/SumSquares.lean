import EP634.Primitive
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.NumberTheory.PrimesCongruentOne

/-!
Two similar triangles along the altitude of a right triangle carry
square grids of orders a and b. Their union realizes the sum of squares.
All primes congruent to one modulo four must be in every generating set.
-/
noncomputable section
namespace EP634.Plane

private theorem horizontal (H : Grid.Test) (a b : ℝ) :
    edge H (a,0) (b,0) =
      H {p : Point | p.2 = 0} (a,0) - H {p : Point | p.2 = 0} (b,0) := by
  by_cases h : a = b
  · subst b; simp [edge]
  have he : line (a,0) (b,0) = {p : Point | p.2 = 0} := by
    ext p
    simp [line,det,sub_ne_zero.mpr (Ne.symm h)]
  rw [edge,he]

private theorem positive_sq_add_sq {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    Tileable (a^2+b^2) := by
  let T : Triangle := ⟨(0,0),(a,0),(0,b)⟩
  let U : Triangle := ⟨(0,0),(0,a),(-(b:ℝ),0)⟩
  let V : Triangle := ⟨(-(b:ℝ)^2,0),((a:ℝ)^2,0),(0,(a:ℝ)*b)⟩
  let S : Grid.Shapes := {T.sides}
  have ht : T.Pos := by simp [T,Triangle.Pos,det]; positivity
  have hu : U.Pos := by simp [U,Triangle.Pos,det]; positivity
  have hv : V.Pos := by simp [V,Triangle.Pos,det]; positivity
  have hst : T.sides ∈ S := Set.mem_singleton _
  have hsu : U.sides ∈ S := by
    simp [S,T,U,Triangle.sides,dist2,add_comm]
  have ht' : Grid.dilate T a = ⟨(0,0),((a:ℝ)^2,0),(0,(a:ℝ)*b)⟩ := by
    simp [Grid.dilate,Grid.node,T,sq]
  have hu' : Grid.dilate U b = ⟨(0,0),(0,(a:ℝ)*b),(-(b:ℝ)^2,0)⟩ := by
    simp [Grid.dilate,Grid.node,U,sq,mul_comm]
  have hpack : Grid.Packet S (a^2+b^2) (Grid.bd V) := by
    apply Grid.merge (Grid.grid_packet (Grid.single _ ht hst) a)
      (Grid.grid_packet (Grid.single _ hu hsu) b) (by simp)
    intro H
    rw [ht',hu']
    simp only [Grid.bd,boundary,V,horizontal]
    rw [Grid.flip H (0,0) (0,(a:ℝ)*b)]
    abel
  obtain ⟨u,ho,hm⟩ := hpack
  refine (tileable_iff_matched _).mpr ⟨by positivity,V,u,hv,fun i => (ho i).1,?_,hm⟩
  intro i j
  have hside (k) : (u k).sides = T.sides := (ho k).2
  unfold Triangle.Congruent
  rw [hside i,hside j]
  exact Or.inl rfl

theorem tileable_sq_add_sq {a b : ℕ} (h : 0 < a^2+b^2) : Tileable (a^2+b^2) := by
  rcases Nat.eq_zero_or_pos a with rfl|ha
  · simp at h
    simpa using tileable_square (k:=b) (Nat.pos_of_ne_zero (by rintro rfl; simp at h))
  rcases Nat.eq_zero_or_pos b with rfl|hb
  · simpa using tileable_square ha
  · exact positive_sq_add_sq ha hb

theorem primitive_prime {p : ℕ} (hp : Nat.Prime p) (h : p % 4 ≠ 3) : Primitive p := by
  letI : Fact p.Prime := ⟨hp⟩
  obtain ⟨a,b,he⟩ := Nat.Prime.sq_add_sq h
  apply primitive_of_squarefree _ (Nat.prime_iff.mp hp).squarefree
  rw [← he]
  exact tileable_sq_add_sq (he.symm ▸ hp.pos)

theorem primitive_infinite : Set.Infinite primitiveSet := by
  apply Set.infinite_of_forall_exists_gt
  intro n
  obtain ⟨p,hp,hg,hm⟩ := Nat.exists_prime_gt_modEq_one (k:=4) n (by decide)
  have hh : p % 4 = 1 := hm
  exact ⟨p,primitive_prime hp (by omega),hg⟩

theorem infinite_of_generates {A : Set ℕ} (h : Generates A) : Set.Infinite A :=
  primitive_infinite.mono (primitive_least h)

end EP634.Plane
end
