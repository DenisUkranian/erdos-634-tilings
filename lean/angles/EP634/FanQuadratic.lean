import EP634.FanLimited
import EP634.FanIdentities
import EP634.FanReduction

/-! An explicit quadratic pool of ordered pairs before the placement test. -/
noncomputable section
open scoped Classical
namespace EP634.Fan
open Code Structure Heron Polynomial RootList

theorem short_index_bound (n : ℕ) :
    Fintype.card (Kind × ↥(smallRows n)) ≤ 168*(n+1)^2 := by
  have hk : Fintype.card Kind = 14 := by decide +kernel
  rw [Fintype.card_prod,Fintype.card_coe,hk]
  exact (Nat.mul_le_mul_left _ (smallRows_bound n)).trans (le_of_eq (by ring))

theorem short_seeds_bound (n : ℕ) : (shortSeeds n).card ≤ 1008*(n+1)^2 := by
  calc
    _ ≤ ∑ i : Kind × ↥(smallRows n),
        (((gate n i.1 (fun j => (i.2.val j).val)).aroots ℝ).toFinset.image (seed i.1)).card :=
      Finset.card_biUnion_le
    _ ≤ ∑ _i : Kind × ↥(smallRows n), 6 := Finset.sum_le_sum fun i _ =>
      Finset.card_image_le.trans ((Multiset.toFinset_card_le _).trans
        ((card_roots' _).trans (natDegree_map_le.trans (gate_degree _ _ _))))
    _ = Fintype.card (Kind × ↥(smallRows n)) * 6 := by simp
    _ ≤ _ := (Nat.mul_le_mul_right 6 (short_index_bound n)).trans (by exact le_of_eq (by ring))

def shortPool (n : ℕ) : Finset (Shape × Shape) :=
  ((shortSeeds n ×ˢ Finset.univ) ×ˢ Finset.univ).image (RootList.make n)

theorem shortPool_bound (n : ℕ) : (shortPool n).card ≤ 36288*(n+1)^2 := by
  have ho : Fintype.card Order = 6 := by
    rw [Fintype.card_perm,Fintype.card_fin]
    rfl
  refine Finset.card_image_le.trans ?_
  rw [Finset.card_product,Finset.card_product,Finset.card_univ,ho]
  exact (Nat.mul_le_mul_right 6 (Nat.mul_le_mul_right 6 (short_seeds_bound n))).trans
    (le_of_eq (by ring))

theorem short_sub (n : ℕ) : sixPairs n ⊆ shortPool n :=
  small_pairs (fun h i j hij => size_pair h i j hij)

def anglePool (n : ℕ) := ratPool n ∪ shortPool n

theorem angle_sub (n : ℕ) : residual n ⊆ anglePool n :=
  Finset.union_subset_union (rat_sub n) (short_sub n)

theorem angle_bound (n : ℕ) : (anglePool n).card ≤ 1674992 + 36288*(n+1)^2 :=
  (Finset.card_union_le _ _).trans (Nat.add_le_add (ratPool_bound _) (shortPool_bound _))

end EP634.Fan
end
