import EP634.PencilSearch

/-!
# Exact finite filter for nontrivial Heron curves

Twenty-five integer evaluations per matrix suffice even when the tile
count is a square. No identity test over the real numbers is needed.
-/
namespace EP634.Heron
open Search

variable (n : ℕ) (S : Finset (Fin 3 → Fin 3 → ℤ))

def nontrivialDefect (M : Fin 3 → Fin 3 → ℤ) : Bool :=
  ((List.range' 1 5) ×ˢ (List.range' 1 5)).any
    (fun p => decide (residual n M p.1 p.2 ≠ 0))

theorem nontrivialDefect_iff (M : Fin 3 → Fin 3 → ℤ) :
    nontrivialDefect n M = true ↔ ∃ x, defect n M x ≠ 0 := by
  rw [nontrivialDefect,List.any_eq_true]
  constructor
  · rintro ⟨⟨t,s⟩,_,hd⟩
    refine ⟨![-1,(t:ℝ),(s:ℝ)],?_⟩
    rw [← cast_residual]
    exact Int.cast_ne_zero.mpr (of_decide_eq_true hd)
  · intro h
    obtain ⟨t,s,ht,ht',hs,hs',hd⟩ := choose_direction n M h
    refine ⟨(t,s),?_,?_⟩
    · simp only [List.mem_product,List.mem_range',one_mul]
      exact ⟨⟨t-1,by omega,by omega⟩,⟨s-1,by omega,by omega⟩⟩
    · rw [← cast_residual] at hd
      exact decide_eq_true (Int.cast_ne_zero.mp hd)

def proper : Finset (Fin 3 → Fin 3 → ℤ) := S.filter (fun M => nontrivialDefect n M)

theorem mem_proper (M : Fin 3 → Fin 3 → ℤ) :
    M ∈ proper n S ↔ M ∈ S ∧ ∃ x, defect n M x ≠ 0 := by
  simp only [proper,Finset.mem_filter,nontrivialDefect_iff]

theorem proper_subset : proper n S ⊆ S := Finset.filter_subset _ _

theorem proper_nonzero : ∀ M ∈ proper n S, ∃ x, defect n M x ≠ 0 :=
  fun M hM => ((mem_proper n S M).mp hM).2

end EP634.Heron
