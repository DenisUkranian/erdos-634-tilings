import EP634.UniformPencil

/-!
# A direction chosen by finite integer arithmetic

Only a finite matrix set and the tile count enter this search. Its
correctness for nontrivial defects follows from uniform interpolation.
-/
namespace EP634.Heron

variable (n : ℕ) (S : Finset (Fin 3 → Fin 3 → ℤ))

namespace Search

def heron (x : Fin 3 → ℤ) : ℤ :=
  (x 0 + x 1 + x 2) * (-x 0 + x 1 + x 2) * (x 0 - x 1 + x 2) * (x 0 + x 1 - x 2)

def residual (M : Fin 3 → Fin 3 → ℤ) (t s : ℕ) : ℤ :=
  let x : Fin 3 → ℤ := ![-1,(t:ℤ),(s:ℤ)]
  heron (fun i => ∑ j, M i j * x j) - (n:ℤ)^2 * heron x

def accepts (p : ℕ × ℕ) : Bool := decide (∀ M ∈ S, residual n M p.1 p.2 ≠ 0)

def candidates : List (ℕ × ℕ) :=
  let a := List.range' 1 (4*S.card+1)
  a ×ˢ a

theorem mem_candidates (t s : ℕ) : (t,s) ∈ candidates S ↔
    1 ≤ t ∧ t ≤ 4*S.card+1 ∧ 1 ≤ s ∧ s ≤ 4*S.card+1 := by
  simp only [candidates,List.mem_product,List.mem_range',one_mul]
  constructor
  · rintro ⟨⟨i,hi,hi'⟩,⟨j,hj,hj'⟩⟩
    omega
  · rintro ⟨ht,ht',hs,hs'⟩
    exact ⟨⟨t-1,by omega,by omega⟩,⟨s-1,by omega,by omega⟩⟩

theorem cast_residual (M : Fin 3 → Fin 3 → ℤ) (t s : ℕ) :
    (residual n M t s : ℝ) = defect n M ![-1,(t:ℝ),(s:ℝ)] := by
  simp [defect,H,act,residual,heron,Fin.sum_univ_three]

theorem accepts_iff (t s : ℕ) : accepts n S (t,s) = true ↔
    ∀ M ∈ S, defect n M ![-1,(t:ℝ),(s:ℝ)] ≠ 0 := by
  simp only [accepts,decide_eq_true_eq,← cast_residual,ne_eq,Int.cast_eq_zero]

end Search
open Search

def direction : ℕ × ℕ := ((candidates S).find? (accepts n S)).getD (0,0)

theorem direction_spec (h : ∀ M ∈ S, ∃ x, defect n M x ≠ 0) :
    let t := (direction n S).1
    let s := (direction n S).2
    1 ≤ t ∧ t ≤ 4*S.card+1 ∧ 1 ≤ s ∧ s ≤ 4*S.card+1 ∧
      ∀ M ∈ S, defect n M ![-1,(t:ℝ),(s:ℝ)] ≠ 0 := by
  unfold direction
  cases hf : (candidates S).find? (accepts n S) with
  | none =>
    obtain ⟨t,s,ht,ht',hs,hs',hd⟩ := uniform_direction n S h
    exact (List.find?_eq_none.mp hf (t,s) ((mem_candidates S t s).mpr ⟨ht,ht',hs,hs'⟩)
      ((accepts_iff n S t s).mpr hd)).elim
  | some p =>
    obtain ⟨t,s⟩ := p
    obtain ⟨ht,ht',hs,hs'⟩ := (mem_candidates S t s).mp (List.mem_of_find?_eq_some hf)
    exact ⟨ht,ht',hs,hs',(accepts_iff n S t s).mp (List.find?_some hf)⟩

theorem search_pencil (h : ∀ M ∈ S, ∃ x, defect n M x ≠ 0) :
    let t := (direction n S).1
    let s := (direction n S).2
    1 ≤ t ∧ t ≤ 4*S.card+1 ∧ 1 ≤ s ∧ s ≤ 4*S.card+1 ∧
      ∀ M ∈ S, ∀ u : ℝ, ∃ f : Finset ℝ, f.card ≤ 4 ∧
        ∀ v : ℝ, defect n M ![-v, 1 + (t:ℝ)*v, u + (s:ℝ)*v] = 0 ↔ v ∈ f := by
  obtain ⟨ht,ht',hs,hs',hdir⟩ := direction_spec n S h
  exact ⟨ht,ht',hs,hs',fun M hM => fiber n M _ _ (hdir M hM)⟩

end EP634.Heron
