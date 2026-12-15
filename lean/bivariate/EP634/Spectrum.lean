import EP634.WidthGain
import EP634.TwoLocus
import EP634.IsoscelesRatios
import EP634.RationalShapes
import EP634.Layouts

/-!
# Congruent triangle dissections. Counts, shape pairs and witnesses.
The main theorem has one input n. A second theorem describes the effect
of prescribing a tile. The test works even at n = 0.
-/
namespace EP634.Structure
open Code Heron MvPolynomial
variable {n : ℕ}

theorem shape_iff (n : ℕ) (x b : Shape) :
    ValidShape n x b ↔
      (0 < n ∧ (∀ i, 0 < x i) ∧ H x = 16 ∧ standard n x b) ∨
      ∃ u : ℝ, 0 < u ∧ u < 1 ∧ slice n u (x,b) := by
  constructor
  · intro h
    rcases (pair_iff _ _ _).mp h with ⟨hs,_⟩|h'
    · exact .inl ⟨h.1,h.2.1,(constraint h).1,hs⟩
    · exact .inr h'
  · rintro (⟨hn,hx,hh,hs⟩|h)
    · exact standard_valid hn hx hh hs
    · exact (pair_iff _ _ _).mpr (.inr h)

/-- Every normalized tile admits a target precisely at the positive square counts. -/
theorem universal_iff (n : ℕ) :
    (∀ x : Shape, (∀ i, 0 < x i) → H x = 16 → ∃ b, ValidShape n x b) ↔
      0 < n ∧ ∃ k : ℕ, n = k^2 := by
  constructor
  · intro h
    obtain ⟨hx,hh,_⟩ := powerTile_spec (m:=21) (by decide)
    exact (power_counts (m:=21) (by decide) n).mp (h _ hx hh)
  · rintro ⟨hn,k,rfl⟩ x hx hh
    have hk : 0 < k := Nat.pos_of_ne_zero (by intro he; simp [he] at hn)
    exact ⟨_,square_shapes hk hx hh⟩

noncomputable def obstruction (n : ℕ) (M : Four.Mat) := Two.locus n M (Equiv.refl _)

theorem obstruction_spec (hn : 0 < n) (hs : ¬∃ k : ℕ, n = k^2)
    (M : Four.Mat) (i : Ordered.Index n) :
    obstruction n M ≠ 0 ∧ (obstruction n M).totalDegree ≤ 24 ∧ equation n M i ≠ 0 ∧
    ∀ b, 0 ≤ eval₂ (Int.castRingHom ℝ) b (equation n M i) ∧
      (eval₂ (Int.castRingHom ℝ) b (equation n M i) = 0 →
       eval₂ (Int.castRingHom ℝ) b (obstruction n M) = 0) :=
  Two.locus_spec n M (Equiv.refl _) (Ordered.polynomial n i) hn hs

/-- The full count criterion and its structural refinements. -/
theorem classification (n : ℕ) :
    (OrdinaryTiling n ↔ 0 < n ∧ 0 < total n) ∧
    (check n = true ↔ OrdinaryTiling n) ∧
    (OrdinaryTiling n ↔ 0 < n ∧ ∃ j < limit n, verify n j = true) ∧
    limit n ≤ 2^width n ∧ width n ≤ constant*(n+1)^15 ∧
    (0 < n → 10^17 * (n+1)^19 * width n ≤ Code.witnessBits n) ∧
    (OrdinaryTiling n ↔ 0 < n ∧ ∃ M ∈ matrices n, ∃ i : Ordered.Index n,
      ∃ y : Fin 2 → ℝ, eval₂ (Int.castRingHom ℝ) y (equation n M i) = 0) ∧
    (matrices n).card * Code.count n ≤ 4 * (n+11).choose 9 * 81^n ∧
    (∀ M ∈ matrices n, ∀ i : Ordered.Index n,
      (equation n M i).totalDegree ≤ Two.degBound n ∧
      Box.weight (equation n M i) ≤ 2^Two.coeffBits n ∧
      (equation n M i).support.card ≤ (2+Two.degBound n).choose 2) ∧
    (0 < n → (¬∃ k : ℕ, n = k^2) → ∀ M : Four.Mat, ∀ i : Ordered.Index n,
      obstruction n M ≠ 0 ∧ (obstruction n M).totalDegree ≤ 24 ∧ equation n M i ≠ 0 ∧
      ∀ b, 0 ≤ eval₂ (Int.castRingHom ℝ) b (equation n M i) ∧
        (eval₂ (Int.castRingHom ℝ) b (equation n M i) = 0 →
         eval₂ (Int.castRingHom ℝ) b (obstruction n M) = 0)) ∧
    (OrdinaryTiling n ↔ (∃ k : ℕ, 0 < k ∧ n = k^2) ∨
      ∃ u : ℝ, 0 < u ∧ u < 1 ∧ ∃ z, slice n u z) ∧
    (∀ x b, ValidShape n x b ↔
      (0 < n ∧ (∀ i, 0 < x i) ∧ H x = 16 ∧ standard n x b) ∨
      ∃ u : ℝ, 0 < u ∧ u < 1 ∧ slice n u (x,b)) ∧
    (∀ u : ℝ, ∃ f : Finset (Shape × Shape), f.card ≤ 4*(n+11).choose 9 ∧
       ∀ z, z ∈ f ↔ slice n u z) ∧
    ((∀ x : Shape, (∀ i, 0 < x i) → H x = 16 → ∃ b, ValidShape n x b) ↔
      0 < n ∧ ∃ k : ℕ, n = k^2) ∧
    ((isoRatios n).Infinite ↔ 0 < n ∧ ∃ k : ℕ, n = k^2) ∧
    (∃ S : Finset (Shape × Shape), S.card ≤ 4*(n+8).choose 6 ∧
      ∀ x b, (x,b) ∈ S ↔ ValidShape n x b ∧ x 0 = x 1 ∧ ¬standard n x b) ∧
    (∀ x, {b | ValidShape n x b}.Finite ∧ {b | ValidShape n x b}.ncard ≤ 2*(n+7).choose 6) ∧
    (∀ x, (⋃ b, layouts n x b).Finite ∧
      (⋃ b, layouts n x b).ncard ≤ 4*(n+7).choose 6 * Code.count n) ∧
    (∀ m : ℕ, 21 ≤ m → ((∃ b, ValidShape n (powerTile m) b) ↔
      0 < n ∧ ∃ k : ℕ, n = k^2)) ∧
    (∀ B : ℕ, 10 ≤ B → (n+2)^4 + 81*n^2 ≤ B →
      ((∃ b, ValidShape n (ratTile B) b) ↔ 0 < n ∧ ∃ k : ℕ, n = k^2)) :=
  ⟨sum_iff n,check_iff n,certificate n,limit_le n,width_le n,width_gain,
   two_iff n,number n,fun _ h i => ⟨(eq_bounds h i).1,(eq_bounds h i).2,terms h i⟩,
   obstruction_spec,interval_iff n,shape_iff n,slice_card n,universal_iff n,
   isosceles_infinite_iff n,isosceles_list n,targets_bound n,all_layouts n,
   fun _ h => power_counts h n,fun _ h hg => rat_counts h hg⟩

end EP634.Structure
