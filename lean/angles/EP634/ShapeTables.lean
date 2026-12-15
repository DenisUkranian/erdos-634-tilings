import EP634.Tables
import EP634.BoundaryMatrix
import EP634.FixedShapes

namespace EP634.Heron
variable (n : ℕ) (M : Fin 3 → Fin 3 → ℤ)

noncomputable def defect (x : Fin 3 → ℝ) : ℝ := H (act M x) - (n:ℝ)^2 * H x
end EP634.Heron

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

end EP634.Structure
end
