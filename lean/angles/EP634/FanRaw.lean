import EP634.FanQuadratic

/-! Keeping only one labelling per short seed removes the two factors
of six. Relabelling the target does not change Heron's normalization. -/
noncomputable section
open scoped Classical
namespace EP634.Fan
open Structure RootList

def plainShort (n : ℕ) : Finset (Shape × Shape) :=
  (shortSeeds n).image fun s =>
    RootList.make n ((s,Equiv.refl _),Equiv.refl _)

theorem plainShort_le (n : ℕ) :
    (plainShort n).card ≤ 1008*(n+1)^2 :=
  Finset.card_image_le.trans (short_seeds_bound n)

theorem plainShort_sub (n : ℕ) (x b : Shape) (h : (x,b) ∈ shortPool n) :
    ∃ z ∈ plainShort n, ∃ e f : Equiv.Perm (Fin 3), x = z.1 ∘ e ∧ b = z.2 ∘ f := by
  obtain ⟨⟨⟨s,e⟩,f⟩,hm,hxy⟩ := Finset.mem_image.mp h
  have hs : s ∈ shortSeeds n := (Finset.mem_product.mp (Finset.mem_product.mp hm).1).1
  refine ⟨RootList.make n ((s,Equiv.refl _),Equiv.refl _),
    Finset.mem_image.mpr ⟨s,hs,rfl⟩,e.symm,f.symm,(congrArg Prod.fst hxy).symm,?_⟩
  let y : Shape := fun i => Real.sin (targetAngles s i)
  apply (congrArg Prod.snd hxy).symm.trans
  funext i
  change Real.sqrt n * rescale (y ∘ f.symm) i =
    Real.sqrt n * rescale y (f.symm i)
  simp only [rescale,Relabel.perm_H,Function.comp_apply]

end EP634.Fan
end
