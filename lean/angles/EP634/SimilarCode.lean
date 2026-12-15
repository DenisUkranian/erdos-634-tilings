import EP634.SimilarSingle
import EP634.SquarePermute

/-!
# Compressing the second row

Once a singleton row is fixed, we use the row for the third side. Its
diagonal entry plus the smaller of its other two entries is less than
the dilation. The two small entries together need at most n+1 codes.
-/
noncomputable section
namespace EP634.Structure.Rep.Short
open Heron Code
variable {n : ℕ} {x : Shape} {M : Table n}

def codes (n : ℕ) : Finset (Fin 2 → Fin (n+1)) :=
  Finset.univ.filter fun z => ∑ i, (z i).val ≤ Nat.sqrt n

theorem codes_card (hns : ¬ ∃ k : ℕ, n = k^2) : (codes n).card ≤ n+1 := by
  let f (z : Fin 2 → Fin (n+1)) : Fin 2 →₀ ℕ :=
    Finsupp.equivFunOnFinite.symm (fun i => (z i).val)
  have hf : Function.Injective f := by
    intro a b h
    have h' := Finsupp.equivFunOnFinite.symm.injective h
    exact funext fun i => Fin.ext (congrFun h' i)
  have hh := Box.simplex_count ((codes n).image f) (Nat.sqrt n) (by
    intro e he
    obtain ⟨A,hA,rfl⟩ := Finset.mem_image.mp he
    exact (Finset.mem_filter.mp hA).2)
  rw [Finset.card_image_of_injective _ hf,Fintype.card_fin,Nat.choose_two_right] at hh
  have hlt : (Nat.sqrt n)^2 < n :=
    lt_of_le_of_ne (Nat.sqrt_le' n) (fun h => hns ⟨_,h.symm⟩)
  have hw : 3*Nat.sqrt n ≤ (Nat.sqrt n)^2+2 := by
    rcases le_or_gt (Nat.sqrt n) 1 with hs|hs
    · interval_cases Nat.sqrt n <;> decide
    · nlinarith
  rw [show 2+Nat.sqrt n-1=Nat.sqrt n+1 by omega] at hh
  have hu : (2+Nat.sqrt n)*(Nat.sqrt n+1) ≤ 2*(n+1) := by nlinarith
  omega

abbrev Order := Equiv.Perm (Fin 3)
abbrev Data (n : ℕ) := Order × Bool × Fin (n+1) × Fin (n+1) × ↥(codes n)

def proto (n a p q d : ℕ) : Shape :=
  ![(a:ℝ),Real.sqrt n,((p:ℝ)*a + (q:ℝ)*Real.sqrt n)/(Real.sqrt n - d)]

def raw {n : ℕ} (v : Data n) : Shape :=
  let (e,s,a,l,z) := v
  let d := (z.val 0).val
  let m := (z.val 1).val
  let p := if s then m else l.val
  let q := if s then l.val else m
  proto n a.val p q d ∘ e.symm

def shape {n : ℕ} (v : Data n) := rescale (raw v)

theorem card_data (hns : ¬ ∃ k : ℕ, n = k^2) :
    Fintype.card (Data n) ≤ 12*(n+1)^3 := by
  simp only [Data,Fintype.card_prod,Fintype.card_bool,Order,Fintype.card_perm,
    Fintype.card_fin,Fintype.card_coe]
  refine (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _
    (Nat.mul_le_mul_left _ (codes_card hns))))).trans ?_
  change 6*(2*((n+1)*((n+1)*(n+1)))) ≤ _
  exact le_of_eq (by ring)

theorem three_order (i j : Fin 3) (hij : i ≠ j) :
    ∃ e : Order, e 0 = i ∧ e 1 = j := by
  let s := Equiv.swap (0:Fin 3) i
  have hs : s 0 = i := Equiv.swap_apply_left _ _
  have hj : (0:Fin 3) ≠ s.symm j := by
    intro h
    exact hij (hs.symm.trans ((congrArg s h).trans (s.apply_symm_apply j)))
  refine ⟨(Equiv.swap 1 (s.symm j)).trans s,?_,?_⟩
  · rw [Equiv.trans_apply,Equiv.swap_apply_of_ne_of_ne (by decide) hj,hs]
  · rw [Equiv.trans_apply,Equiv.swap_apply_left,s.apply_symm_apply]

theorem triangle (hx : ∀ i, 0 < x i) (hh : H x = 16) (e : Order) :
    x (e 2) < x (e 0) + x (e 1) := by
  have h := (Relabel.perm_H x e).trans hh
  simp only [H,Function.comp_apply] at h
  by_contra! hl
  have h0 := hx (e 0)
  have h1 := hx (e 1)
  have h2 := hx (e 2)
  have hne : (x (e 0) + x (e 1) + x (e 2)) * (-x (e 0) + x (e 1) + x (e 2)) *
      (x (e 0) - x (e 1) + x (e 2)) * (x (e 0) + x (e 1) - x (e 2)) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos
      (mul_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)) (by linarith)
  linarith

theorem small {a b c : ℝ} {p q d : ℕ}
    (ha : 0 < a) (hb : 0 < b) (ht : c < a+b) (hd : (d:ℝ) < Real.sqrt n)
    (he : (p:ℝ)*a+(q:ℝ)*b+(d:ℝ)*c=Real.sqrt n*c) :
    d + min p q ≤ Nat.sqrt n := by
  have hl : (min p q:ℕ) ≤ p := min_le_left _ _
  have hr : (min p q:ℕ) ≤ q := min_le_right _ _
  have hs : ((d + min p q : ℕ):ℝ) * (a+b) < Real.sqrt n * (a+b) := by
    rw [Nat.cast_add]
    have h1 := mul_le_mul_of_nonneg_right
      (show ((min p q : ℕ):ℝ) ≤ p by exact_mod_cast hl) ha.le
    have h2 := mul_le_mul_of_nonneg_right
      (show ((min p q : ℕ):ℝ) ≤ q by exact_mod_cast hr) hb.le
    linarith only [he,h1,h2,mul_lt_mul_of_pos_left ht (sub_pos.mpr hd)]
  have hm := (mul_lt_mul_right (add_pos ha hb)).mp hs
  have hz : ((d + min p q : ℕ):ℝ)^2 < (n:ℝ) := (Real.lt_sqrt (by positivity)).mp hm
  exact Nat.le_sqrt'.mpr (by exact_mod_cast hz.le)

theorem scaled {a b c : ℝ} {k p q d : ℕ}
    (hb : 0 < b) (hn : 0 < n)
    (hs : Real.sqrt n * a = (k:ℝ)*b) (hd : (d:ℝ) < Real.sqrt n)
    (he : (p:ℝ)*a+(q:ℝ)*b+(d:ℝ)*c=Real.sqrt n*c) :
    ∃ t : ℝ, 0 < t ∧ proto n k p q d = ![t*a,t*b,t*c] := by
  let t := Real.sqrt n / b
  have ht : 0 < t := by unfold t; positivity
  have h0 : t * a = k := by
    unfold t
    rw [div_mul_eq_mul_div,hs,mul_div_cancel_right₀ _ hb.ne']
  have h1 : t * b = Real.sqrt n := div_mul_cancel₀ _ hb.ne'
  have h2 : ((p:ℝ)*k + (q:ℝ)*Real.sqrt n)/(Real.sqrt n-d) = t*c := by
    rw [div_eq_iff (sub_pos.mpr hd).ne',← h0]
    linear_combination t*he - (q:ℝ)*h1
  exact ⟨t,ht,by rw [h0,h1,← h2]; rfl⟩

end EP634.Structure.Rep.Short
end
