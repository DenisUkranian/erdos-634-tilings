import EP634.HeronIdentity

/-!
# Exact characterization of the exceptional Heron identity
A signed permutation accounts for all linear symmetries of the quartic.
If both length vectors are positive even once, every sign is positive.
-/

noncomputable section
namespace EP634.Heron
namespace Rigidity

private def pairIndex (i j : Fin 4) : Fin 3 :=
  ![![0,0,1,2], ![0,0,2,1], ![1,2,0,0], ![2,1,0,0]] i j

private theorem pair (i j : Fin 4) (hij : i ≠ j) :
    (∀ x, factor i x + factor j x = 2 * x (pairIndex i j)) ∨
    (∀ x, factor i x + factor j x = -(2 * x (pairIndex i j))) := by
  fin_cases i <;> fin_cases j <;> first
    | exact (hij rfl).elim
    | left; intro x; simp [factor,pairIndex]; ring1
    | right; intro x; simp [factor,pairIndex]; ring1

private theorem pair_zero (i : Fin 3) (x : V) :
    factor 0 x + factor i.succ x = 2 * x i := by
  fin_cases i <;> simp [factor] <;> ring

theorem coordinate (M : Mat) (k : ℤ) (p : Equiv.Perm (Fin 4))
    (hp : ∀ i x, factor (p i) (act M x) = k * factor i x) (u : Fin 3) :
    ∃ j : Fin 3, (∀ x, act M x u = (k : ℝ) * x j) ∨
      (∀ x, act M x u = - (k : ℝ) * x j) := by
  let i := p.symm 0
  let t := p.symm u.succ
  have hi : p i = 0 := p.apply_symm_apply _
  have ht : p t = u.succ := p.apply_symm_apply _
  have hd : i ≠ t := fun he => Fin.succ_ne_zero u (ht.symm.trans ((congrArg p he).symm.trans hi))
  have hh (x : V) : 2 * act M x u = (k : ℝ) * (factor i x + factor t x) := by
    rw [← pair_zero, mul_add, ← hp i, ← hp t, hi, ht]
  refine ⟨pairIndex i t, ?_⟩
  rcases pair i t hd with h|h
  · left
    intro x
    specialize hh x
    rw [h] at hh
    linarith
  · right
    intro x
    specialize hh x
    rw [h] at hh
    linarith

