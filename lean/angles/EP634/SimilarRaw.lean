import EP634.SimilarQuadratic

/-! A single seed suffices for all independent relabellings of a similar pair. -/
noncomputable section
open scoped Classical
namespace EP634.Structure.Rep
open Heron Code

def plain {n : ℕ} (v : Short.Params n) : Shape × Shape :=
  let y := rescale (Short.sides v)
  (y,fun j => Real.sqrt n * y j)

def plainPool (n : ℕ) : Finset (Shape × Shape) :=
  Finset.univ.image (plain (n:=n))

theorem plain_le (n : ℕ) : (plainPool n).card ≤ 17*(n+1)^2 := by
  refine Finset.card_image_le.trans ?_
  rw [Finset.card_univ]
  exact Short.card_params n

theorem plain_sub (n : ℕ) (x b : Shape) (h : (x,b) ∈ pool n) :
    ∃ z ∈ plainPool n, ∃ e f : Equiv.Perm (Fin 3), x = z.1 ∘ e ∧ b = z.2 ∘ f := by
  obtain ⟨⟨g,e,v⟩,_,hz⟩ := Finset.mem_image.mp h
  simp only [Short.pair,Prod.mk.injEq] at hz
  obtain ⟨rfl,rfl⟩ := hz
  refine ⟨plain v,Finset.mem_image.mpr ⟨v,Finset.mem_univ _,rfl⟩,
    e.symm,g.trans e.symm,?_,?_⟩
  · funext i
    simp only [plain,rescale,Function.comp_apply,Relabel.perm_H]
  · funext i
    simp only [plain,rescale,Function.comp_apply,Relabel.perm_H,Equiv.trans_apply]

end EP634.Structure.Rep
end
