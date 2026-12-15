import EP634.HeronPencil

/-!
# A common pencil for a finite set of nontrivial defects

At most four values per matrix are lost at each interpolation step.
The resulting direction works simultaneously for every matrix in the
list and every value of the remaining real parameter.
-/
noncomputable section
namespace EP634.Heron
open Polynomial

variable (n : ℕ) (S : Finset (Fin 3 → Fin 3 → ℤ))

private theorem avoid (a b : (Fin 3 → Fin 3 → ℤ) → Fin 3 → ℝ)
    (h : ∀ M ∈ S, ∃ v : ℝ, defect n M (fun i => a M i + b M i * v) ≠ 0) :
    ∃ k : ℕ, 1 ≤ k ∧ k ≤ 4*S.card+1 ∧
      ∀ M ∈ S, defect n M (fun i => a M i + b M i * k) ≠ 0 := by
  let P := fun M => restriction n M (a M) (b M)
  let p := ∏ M ∈ S, P M
  have hp : p ≠ 0 := by
    apply Finset.prod_ne_zero_iff.mpr
    intro M hM hz
    obtain ⟨v,hv⟩ := h M hM
    exact hv (by rw [← (restriction_spec n M (a M) (b M)).2.2 v,
      show restriction n M (a M) (b M) = 0 from hz,eval_zero])
  have hd : p.natDegree ≤ 4*S.card := by
    refine (natDegree_prod_le S P).trans ?_
    calc
      _ ≤ ∑ _M ∈ S, 4 := Finset.sum_le_sum fun M _ => (restriction_spec n M (a M) (b M)).1
      _ = _ := by simp [Nat.mul_comm]
  have hi : Function.Injective (fun i : Fin (4*S.card+1) => ((i.val+1 : ℕ) : ℝ)) := by
    intro i j hij
    exact Fin.ext (Nat.succ.inj (Nat.cast_injective hij))
  by_contra! hh
  refine hp (eq_zero_of_natDegree_lt_card_of_eval_eq_zero p hi ?_ ?_)
  · intro i
    obtain ⟨M,hM,hz⟩ := hh (i.val+1) (by omega) (by omega)
    unfold p
    rw [eval_prod]
    refine Finset.prod_eq_zero hM ?_
    exact ((restriction_spec n M (a M) (b M)).2.2 _).trans hz
  · rw [Fintype.card_fin]
    exact Nat.lt_succ_of_le hd

theorem uniform_direction (h : ∀ M ∈ S, ∃ x, defect n M x ≠ 0) :
    ∃ t s : ℕ, 1 ≤ t ∧ t ≤ 4*S.card+1 ∧ 1 ≤ s ∧ s ≤ 4*S.card+1 ∧
      ∀ M ∈ S, defect n M ![-1,(t:ℝ),(s:ℝ)] ≠ 0 := by
  have fibers : ∀ M ∈ S, ∃ y : ℝ, ∃ x : ℝ, defect n M ![-1,x,y] ≠ 0 := by
    intro M hM
    obtain ⟨t,s,_,_,_,_,hd⟩ := choose_direction n M (h M hM)
    exact ⟨s,t,hd⟩
  choose! y hy using fibers
  let a := fun M => ![-1,0,y M]
  let b := fun _ : Fin 3 → Fin 3 → ℤ => (![0,1,0] : Fin 3 → ℝ)
  have hfirst (M : Fin 3 → Fin 3 → ℤ) (v : ℝ) :
      (fun i => a M i + b M i * v) = ![-1,v,y M] := by
    ext i
    fin_cases i <;> simp [a,b]
  obtain ⟨t,ht,ht',h1⟩ := avoid n S a b (by simpa only [hfirst] using hy)
  let c := fun _ : Fin 3 → Fin 3 → ℤ => ![-1,(t:ℝ),0]
  let d := fun _ : Fin 3 → Fin 3 → ℤ => (![0,0,1] : Fin 3 → ℝ)
  have hsecond (M : Fin 3 → Fin 3 → ℤ) (v : ℝ) :
      (fun i => c M i + d M i * v) = ![-1,(t:ℝ),v] := by
    ext i
    fin_cases i <;> simp [c,d]
  obtain ⟨s,hs,hs',h2⟩ := avoid n S c d (by
    intro M hM
    exact ⟨y M,by simpa only [hfirst,hsecond] using h1 M hM⟩)
  exact ⟨t,s,ht,ht',hs,hs',by simpa only [hsecond] using h2⟩

theorem uniform_pencil (h : ∀ M ∈ S, ∃ x, defect n M x ≠ 0) :
    ∃ t s : ℕ, 1 ≤ t ∧ t ≤ 4*S.card+1 ∧ 1 ≤ s ∧ s ≤ 4*S.card+1 ∧
      ∀ M ∈ S, ∀ u : ℝ, ∃ f : Finset ℝ, f.card ≤ 4 ∧
        ∀ v : ℝ, defect n M ![-v, 1 + (t:ℝ)*v, u + (s:ℝ)*v] = 0 ↔ v ∈ f := by
  obtain ⟨t,s,ht,ht',hs,hs',hdir⟩ := uniform_direction n S h
  exact ⟨t,s,ht,ht',hs,hs',fun M hM => fiber n M t s (hdir M hM)⟩

end EP634.Heron
end
