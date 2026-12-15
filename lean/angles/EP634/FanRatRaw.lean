import EP634.FanRational
import EP634.SquarePermute

/-! Canonical representatives of the bounded-denominator angle pairs.
Sorting the two triples independently amounts to counting partitions of
the common denominator into three positive parts. -/
noncomputable section
open scoped Classical
namespace EP634.Fan
open Structure RationalList

namespace RationalList

def sortedNums (d : ℕ) : Finset Triple :=
  (numerators d).filter (fun z => (z 0).val ≤ (z 1).val ∧ (z 1).val ≤ (z 2).val)

def sortedPairs (n d : ℕ) : Finset (Shape × Shape) :=
  (sortedNums d ×ˢ sortedNums d).image (make n d)

private def partCount (d : ℕ) : ℕ :=
  ∑ i ∈ Finset.Icc 1 (d / 3), ((d-i)/2+1-i)

private theorem sortedSpec {z : Triple} {d : ℕ} (hz : z ∈ sortedNums d) :
    0 < (z 0).val ∧ (z 0).val ≤ (z 1).val ∧ (z 1).val ≤ (z 2).val ∧
      (z 0).val + (z 1).val + (z 2).val = d := by
  unfold sortedNums numerators at hz
  obtain ⟨hz',h₁,h₂⟩ := Finset.mem_filter.mp hz
  obtain ⟨_,hp,hs⟩ := Finset.mem_filter.mp hz'
  rw [Fin.sum_univ_three] at hs
  exact ⟨hp 0,h₁,h₂,hs⟩

private theorem sortedCount (d : ℕ) : (sortedNums d).card ≤ partCount d := by
  let T : Finset (Σ _ : ℕ, ℕ) :=
    (Finset.Icc 1 (d/3)).sigma fun i => Finset.Icc i ((d-i)/2)
  have hc : T.card = partCount d := by
    simp only [T,Finset.card_sigma,Nat.card_Icc,partCount]
  rw [← hc]
  apply Finset.card_le_card_of_injOn (fun z => ⟨(z 0).val,(z 1).val⟩)
  · intro z hz
    obtain ⟨h₀,h₁,h₂,hs⟩ := sortedSpec hz
    simp only [T,Finset.mem_sigma,Finset.mem_Icc]
    omega
  · intro z hz w hw he
    have h₀ : (z 0).val = (w 0).val := congrArg Sigma.fst he
    have h₁ : (z 1).val = (w 1).val := congrArg (fun p : Σ _ : ℕ, ℕ => p.2) he
    have hz' := (sortedSpec hz).2.2.2
    have hw' := (sortedSpec hw).2.2.2
    funext i
    apply Fin.ext
    fin_cases i
    · exact h₀
    · exact h₁
    · change (z 2).val = (w 2).val
      omega

private theorem sortedPairsCount (n d : ℕ) :
    (sortedPairs n d).card ≤ (partCount d)^2 := by
  refine Finset.card_image_le.trans ?_
  rw [Finset.card_product,pow_two]
  exact Nat.mul_le_mul (sortedCount d) (sortedCount d)

set_option maxRecDepth 4000 in
set_option maxHeartbeats 1400000 in
private theorem sortedTotal :
    ∑ k ∈ Finset.range 31, (partCount (k+3))^2 = 58387 := by
  decide +kernel

private theorem orderNums (z : Triple) :
    ∃ e : Equiv.Perm (Fin 3), (z (e 0)).val ≤ (z (e 1)).val ∧
      (z (e 1)).val ≤ (z (e 2)).val := by
  let d (i) := (z i).val
  have h : (d 0 ≤ d 1 ∧ d 1 ≤ d 2) ∨ (d 0 ≤ d 2 ∧ d 2 ≤ d 1) ∨
      (d 2 ≤ d 1 ∧ d 1 ≤ d 0) ∨ (d 1 ≤ d 0 ∧ d 0 ≤ d 2) ∨
      (d 1 ≤ d 2 ∧ d 2 ≤ d 0) ∨ (d 2 ≤ d 0 ∧ d 0 ≤ d 1) := by omega
  rcases h with h|h|h|h|h|h
  · exact ⟨Equiv.refl _,h⟩
  · exact ⟨Equiv.swap 1 2,h⟩
  · exact ⟨Equiv.swap 0 2,h⟩
  · exact ⟨Equiv.swap 0 1,h⟩
  · exact ⟨(Equiv.swap 0 2).trans (Equiv.swap 1 2),h⟩
  · exact ⟨(Equiv.swap 0 2).trans (Equiv.swap 0 1),h⟩

private theorem sortSides {z : Triple} {d : ℕ} (hz : z ∈ numerators d) :
    ∃ u ∈ sortedNums d, ∃ e : Equiv.Perm (Fin 3), sides d z = sides d u ∘ e := by
  obtain ⟨e,h₁,h₂⟩ := orderNums z
  have hm : z ∘ e ∈ numerators d := by
    unfold numerators at hz ⊢
    obtain ⟨_,hp,hs⟩ := Finset.mem_filter.mp hz
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,fun i => hp (e i),
      (Equiv.sum_comp e (fun j => (z j).val)).trans hs⟩
  refine ⟨z ∘ e,Finset.mem_filter.mpr ⟨hm,h₁,h₂⟩,e.symm,?_⟩
  let s : Shape := fun i => Real.sin (read d z i)
  change rescale s = rescale (s ∘ e) ∘ e.symm
  funext i
  simp only [Function.comp_apply,rescale,Relabel.perm_H,Equiv.apply_symm_apply]

end RationalList

def plainRat (n : ℕ) : Finset (Shape × Shape) :=
  (Finset.range 31).biUnion fun k => sortedPairs n (k+3)

theorem plainRat_le (n : ℕ) : (plainRat n).card ≤ 58387 := by
  refine Finset.card_biUnion_le.trans ?_
  rw [← sortedTotal]
  exact Finset.sum_le_sum fun k _ => sortedPairsCount n (k+3)

theorem plainRat_sub (n : ℕ) (x b : Shape) (h : (x,b) ∈ ratPool n) :
    ∃ z ∈ plainRat n, ∃ e f : Equiv.Perm (Fin 3), x = z.1 ∘ e ∧ b = z.2 ∘ f := by
  have hd : ratPool n = (Finset.range 31).biUnion (fun k => pairs n (k+3)) := by
    unfold ratPool
    with_unfolding_all rfl
  rw [hd] at h
  obtain ⟨k,hk,hp⟩ := Finset.mem_biUnion.mp h
  obtain ⟨⟨u,v⟩,huv,he⟩ := Finset.mem_image.mp hp
  obtain ⟨hu,hv⟩ := Finset.mem_product.mp huv
  obtain ⟨u',hu',e,hx⟩ := sortSides hu
  obtain ⟨v',hv',f,hb⟩ := sortSides hv
  refine ⟨make n (k+3) (u',v'),Finset.mem_biUnion.mpr ⟨k,hk,
    Finset.mem_image.mpr ⟨(u',v'),Finset.mem_product.mpr ⟨hu',hv'⟩,rfl⟩⟩,e,f,?_⟩
  simp only [make,Prod.mk.injEq] at he
  rw [← he.1,← he.2,hx,hb]
  exact ⟨rfl,rfl⟩

end EP634.Fan
end
