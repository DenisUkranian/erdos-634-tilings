import EP634.HeronBase

/-!
# Rigidity of the Heron quartic
An integral linear map preserving the Heron form up to a positive factor
must permute its four signed linear factors, with a single integral scaling.
No nonsingularity or nonnegativity assumption on the matrix is needed.
-/

noncomputable section
namespace EP634.Heron
namespace Rigidity

abbrev V := Fin 3 → ℝ
abbrev Mat := Fin 3 → Fin 3 → ℤ
def e : V := ![1,0,0]

private theorem getTwo (a b c : ℝ) : ![a,b,c] 2 = c := rfl

theorem factor_e (i : Fin 4) : factor i e ^ 2 = 1 := by
  fin_cases i <;> norm_num [factor,e,getTwo]

theorem factor_line (i : Fin 4) (x y : V) (t : ℝ) :
    factor i (x + t • y) = factor i x + t * factor i y := by
  fin_cases i <;> simp [factor] <;> ring

theorem act_line (M : Mat) (x y : V) (t : ℝ) :
    act M (x + t • y) = act M x + t • act M y := by
  funext i
  simp [act, Fin.sum_univ_three]
  ring

theorem H_e : H e = -1 := by norm_num [H,e,getTwo]

/-- A finite collection of nonzero linear forms on a plane can
simultaneously be kept away from zero. -/
theorem avoid (M : Mat) (j : Fin 4)
    (h : ∀ i, ∃ x, factor j x = 0 ∧ factor i (act M x) ≠ 0)
    (s : Finset (Fin 4)) :
    ∃ y, factor j y = 0 ∧ ∀ i ∈ s, factor i (act M y) ≠ 0 := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    obtain ⟨x,hx,_⟩ := h 0
    exact ⟨x,hx,by simp⟩
  | insert a s _ ih =>
    obtain ⟨x,hx,hx'⟩ := ih
    obtain ⟨y,hy,hy'⟩ := h a
    obtain ⟨t,ht⟩ := Finset.exists_not_mem
      (Finset.univ.image fun i => -factor i (act M x) / factor i (act M y))
    refine ⟨x + t • y,by rw [factor_line,hx,hy,mul_zero,add_zero], ?_⟩
    intro i hi hz
    rw [act_line,factor_line] at hz
    by_cases hd : factor i (act M y) = 0
    · rcases Finset.mem_insert.mp hi with rfl|hi
      · exact hy' hd
      · exact hx' i hi (by simpa [hd] using hz)
    · apply ht
      exact Finset.mem_image.mpr ⟨i,Finset.mem_univ _,(div_eq_iff hd).mpr (by linarith)⟩

theorem match_factor (M : Mat) {n : ℕ}
    (h : ∀ x, H (act M x) = (n : ℝ)^2 * H x) (j : Fin 4) :
    ∃ i, ∀ x, factor i (act M x) =
      (factor i (act M e) * factor j e) * factor j x := by
  have hker : ∃ i, ∀ x, factor j x = 0 → factor i (act M x) = 0 := by
    by_contra! hf
    obtain ⟨x,hx,hne⟩ := avoid M j hf Finset.univ
    have hprod : ∏ i, factor i x = 0 :=
      Finset.prod_eq_zero_iff.mpr ⟨j,Finset.mem_univ _,hx⟩
    have hzero := h x
    rw [H_factor,H_factor,hprod,neg_zero,mul_zero,neg_eq_zero] at hzero
    exact Finset.prod_ne_zero_iff.mpr hne hzero
  obtain ⟨i,hi⟩ := hker
  refine ⟨i,fun x => ?_⟩
  have hx := hi (x + (-(factor j x) * factor j e) • e) (by
    rw [factor_line]
    linear_combination -factor j x * factor_e j)
  rw [act_line,factor_line] at hx
  linear_combination hx

theorem separate {i j : Fin 4} (h : ∀ x, factor i e * factor i x = factor j e * factor j x) :
    i = j := by
  have hu := h ![0,1,0]
  have hv := h ![0,0,1]
  fin_cases i <;> fin_cases j <;> norm_num [factor,e,getTwo] at hu hv ⊢

theorem constant (c : Fin 4 → ℝ) (h : ∀ x, ∑ i, c i * factor i x = 0) (i : Fin 4) :
    c i = c 0 := by
  have h1 := h ![1,0,0]
  have h2 := h ![0,1,0]
  have h3 := h ![0,0,1]
  simp [Fin.sum_univ_four, factor, getTwo] at h1 h2 h3
  fin_cases i <;> simp <;> linarith

