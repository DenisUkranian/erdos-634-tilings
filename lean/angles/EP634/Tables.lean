import EP634.Simplex
import EP634.HeronBase

namespace EP634.Four
abbrev Mat := Fin 3 → Fin 3 → ℤ
end EP634.Four

/-! Boundary tables with positive rows and a budget of n+2 boundary sides. -/
namespace EP634.Structure
open Four
variable {n : ℕ}

abbrev Table (n : ℕ) := Fin 3 → Fin 3 → Fin (n+1)

def liftTable (A : Table n) : Mat := fun i j => ((A i j).val : ℤ)

def eligible (n : ℕ) (A : Table n) : Prop :=
  (∀ i, 0 < ∑ j, (A i j).val) ∧ (∀ i, ∑ j, (A i j).val ≤ n) ∧
  (∀ j, ∑ i, (A i j).val ≤ n) ∧ (∑ i, ∑ j, (A i j).val ≤ n+2)

instance (n : ℕ) (A : Table n) : Decidable (eligible n A) := by
  unfold eligible; infer_instance

def tables (n : ℕ) : Finset (Table n) := Finset.univ.filter (eligible n)
def matrices (n : ℕ) : Finset Mat := (tables n).image liftTable

theorem table_mem {B : Fin 3 → Fin 3 → ℕ} (h₁ : ∀ i, ∑ j, B i j ≤ n)
    (h₂ : ∀ j, ∑ i, B i j ≤ n) (h₃ : ∑ i, ∑ j, B i j ≤ n+2)
    (h₄ : ∀ i, 0 < ∑ j, B i j) :
    (fun i j => (B i j : ℤ)) ∈ matrices n := by
  have h (i j) : B i j ≤ n :=
    (Finset.single_le_sum (f:= B i) (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)).trans (h₁ i)
  let A : Table n := fun i j => ⟨B i j,Nat.lt_succ_of_le (h i j)⟩
  exact Finset.mem_image.mpr ⟨A,Finset.mem_filter.mpr
    ⟨Finset.mem_univ _,h₄,h₁,h₂,h₃⟩,rfl⟩

end EP634.Structure
