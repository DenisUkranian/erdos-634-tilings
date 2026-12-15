import EP634.FanSpectrum
import EP634.FanQuadratic
import EP634.SimilarQuadratic
import EP634.FanHeight

/-!
# An angle and boundary classification of ordinary congruent triangle tilings

The pool depends only on the integer n. Its size bound precedes the
placement test. All exceptional families have explicit parameters.
-/
noncomputable section
open scoped Classical
namespace EP634.Fan
open Code Structure Heron

def candidates (n : ℕ) : Finset (Shape × Shape) :=
  if ∃ k : ℕ, n = k^2 then anglePool n else Rep.pool n ∪ anglePool n

def pairBudget (n : ℕ) := 1674992 + 36900*(n+1)^2

theorem pool_bound (n : ℕ) : (candidates n).card ≤ pairBudget n := by
  unfold candidates pairBudget
  split
  · exact (angle_bound n).trans (Nat.add_le_add_left (Nat.mul_le_mul_right _
      (by decide : 36288 ≤ 36900)) _)
  · refine (Finset.card_union_le _ _).trans ((Nat.add_le_add (Rep.pool_le n) (angle_bound n)).trans ?_)
    exact le_of_eq (by ring)

theorem pool_complete (n : ℕ) : finiteList n ⊆ candidates n := by
  unfold finiteList candidates
  split
  · exact angle_sub n
  next hs => exact Finset.union_subset_union (Rep.pool_sub n hs) (angle_sub n)

theorem tested_pair (n : ℕ) (x b : Shape) :
    ValidShape n x b ↔ Dilated n x b ∨ Folded n x b ∨
      ((x,b) ∈ candidates n ∧ admissible n (x,b)) := by
  constructor
  · intro h
    rcases (shape_iff n x b).mp h with ha|hb|hc
    · exact .inl ha
    · exact .inr (.inl hb)
    exact .inr (.inr ⟨pool_complete n (Finset.mem_filter.mp hc).1,(fixed_shapes n x b).mp h⟩)
  · rintro (ha|hb|⟨_,hc⟩)
    · exact (shape_iff n x b).mpr (.inl ha)
    · exact folded_valid hb
    · exact (fixed_shapes n x b).mpr hc

theorem finite_test (n : ℕ) :
    OrdinaryTiling n ↔ exceptional n ∨ ∃ z ∈ candidates n, admissible n z := by
  constructor
  · intro h
    rcases (Fan.count_iff n).mp h with he|⟨⟨x,b⟩,hm⟩
    · exact .inl he
    exact .inr ⟨(x,b),pool_complete n hm,(fixed_shapes n x b).mp (finiteList_valid hm)⟩
  · rintro (he|⟨⟨x,b⟩,_,hz⟩)
    · exact occurs he
    · exact (ordinary_shapes n).mpr ⟨x,b,(fixed_shapes n x b).mpr hz⟩

theorem filtered (n : ℕ) :
    remainder n = (candidates n).filter fun z =>
      admissible n z ∧ ¬Dilated n z.1 z.2 ∧ ¬Folded n z.1 z.2 := by
  ext ⟨x,b⟩
  rw [Finset.mem_filter,remainder_iff]
  constructor
  · rintro ⟨h,hd,hf⟩
    have hr := (remainder_iff n x b).mpr ⟨h,hd,hf⟩
    exact ⟨pool_complete n (Finset.mem_filter.mp hr).1,(fixed_shapes n x b).mp h,hd,hf⟩
  · rintro ⟨_,ha,hd,hf⟩
    exact ⟨(fixed_shapes n x b).mpr ha,hd,hf⟩

theorem remainder_bound (n : ℕ) : (remainder n).card ≤ pairBudget n :=
  (remainder_le n).trans ((Finset.card_le_card (pool_complete n)).trans (pool_bound n))

theorem classification (n : ℕ) :
    (OrdinaryTiling n ↔ exceptional n ∨ ∃ z ∈ candidates n, admissible n z) ∧
    (∀ x b, ValidShape n x b ↔ Dilated n x b ∨ Folded n x b ∨ (x,b) ∈ remainder n) ∧
    (∀ x b, (x,b) ∈ remainder n ↔ ValidShape n x b ∧ ¬Dilated n x b ∧ ¬Folded n x b) ∧
    (candidates n).card ≤ pairBudget n ∧ (remainder n).card ≤ pairBudget n ∧
    ((tiles n).Infinite ↔ exceptional n) ∧ ((targets n).Infinite ↔ exceptional n) ∧
    ({z : Shape × Shape | ValidShape n z.1 z.2}.Infinite ↔ exceptional n) ∧
    Fintype.card (Kind × ↥(RootList.smallRows n)) ≤ 168*(n+1)^2 ∧
    (∀ k m, (gate n k m).natDegree ≤ 6) ∧
    (∀ k m, (∑ j, m j) ≤ n → ∀ i, ((gate n k m).coeff i).natAbs ≤ 54*n^2 + 81*n) ∧
    Fintype.card (Plan n) = (3*(n+1)).choose n * 12^n :=
  ⟨finite_test n,shape_iff n,remainder_iff n,pool_bound n,remainder_bound n,
    tiles_infinite n,targets_infinite n,pairs_infinite n,short_index_bound n,
    gate_degree n,fun k _ h => gate_height k h,card_plan n⟩

end EP634.Fan
end
