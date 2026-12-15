import EP634.Tables
import EP634.BoundaryMatrix
import EP634.FixedShapes
import EP634.HeronSimilarity
import EP634.PencilFilter

/-! From any normalized dissection to an explicit boundary table. -/
noncomputable section
namespace EP634.Structure
open Code Heron Plane
abbrev Shape := Fin 3 → ℝ
variable {n : ℕ} {x b : Shape}

theorem constraint (h : ValidShape n x b) :
    H x = 16 ∧ H b = 16*(n:ℝ)^2 ∧
    ∃ M ∈ matrices n, b = act M x ∧ defect n M x = 0 := by
  obtain ⟨hn,hx,hb,T,ts,F,ha,hy,hd,hu,hcov,hc,ht⟩ := h
  have hT : T.Pos := by unfold Triangle.Pos; rw [hd]; exact_mod_cast hn
  have ho (j) : (ts j).Pos := by unfold Triangle.Pos; rw [hu]; exact one_pos
  have hm := (covers_iff_matched hT ho).mp hcov
  obtain ⟨A,h₁,h₂,h₃,h₄,hA⟩ := boundary_sharp T ts _ F hc hT ho hm
  let M : Four.Mat := fun i j => A i j
  have hM : ∀ i, ∑ j, (M i j : ℝ) * Real.sqrt (sqSides x j) =
      Real.sqrt (six T (sqSides x) (Fin.natAdd 3 i)) := by simpa [M] using hA
  have he : (fun i => Real.sqrt (2 * sqSides x i)) = x := by
    ext i
    rw [sqSides,show 2 * (x i ^ 2 / 2) = x i ^ 2 by ring,Real.sqrt_sq (hx i).le]
  have hb' : b = act M x := by
    have he' := Lengths.scaled_matrix hM
    dsimp only at he'
    rw [he] at he'
    funext i
    rw [he',← ht,Real.sqrt_sq (hb i).le]
  have hl := shape_lengths T ts _ F hn ha hy hd hu hc M hM
  dsimp only at hl
  rw [he] at hl
  rw [hb']
  exact ⟨hl.2.1,hl.2.2.1,M,table_mem h₁ h₂ h₃ h₄,rfl,by
    rw [defect,hl.2.1,hl.2.2.1]; ring⟩

def standard (n : ℕ) (x b : Shape) : Prop :=
  ∃ (k : ℕ) (e : Equiv.Perm (Fin 3)), n = k^2 ∧ ∀ i, b i = (k:ℝ)*x (e i)

def curves (n : ℕ) : Finset Four.Mat := proper n (matrices n)

theorem dichotomy (h : ValidShape n x b) : standard n x b ∨
    ∃ M ∈ curves n, b = act M x ∧ defect n M x = 0 := by
  obtain ⟨_,_,M,hM,hb,hx⟩ := constraint h
  by_cases he : ∃ y, defect n M y ≠ 0
  · exact Or.inr ⟨M,(mem_proper _ _ _).mpr ⟨hM,he⟩,hb,hx⟩
  push_neg at he
  have hi : ∀ y, H (act M y) = (n:ℝ)^2*H y := fun y => sub_eq_zero.mp (he y)
  obtain ⟨k,e,hn,hh⟩ := identity_similarity M h.1 hi h.2.1 (hb ▸ h.2.2.1)
  exact Or.inl ⟨k,e,hn,by rw [hb]; exact hh x⟩

theorem all_proper (hn : 0 < n) (hns : ¬ ∃ k : ℕ, n = k^2) : curves n = matrices n := by
  apply Finset.Subset.antisymm (proper_subset _ _)
  intro M hM
  apply (mem_proper _ _ _).mpr
  refine ⟨hM,?_⟩
  by_contra! he
  exact hns (identity_square M hn (fun y => sub_eq_zero.mp (he y)))

theorem curves_bound (n : ℕ) : (curves n).card ≤ (n+11).choose 9 :=
  (Finset.card_le_card (proper_subset _ _)).trans (card_bound n)
end EP634.Structure
end
