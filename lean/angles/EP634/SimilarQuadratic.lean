import EP634.SimilarCubic
import EP634.SimilarSplit
import EP634.SimilarOffset

/-!
# A quadratic bound on similar pairs

Two successors give two entries bounded by n. In the opposite case
the smaller entry is a divisor bounded by the dilation. The other
three parameters are also bounded by twice the dilation, using the
short interval for the last entry. Each shape can be independently
relabelled in six ways.
-/
noncomputable section
open scoped Classical
namespace EP634.Structure.Rep
open Heron Code
namespace Short
variable {n : ℕ} {x b : Shape} {M : Table n}

abbrev Params (n : ℕ) :=
  (Fin (n+1) × Fin (n+1)) ⊕
  (Fin (n.sqrt+1) × Fin (n.sqrt+1) × Fin (2*(n.sqrt+1)) × Fin (2*(n.sqrt+1)))

def sides {n : ℕ} (v : Params n) : Shape :=
  match v with
  | .inl (a,b) => ![(a.val:ℝ),Real.sqrt n,(b.val:ℝ)]
  | .inr (b,d,p,l) =>
    let a := n / b.val
    proto n a p.val (offset n a p.val d.val + l.val) d.val

theorem card_params (n : ℕ) : Fintype.card (Params n) ≤ 17*(n+1)^2 := by
  have hs : (n.sqrt+1)^2 ≤ 2*(n+1) := by
    nlinarith [Nat.sqrt_le' n, sq_nonneg ((n.sqrt:ℤ)-1)]
  simp only [Params,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin]
  calc
    _ = (n+1)^2 + 4*((n.sqrt+1)^2)^2 := by ring
    _ ≤ (n+1)^2 + 4*(2*(n+1))^2 :=
      Nat.add_le_add_left (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hs 2)) _
    _ = _ := by ring

theorem params_exists (hns : ¬ ∃ k : ℕ, n=k^2) (hx : ∀ i, 0<x i) (hh : H x=16)
    (he : ∀ i, action M x i = Real.sqrt n*x i) :
    ∃ (e : Order) (v : Params n) (t : ℝ), 0 < t ∧ sides v = fun i => t*x (e i) := by
  have hn : 0 < n := Nat.pos_of_ne_zero (fun he => hns ⟨0,by simp [he]⟩)
  obtain ⟨e,a,b,h0,hb⟩ := split_rows hns hx he
  rcases hb with h2 | ⟨h1,hle⟩
  · let t := Real.sqrt n / x (e 1)
    have hv := hx (e 1)
    refine ⟨e,.inl (a,b),t,by unfold t; positivity,?_⟩
    have h (j : Fin 3) : t * x (e j) = Real.sqrt n * x (e j) / x (e 1) :=
      div_mul_eq_mul_div _ _ _
    funext j
    fin_cases j
    · change (a.val:ℝ) = t*x (e 0)
      rw [h,h0,mul_div_cancel_right₀ _ hv.ne']
    · change Real.sqrt n = t*x (e 1)
      exact (div_mul_cancel₀ _ hv.ne').symm
    · change (b.val:ℝ) = t*x (e 2)
      rw [h,h2,mul_div_cancel_right₀ _ hv.ne']
  obtain ⟨ha,hb,hs⟩ := paired hn (hx (e 1)) h0 h1 hle
  let p := M (e 2) (e 0)
  let q := M (e 2) (e 1)
  let d := M (e 2) (e 2)
  have hrow : (p.val:ℝ)*x (e 0)+(q.val:ℝ)*x (e 1)+(d.val:ℝ)*x (e 2)=Real.sqrt n*x (e 2) := by
    have z := he (e 2)
    rw [action,← Equiv.sum_comp e (fun j => ((M (e 2) j).val:ℝ)*x j),Fin.sum_univ_three] at z
    exact z
  have hd : (d.val:ℝ)<Real.sqrt n := diag_lt hns hx he (e 2)
  have ht : x (e 0) < x (e 1) + x (e 2) := by
    have h := triangle hx hh ((Equiv.swap 0 2).trans e)
    simpa [Equiv.swap_apply_of_ne_of_ne (show (1:Fin 3) ≠ 0 by decide)
      (show (1:Fin 3) ≠ 2 by decide),add_comm] using h
  obtain ⟨hp,hd',l,hl⟩ := offset_bound hn (hx (e 1)) hs h0 (triangle hx hh e) ht hd hrow
  obtain ⟨t,ht',hw⟩ := scaled (hx (e 1)) hn h0 hd hrow
  refine ⟨e,.inr (⟨b.val,hb⟩,⟨d.val,hd'⟩,⟨p.val,hp⟩,l),t,ht',?_⟩
  change proto n (n/b.val) p.val (offset n (n/b.val) p.val d.val + l.val) d.val = _
  rw [← ha,← hl]
  exact hw.trans (by funext i; fin_cases i <;> rfl)

def pair (v : Order × Order × Params n) : Shape × Shape :=
  let y := rescale (sides v.2.2 ∘ v.2.1.symm)
  (y,fun j => Real.sqrt n * y (v.1 j))

theorem pair_exists (hns : ¬ ∃ k : ℕ, n=k^2) (h : ValidShape n x b) (he : Similar n x b) :
    ∃ v : Order × Order × Params n, pair v = (x,b) := by
  obtain ⟨e,he⟩ := he
  obtain ⟨hh,_,M,hM,hb,_⟩ := constraint h
  obtain ⟨A,_,hMA⟩ := Finset.mem_image.mp hM
  let B := A ∘ e.symm
  have hh' (i) : action B x i = Real.sqrt n * x i := by
    have hk : b (e.symm i) = Real.sqrt n * x i := by rw [he,e.apply_symm_apply]
    rw [hb,← hMA] at hk
    simpa [act,liftTable,action,B] using hk
  obtain ⟨f,v,t,ht,hv⟩ := params_exists hns h.2.1 hh hh'
  have hw : rescale (sides v ∘ f.symm) = x := by
    apply recover hh ht
    funext j
    simp [hv]
  refine ⟨(e,f,v),?_⟩
  simp only [pair,hw]
  exact Prod.ext rfl (funext fun i => (he i).symm)
end Short

def pool (n : ℕ) : Finset (Shape × Shape) :=
  Finset.univ.image (Short.pair (n:=n))

theorem pool_sub (n : ℕ) (hns : ¬ ∃ k : ℕ, n=k^2) : list n ⊆ pool n := by
  rintro ⟨x,b⟩ h
  obtain ⟨hv,hs⟩ := (list_iff hns x b).mp h
  obtain ⟨v,hv⟩ := Short.pair_exists hns hv hs
  exact Finset.mem_image.mpr ⟨v,Finset.mem_univ _,hv⟩

theorem pool_le (n : ℕ) : (pool n).card ≤ 612*(n+1)^2 := by
  refine Finset.card_image_le.trans ?_
  rw [Finset.card_univ,Fintype.card_prod,Fintype.card_prod]
  have h : Fintype.card Short.Order = 6 := by rw [Fintype.card_perm,Fintype.card_fin]; rfl
  rw [h]
  exact (Nat.mul_le_mul_left 6 (Nat.mul_le_mul_left 6 (Short.card_params n))).trans
    (le_of_eq (by ring))

theorem quadratic_bound (n : ℕ) (hns : ¬ ∃ k : ℕ, n=k^2) :
    (list n).card ≤ 612*(n+1)^2 :=
  (Finset.card_le_card (pool_sub n hns)).trans (pool_le n)

end EP634.Structure.Rep
end