theorem single_value (i : Fin 3) : H (fun j => if i = j then 1 else 0) = -1 := by
  fin_cases i <;> norm_num [H, show (0 : Fin 3) ≠ 2 by decide,
    show (1 : Fin 3) ≠ 2 by decide, show (⟨2,by decide⟩ : Fin 3) = 2 by rfl,
    show (2 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 1 by decide]

end Rigidity
open Rigidity

theorem signed_permutation {n : ℕ} (M : Fin 3 → Fin 3 → ℤ) (hn : 0 < n)
    (h : ∀ x, H (act M x) = (n : ℝ)^2 * H x) :
    ∃ (s : ℕ) (q : Equiv.Perm (Fin 3)), n = s^2 ∧ ∀ i,
      (∀ x, act M x i = (s : ℝ) * x (q i)) ∨
      (∀ x, act M x i = -(s : ℝ) * x (q i)) := by
  obtain ⟨k,p,hp⟩ := identity_factors M hn h
  choose f hf using coordinate M k p hp
  have honto : Function.Surjective f := by
    intro j
    by_contra! hj
    let x : V := fun i => if j = i then 1 else 0
    have hz : act M x = 0 := by
      funext i
      rcases hf i with hi|hi <;> simp [hi,x,Ne.symm (hj i)]
    have he := h x
    rw [hz,show H x = -1 from single_value j,show H 0 = 0 by simp [H]] at he
    have hpos : 0 < (n : ℝ) := by exact_mod_cast hn
    linarith [sq_pos_of_pos hpos]
  let q := Equiv.ofBijective f (Finite.surjective_iff_bijective.mp honto)
  obtain ⟨s,hs⟩ := identity_square M hn h
  have he : (s : ℝ)^2 = (k : ℝ)^2 := by simpa [hs] using k_sq M hn h k p hp
  refine ⟨s,q,hs,fun i => ?_⟩
  change (∀ x, act M x i = (s : ℝ) * x (f i)) ∨ (∀ x, act M x i = -(s : ℝ) * x (f i))
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp he with he|he
  · rw [he]
    exact hf i
  · rw [he,neg_neg]
    exact (hf i).symm

theorem identity_similarity {n : ℕ} (M : Fin 3 → Fin 3 → ℤ) (hn : 0 < n)
    (h : ∀ x, H (act M x) = (n : ℝ)^2 * H x) {u : Fin 3 → ℝ}
    (hu : ∀ i, 0 < u i) (hu' : ∀ i, 0 < act M u i) :
    ∃ (s : ℕ) (q : Equiv.Perm (Fin 3)), n = s^2 ∧ ∀ x i, act M x i = (s : ℝ) * x (q i) := by
  obtain ⟨s,q,hs,hq⟩ := signed_permutation M hn h
  refine ⟨s,q,hs,fun x i => ?_⟩
  rcases hq i with hi|hi
  · exact hi x
  · have hneg : act M u i ≤ 0 := by
      rw [hi]
      exact mul_nonpos_of_nonpos_of_nonneg (by simp) (hu _).le
    exact (not_le.mpr (hu' i) hneg).elim

private theorem H_sum (x : V) :
    H x = (∑ i, x i ^ 2)^2 - 2 * ∑ i, (x i ^ 2)^2 := by
  simp [Fin.sum_univ_three,H]
  ring

/-- Exact algebraic characterization, including matrices of arbitrary sign. -/
theorem identity_iff_signed {n : ℕ} (M : Fin 3 → Fin 3 → ℤ) (hn : 0 < n) :
    (∀ x, H (act M x) = (n : ℝ)^2 * H x) ↔
    ∃ (s : ℕ) (q : Equiv.Perm (Fin 3)), n = s^2 ∧ ∀ i,
      (∀ x, act M x i = (s : ℝ) * x (q i)) ∨
      (∀ x, act M x i = -(s : ℝ) * x (q i)) := by
  refine ⟨signed_permutation M hn, ?_⟩
  rintro ⟨s,q,rfl,hq⟩ x
  have hs (i : Fin 3) : (act M x i)^2 = (s : ℝ)^2 * (x (q i))^2 := by
    rcases hq i with hi|hi <;> rw [hi] <;> ring
  have hu : ∑ i, (act M x i)^2 = (s : ℝ)^2 * ∑ j, x j ^ 2 := by
    rw [Finset.mul_sum]
    exact Fintype.sum_equiv q _ _ hs
  have hv : ∑ i, ((act M x i)^2)^2 = ((s : ℝ)^2)^2 * ∑ j, (x j ^ 2)^2 := by
    rw [Finset.mul_sum]
    exact Fintype.sum_equiv q _ _ (fun i => by rw [hs,mul_pow])
  rw [H_sum,H_sum,hu,hv,Nat.cast_pow]
  ring

/-- For a matrix sending at least one strictly positive length vector to another,
the identity is equivalent to an ordinary integral dilation and a permutation. -/
theorem identity_iff_permutation {n : ℕ} (M : Fin 3 → Fin 3 → ℤ) (hn : 0 < n)
    {u : Fin 3 → ℝ} (hu : ∀ i, 0 < u i) (hu' : ∀ i, 0 < act M u i) :
    (∀ x, H (act M x) = (n : ℝ)^2 * H x) ↔
    ∃ (s : ℕ) (q : Equiv.Perm (Fin 3)), n = s^2 ∧ ∀ i j, M i j = if q i = j then s else 0 := by
  constructor
  · intro h
    obtain ⟨s,q,hs,hq⟩ := identity_similarity M hn h hu hu'
    refine ⟨s,q,hs,fun i j => ?_⟩
    have hh := hq (fun t => if t = j then 1 else 0) i
    simp [act,mul_ite] at hh
    by_cases he : q i = j <;> simp [he] at hh ⊢ <;> exact_mod_cast hh
  · rintro ⟨s,q,hs,hq⟩
    apply (identity_iff_signed M hn).mpr
    refine ⟨s,q,hs,fun i => .inl (fun x => ?_)⟩
    simp [act,hq,ite_mul]

end EP634.Heron
end
