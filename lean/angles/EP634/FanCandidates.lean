import EP634.FanSeeds
import EP634.FanRecover
import EP634.FanIdentities

/-!
# Construct both shapes from a root of a sextic

No search over the other two target sides is needed. The cosine rule
recovers the tile angles. The angle table then gives the target angles,
and the prescribed area recovers the target lengths.
-/
noncomputable section
open scoped Classical
namespace EP634.Fan
open Heron Code Structure RootList

private theorem recover_target {n : ℕ} {x b a y : Shape} (h : ValidShape n x b)
    (k : Kind) (e f : Equiv.Perm (Fin 3))
    (ha : ∀ i, 0 < a i) (has : ∑ i, a i = Real.pi)
    (hxsin : ∃ s : ℝ, 0 < s ∧ ∀ i, x i = s * Real.sin (a i))
    (hbsin : ∃ s : ℝ, 0 < s ∧ ∀ i, b i = s * Real.sin (y i))
    (ht : ∀ i, y (f i) = target k (a (e 0)) (a (e 1)) (a (e 2)) i) :
    make n (((k,x ∘ e),e),f) = (x,b) := by
  obtain ⟨r,hr,hx⟩ := hxsin
  rw [← Equiv.sum_comp e a,Fin.sum_univ_three] at has
  have h0 := recover_angle (ha (e 0)) (ha (e 1)) (ha (e 2)) has hr
    (hx (e 0)) (hx (e 1)) (hx (e 2))
  have h1 := recover_angle (ha (e 1)) (ha (e 2)) (ha (e 0)) (by linarith only [has]) hr
    (hx (e 1)) (hx (e 2)) (hx (e 0))
  have h2 := recover_angle (ha (e 2)) (ha (e 0)) (ha (e 1)) (by linarith only [has]) hr
    (hx (e 2)) (hx (e 0)) (hx (e 1))
  have hty : targetAngles (k,x ∘ e) ∘ f.symm = y := by
    funext i
    simp only [Function.comp_apply,targetAngles,angle,← h0,← h1,← h2,← ht,f.apply_symm_apply]
  have hn : 0 < Real.sqrt n := by have := h.1; positivity
  have hh : H b = 16 * (Real.sqrt n)^4 := by
    rw [show (Real.sqrt n)^4 = ((Real.sqrt n)^2)^2 by ring,Real.sq_sqrt (by positivity)]
    exact (constraint h).2.1
  refine Prod.ext ?_ ?_
  · funext i
    change x (e (e.symm i)) = x i
    rw [e.apply_symm_apply]
  · change (fun i => Real.sqrt n * rescale
      (fun j => Real.sin ((targetAngles (k,x ∘ e) ∘ f.symm) j)) i) = b
    rw [hty]
    exact RationalList.scale hn hh hbsin

theorem six_mem {n : ℕ} {x b : Structure.Shape} (h : Code.ValidShape n x b)
    (k : Kind) (h2 : k = .fold → ¬∃ l : ℕ,n=2*l^2)
    (m : Fin 3 → ℕ) (hm : ∑ j, m j ≤ n) (e : Equiv.Perm (Fin 3))
    (t r : ℝ) (hr : 0 < r) (hx : ∀ j, x (e j) = r * model (family k) t j)
    (hz : Polynomial.aeval t (gate n k m) = (0:ℝ))
    (f : Equiv.Perm (Fin 3)) (a y : Structure.Shape) (ha : ∀ i, 0 < a i)
    (has : ∑ i, a i = Real.pi)
    (hxsin : ∃ s : ℝ, 0 < s ∧ ∀ i, x i = s * Real.sin (a i))
    (hbsin : ∃ s : ℝ, 0 < s ∧ ∀ i, b i = s * Real.sin (y i))
    (ht : ∀ i, y (f i) = target k (a (e 0)) (a (e 1)) (a (e 2)) i) :
    (x,b) ∈ sixPairs n := by
  have hs := seeds_mem h k m hm e t r hr hx (gate_ne_of h.1 k m h2) hz
  refine Finset.mem_filter.mpr ⟨Finset.mem_image.mpr
    ⟨(((k,x ∘ e),e),f),?_,recover_target h k e f ha has hxsin hbsin ht⟩,
      (fixed_shapes n x b).mp h⟩
  exact Finset.mem_product.mpr ⟨Finset.mem_product.mpr ⟨hs,Finset.mem_univ _⟩,
    Finset.mem_univ _⟩

theorem tagged_bound (n : ℕ) :
    (RootList.seeds n).card ≤ (14*6)*(n+3).choose 3 :=
  seeds_bound (fun i => gate_degree n i.1 (fun j => (i.2.val j).val))

private theorem order_card : Fintype.card Order = 6 := by
  rw [Fintype.card_perm,Fintype.card_fin]
  rfl

theorem six_tiles_bound (n : ℕ) :
    ((sixPairs n).image Prod.fst).card ≤ (14*6*6)*(n+3).choose 3 := by
  refine (Finset.card_le_card (six_tiles_sub n)).trans (Finset.card_image_le.trans ?_)
  rw [Finset.card_product,Finset.card_univ,order_card]
  exact (Nat.mul_le_mul_right 6 (tagged_bound n)).trans (by exact le_of_eq (by ring))

theorem six_bound (n : ℕ) :
    (sixPairs n).card ≤ (14*6*6*6)*(n+3).choose 3 := by
  refine (Finset.card_filter_le _ _).trans (Finset.card_image_le.trans ?_)
  rw [Finset.card_product,Finset.card_product,Finset.card_univ,order_card]
  refine (Nat.mul_le_mul_right 6 (Nat.mul_le_mul_right 6 (tagged_bound n))).trans ?_
  exact le_of_eq (by ring)

end EP634.Fan
end
