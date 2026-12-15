import EP634.HeronBase

/-!
# Four-point fibres for the Heron constraint

A nonzero homogeneous defect has a nonzero value at one of the 25 points
(-1,t,s), 1 ≤ t,s ≤ 5. Projecting parallel to that direction gives a
univariate polynomial of degree exactly four on *every* parallel line.
-/
noncomputable section
namespace EP634.Heron
open Polynomial

variable (n : ℕ) (M : Fin 3 → Fin 3 → ℤ)

def defect (x : Fin 3 → ℝ) : ℝ := H (act M x) - (n:ℝ)^2 * H x

theorem defect_homogeneous (x : Fin 3 → ℝ) (c : ℝ) :
    defect n M (fun i => c * x i) = c^4 * defect n M x := by
  have hA : act M (fun i => c * x i) = (fun i => c * act M x i) := by
    ext i
    simp only [act,Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => mul_left_comm _ _ _
  have hH (a : Fin 3 → ℝ) : H (fun i => c * a i) = c^4 * H a := by
    unfold H
    ring
  rw [defect,hA,hH,hH,defect]
  ring

namespace Slice
private def leading (p : ℝ[X]) (k : ℕ) (v : ℝ) : Prop :=
  p.natDegree ≤ k ∧ p.coeff k = v

private theorem leading.mul {p q : ℝ[X]} {k l : ℕ} {v w : ℝ}
    (hp : leading p k v) (hq : leading q l w) : leading (p*q) (k+l) (v*w) :=
  ⟨natDegree_mul_le.trans (Nat.add_le_add hp.1 hq.1),
   (coeff_mul_of_natDegree_le hp.1 hq.1).trans (congrArg₂ _ hp.2 hq.2)⟩

private def linear (a b : ℝ) : ℝ[X] := C a + C b * X

private theorem leading_linear (a b : ℝ) : leading (linear a b) 1 b := by
  refine ⟨(natDegree_add_le _ _).trans (max_le (by simp) (natDegree_mul_le.trans ?_)), ?_⟩
  · simp
  · simp [linear,coeff_C_mul_X]

def slice (a b : Fin 3 → ℝ) : ℝ[X] :=
  -∏ i, linear (factor i a) (factor i b)

private theorem leading_slice (a b : Fin 3 → ℝ) : leading (slice a b) 4 (H b) := by
  have h (i : Fin 4) := leading_linear (factor i a) (factor i b)
  have e := (((h 0).mul (h 1)).mul (h 2)).mul (h 3)
  rw [slice,H_factor,Fin.prod_univ_four,Fin.prod_univ_four]
  exact ⟨by rw [natDegree_neg]; exact e.1,by rw [coeff_neg]; exact congrArg Neg.neg e.2⟩

private theorem eval_slice (a b : Fin 3 → ℝ) (v : ℝ) :
    (slice a b).eval v = H (fun i => a i + b i * v) := by
  rw [slice,eval_neg,eval_prod,H_factor]
  refine congrArg Neg.neg (Finset.prod_congr rfl ?_)
  intro i _
  fin_cases i <;> simp [linear,factor] <;> ring

end Slice
open Slice

def restriction (a b : Fin 3 → ℝ) : ℝ[X] :=
  slice (act M a) (act M b) - C ((n:ℝ)^2) * slice a b

theorem restriction_spec (a b : Fin 3 → ℝ) :
    (restriction n M a b).natDegree ≤ 4 ∧
    (restriction n M a b).coeff 4 = defect n M b ∧
    ∀ v : ℝ, (restriction n M a b).eval v = defect n M (fun i => a i + b i * v) := by
  have h := leading_slice (act M a) (act M b)
  have h' := leading_slice a b
  refine ⟨(natDegree_sub_le _ _).trans (max_le h.1 (natDegree_mul_le.trans ?_)),?_,?_⟩
  · simpa using h'.1
  · rw [restriction,coeff_sub,coeff_C_mul,h.2,h'.2,defect]
  · intro v
    have hA : act M (fun i => a i + b i * v) = (fun i => act M a i + act M b i * v) := by
      ext i
      simp only [act,mul_add,Finset.sum_add_distrib,Finset.sum_mul,mul_assoc]
    rw [restriction,eval_sub,eval_mul,eval_C,eval_slice,eval_slice,defect,hA]

private theorem sample (a b : Fin 3 → ℝ) (y : ℝ)
    (h : defect n M (fun i => a i + b i * y) ≠ 0) :
    ∃ k : ℕ, 1 ≤ k ∧ k ≤ 5 ∧ defect n M (fun i => a i + b i * k) ≠ 0 := by
  obtain ⟨hd,_,he⟩ := restriction_spec n M a b
  by_contra! hh
  have hi : Function.Injective (fun i : Fin 5 => ((i.val+1 : ℕ) : ℝ)) := by
    intro i j hij
    exact Fin.ext (Nat.succ.inj (Nat.cast_injective hij))
  have hz := eq_zero_of_natDegree_lt_card_of_eval_eq_zero (restriction n M a b) hi
    (fun i => (he _).trans (hh _ (by omega) (by omega)))
    (by rw [Fintype.card_fin]; omega)
  exact h (by rw [← he,hz,eval_zero])

private theorem coordinate (i : Fin 3) (x : Fin 3 → ℝ) (hx : defect n M x ≠ 0) :
    ∃ k : ℕ, 1 ≤ k ∧ k ≤ 5 ∧ defect n M (Function.update x i (k:ℝ)) ≠ 0 := by
  let a := Function.update x i 0
  let b : Fin 3 → ℝ := fun j => if j = i then 1 else 0
  have e (y : ℝ) : (fun j => a j + b j * y) = Function.update x i y := by
    ext j
    by_cases h : j = i
    · subst j
      simp [a,b]
    · simp [h,a,b]
  obtain ⟨k,hk,hk',hn⟩ := sample n M a b (x i) (by rwa [e,Function.update_eq_self])
  exact ⟨k,hk,hk',by rwa [e] at hn⟩

theorem choose_direction (h : ∃ x : Fin 3 → ℝ, defect n M x ≠ 0) :
    ∃ t s : ℕ, 1 ≤ t ∧ t ≤ 5 ∧ 1 ≤ s ∧ s ≤ 5 ∧
      defect n M ![-1,(t:ℝ),(s:ℝ)] ≠ 0 := by
  obtain ⟨x,hx⟩ := h
  obtain ⟨k,hk,_,hd⟩ := coordinate n M 0 x hx
  have hk' : (k:ℝ) ≠ 0 := by positivity
  let y := fun i => (-(k:ℝ)⁻¹) * Function.update x 0 (k:ℝ) i
  have hy : defect n M y ≠ 0 := by
    dsimp [y]
    rw [defect_homogeneous]
    exact mul_ne_zero (pow_ne_zero 4 (neg_ne_zero.mpr (inv_ne_zero hk'))) hd
  have hy0 : y 0 = -1 := by simp [y,hk']
  obtain ⟨t,ht,ht',htd⟩ := coordinate n M 1 y hy
  obtain ⟨s,hs,hs',hsd⟩ := coordinate n M 2 _ htd
  have e : Function.update (Function.update y 1 (t:ℝ)) 2 (s:ℝ) =
      ![-1,(t:ℝ),(s:ℝ)] := by
    ext i
    fin_cases i
    · change Function.update (Function.update y 1 (t:ℝ)) 2 (s:ℝ) 0 = -1
      rw [Function.update_of_ne (by decide : (0:Fin 3) ≠ 2), Function.update_of_ne (by decide : (0:Fin 3) ≠ 1),hy0]
    · change Function.update (Function.update y 1 (t:ℝ)) 2 (s:ℝ) 1 = (t:ℝ)
      rw [Function.update_of_ne (by decide : (1:Fin 3) ≠ 2),Function.update_self]
    · exact Function.update_self ..
  exact ⟨t,s,ht,ht',hs,hs',by rwa [e] at hsd⟩

theorem fiber (t s : ℕ) (hdir : defect n M ![-1,(t:ℝ),(s:ℝ)] ≠ 0) (u : ℝ) :
    ∃ f : Finset ℝ, f.card ≤ 4 ∧
      ∀ v : ℝ, defect n M ![-v, 1 + (t:ℝ)*v, u + (s:ℝ)*v] = 0 ↔ v ∈ f := by
  classical
  let a : Fin 3 → ℝ := ![0,1,u]
  let b : Fin 3 → ℝ := ![-1,(t:ℝ),(s:ℝ)]
  let p := restriction n M a b
  obtain ⟨hd,hc,he⟩ := restriction_spec n M a b
  have hp : p ≠ 0 := by
    intro hz
    apply hdir
    change defect n M b = 0
    rw [← hc,show restriction n M a b = 0 from hz,coeff_zero]
  refine ⟨p.roots.toFinset,p.roots.toFinset_card_le.trans ((card_roots' p).trans hd),?_⟩
  intro v
  rw [Multiset.mem_toFinset,mem_roots hp,IsRoot.def]
  have e : (fun i => a i + b i * v) = ![-v, 1 + (t:ℝ)*v, u + (s:ℝ)*v] := by
    ext i
    fin_cases i <;> simp [a,b]
  rw [show p.eval v = _ from he v,e]

theorem pencil (h : ∃ x : Fin 3 → ℝ, defect n M x ≠ 0) :
    ∃ t s : ℕ, 1 ≤ t ∧ t ≤ 5 ∧ 1 ≤ s ∧ s ≤ 5 ∧
      ∀ u : ℝ, ∃ f : Finset ℝ, f.card ≤ 4 ∧
        ∀ v : ℝ, defect n M ![-v, 1 + (t:ℝ)*v, u + (s:ℝ)*v] = 0 ↔ v ∈ f := by
  classical
  obtain ⟨t,s,ht,ht',hs,hs',hdir⟩ := choose_direction n M h
  refine ⟨t,s,ht,ht',hs,hs',fun u => ?_⟩
  exact fiber n M t s hdir u

end EP634.Heron
end