theorem factor_int (M : Mat) (i : Fin 4) : ∃ k : ℤ, factor i (act M e) = (k : ℝ) := by
  refine ⟨![M 0 0 + M 1 0 + M 2 0, M 0 0 - M 1 0 - M 2 0,
    -M 0 0 + M 1 0 - M 2 0, -M 0 0 - M 1 0 + M 2 0] i, ?_⟩
  fin_cases i <;> simp [act,e,factor,Fin.sum_univ_three,getTwo]

theorem k_sq {n : ℕ} (M : Mat) (hn : 0 < n)
    (h : ∀ x, H (act M x) = (n : ℝ)^2 * H x) (k : ℤ) (p : Equiv.Perm (Fin 4))
    (hp : ∀ i x, factor (p i) (act M x) = k * factor i x) :
    (n : ℝ) = (k : ℝ)^2 := by
  have he : H (act M e) = (k : ℝ)^4 * H e := by
    have hprod := Fintype.prod_equiv p (fun i => (k : ℝ) * factor i e)
      (fun i => factor i (act M e)) (fun i => (hp i e).symm)
    rw [H_factor,H_factor,← hprod,Finset.prod_mul_distrib]
    simp
  rw [h,H_e] at he
  have hpos : 0 < (n : ℝ) := by exact_mod_cast hn
  have hsq : (n : ℝ)^2 = ((k : ℝ)^2)^2 := by linarith
  exact (sq_eq_sq_iff_eq_or_eq_neg.mp hsq).resolve_right (by linarith [sq_nonneg (k : ℝ)])

end Rigidity
open Rigidity

/-- The four signed Heron factors undergo a permutation and a common integer dilation. -/
theorem identity_factors {n : ℕ} (M : Fin 3 → Fin 3 → ℤ) (hn : 0 < n)
    (h : ∀ x, H (act M x) = (n : ℝ)^2 * H x) :
    ∃ (k : ℤ) (p : Equiv.Perm (Fin 4)), ∀ i x, factor (p i) (act M x) = k * factor i x := by
  choose f hf using match_factor M h
  have hne : ∏ i, factor i (act M e) ≠ 0 := by
    have he := h e
    rw [H_e,H_factor] at he
    have hpos : 0 < (n : ℝ) := by exact_mod_cast hn
    linarith [sq_pos_of_pos hpos]
  have hinj : Function.Injective f := by
    intro i j hij
    refine separate (fun x => ?_)
    have hx := hf i x
    rw [hij,hf j, mul_assoc,mul_assoc] at hx
    exact (mul_left_cancel₀ (Finset.prod_ne_zero_iff.mp hne (f j) (Finset.mem_univ _)) hx).symm
  let p := Equiv.ofBijective f ((Fintype.bijective_iff_injective_and_card f).mpr ⟨hinj,rfl⟩)
  let c (i : Fin 4) := factor (f i) (act M e) * factor i e
  have hs (x : V) : ∑ i, c i * factor i x = 0 :=
    (Fintype.sum_equiv p _ (fun j => factor j (act M x))
      (fun i => (hf i x).symm)).trans (factor_sum _)
  obtain ⟨k,hk⟩ := factor_int M (f 0)
  have hc : c 0 = k := by
    unfold c
    rw [hk,show factor 0 e = 1 by change (1:ℝ) + 0 + 0 = 1; ring, mul_one]
  refine ⟨k,p,fun i x => ?_⟩
  exact (hf i x).trans (congrArg (· * factor i x) ((constant c hs i).trans hc))

/-- A quartic identity forces a square number of tiles. -/
theorem identity_square {n : ℕ} (M : Fin 3 → Fin 3 → ℤ) (hn : 0 < n)
    (h : ∀ x, H (act M x) = (n : ℝ)^2 * H x) : ∃ s : ℕ, n = s^2 := by
  obtain ⟨k,p,hp⟩ := identity_factors M hn h
  have hnk := k_sq M hn h k p hp
  refine ⟨k.natAbs, Nat.cast_inj (R := ℝ) |>.mp ?_⟩
  rw [Nat.cast_pow, Int.cast_natAbs, Int.cast_abs, sq_abs, hnk]

end EP634.Heron
end
