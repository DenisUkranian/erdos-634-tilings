import EP634.Classification
import EP634.SumSquares
import EP634.ThreeSix

namespace EP634
open Plane

def generator (d : ℕ) := testPrimitive classify d
def seeds : Set ℕ := {d | generator d = true}

theorem seeds_eq : seeds = primitiveSet :=
  Set.ext fun d => testPrimitive_iff classify classify_iff d

theorem quadratic (n : ℕ) :
    Tileable n ↔ ∃ d : ℕ, generator d = true ∧ ∃ k : ℕ, 0 < k ∧ n = d*k^2 := by
  change Tileable n ↔ ∃ d ∈ seeds, ∃ k : ℕ, 0 < k ∧ n = d*k^2
  rw [seeds_eq]
  exact primitive_generates n

theorem least_seeds {A : Set ℕ} (h : Generates A) : seeds ⊆ A :=
  seeds_eq.symm ▸ primitive_least h

theorem infinite_seeds : Set.Infinite seeds := seeds_eq.symm ▸ primitive_infinite

def easy (n : ℕ) : Bool :=
  decide (0 < n ∧ ((∃ a ≤ n, ∃ b ≤ n, n = a^2 + b^2) ∨
    (∃ k ≤ n, n = 3*k^2 ∨ n = 6*k^2)))

theorem easy_sound {n : ℕ} (h : easy n = true) : Tileable n := by
  rw [easy,decide_eq_true_eq] at h
  rcases h with ⟨hn,⟨a,_,b,_,rfl⟩|⟨k,_,h⟩⟩
  · exact tileable_sq_add_sq hn
  · have hk : 0 < k := Nat.pos_of_ne_zero (by rintro rfl; simp at h; omega)
    rcases h with rfl | rfl
    · exact tileable_three_square hk
    · exact tileable_six_square hk

def check (n : ℕ) : Bool := easy n || classify n

theorem check_iff (n : ℕ) : check n = true ↔ Tileable n := by
  rw [check,Bool.or_eq_true,classify_iff]
  exact ⟨fun h => h.elim easy_sound id, Or.inr⟩
end EP634
