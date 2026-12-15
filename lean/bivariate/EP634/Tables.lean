import EP634.Exact
import EP634.FourBase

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

theorem entries {M : Mat} (h : M ∈ matrices n) (i j : Fin 3) :
    0 ≤ M i j ∧ M i j ≤ n := by
  obtain ⟨A,_,rfl⟩ := Finset.mem_image.mp h
  exact ⟨Int.natCast_nonneg _,Int.ofNat_le.mpr (Nat.le_of_lt_succ (A i j).isLt)⟩

theorem magnitude {M : Mat} (h : M ∈ matrices n) (i j : Fin 3) :
    |M i j| ≤ 3 * (n : ℤ) := by
  obtain ⟨h₀,h₁⟩ := entries h i j
  rw [abs_of_nonneg h₀]
  omega

theorem tables_card (n : ℕ) : (tables n).card ≤ (n+11).choose 9 := by
  let f (A : Table n) : (Fin 3 × Fin 3) →₀ ℕ :=
    Finsupp.equivFunOnFinite.symm (fun i => (A i.1 i.2).val)
  have hf : Function.Injective f := by
    intro a b h
    have h' := Finsupp.equivFunOnFinite.symm.injective h
    exact funext fun i => funext fun j => Fin.ext (congrFun h' (i,j))
  have hh := Box.simplex_count ((tables n).image f) (n+2) (by
    intro e he
    obtain ⟨A,hA,rfl⟩ := Finset.mem_image.mp he
    have h := (Finset.mem_filter.mp hA).2.2.2.2
    rw [Fintype.sum_prod_type]
    exact h)
  rw [Finset.card_image_of_injective _ hf,Fintype.card_prod,Fintype.card_fin,
    show 3*3=9 by rfl,show 9+(n+2)=n+11 by omega] at hh
  exact hh

theorem card_bound (n : ℕ) : (matrices n).card ≤ (n+11).choose 9 :=
  Finset.card_image_le.trans (tables_card n)

theorem card_cube (n : ℕ) : (matrices n).card ≤ (n+1)^9 := by
  have h : Fintype.card (Table n) = (n+1)^9 := by
    simp only [Table,Fintype.card_fun,Fintype.card_fin,← pow_mul]
  exact Finset.card_image_le.trans ((Finset.card_le_univ _).trans h.le)

end EP634.Structure
