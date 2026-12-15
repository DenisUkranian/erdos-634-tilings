import EP634.SimilarCode
import EP634.SimilarPairs

/-!
# Cubic bound on normalized pairs of similar triangles

The two small coefficients cost at most n+1 possibilities. The two
remaining coefficients are at most n. The constant is the product
of two permutations of three labels and the choice of smaller entry.
-/
noncomputable section
open scoped Classical
namespace EP634.Structure.Rep
open Heron Code
namespace Short
variable {n : ℕ} {x b : Shape} {M : Table n}

theorem raw_exists (e : Order) (a p q d : Fin (n+1))
    (hl : d.val + min p.val q.val ≤ n.sqrt) :
    ∃ v : Data n, raw v = proto n a.val p.val q.val d.val ∘ e.symm := by
  rcases le_total p.val q.val with hp|hq
  · rw [min_eq_left hp] at hl
    have h : ![d,p] ∈ codes n := by
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩
      rw [Fin.sum_univ_two]
      exact hl
    exact ⟨(e,true,a,q,⟨![d,p],h⟩),rfl⟩
  · rw [min_eq_right hq] at hl
    have h : ![d,q] ∈ codes n := by
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩
      rw [Fin.sum_univ_two]
      exact hl
    exact ⟨(e,false,a,p,⟨![d,q],h⟩),rfl⟩

theorem shape_exists (hns : ¬∃ k : ℕ, n=k^2) (hx : ∀ i, 0<x i) (hh : H x=16)
    (he : ∀ i, action M x i=Real.sqrt n*x i) :
    ∃ v : Data n, shape v = x := by
  have hn : 0<n := Nat.pos_of_ne_zero (fun he => hns ⟨0,by simp [he]⟩)
  obtain ⟨i,j,hij,hs⟩ := singleton_row hns hx he
  obtain ⟨e,hei,hej⟩ := three_order i j hij
  rw [← hei,← hej] at hs
  let u := M (e 0) (e 1)
  let p := M (e 2) (e 0)
  let q := M (e 2) (e 1)
  let d := M (e 2) (e 2)
  have hrow : (p.val:ℝ)*x (e 0)+(q.val:ℝ)*x (e 1)+(d.val:ℝ)*x (e 2)=Real.sqrt n*x (e 2) := by
    have z := he (e 2)
    rw [action,← Equiv.sum_comp e (fun j => ((M (e 2) j).val:ℝ)*x j),Fin.sum_univ_three] at z
    exact z
  have hd : (d.val:ℝ)<Real.sqrt n := diag_lt hns hx he (e 2)
  have hl := small (hx (e 0)) (hx (e 1)) (triangle hx hh e) hd hrow
  obtain ⟨v,hv⟩ := raw_exists e u p q d hl
  obtain ⟨t,ht,hw⟩ := scaled (hx (e 1)) hn hs hd hrow
  refine ⟨v,recover (w:=raw v) hh ht ?_⟩
  rw [hv]
  have hh' : proto n u.val p.val q.val d.val = fun i => t*x (e i) := by
    exact hw.trans (by funext i; fin_cases i <;> rfl)
  rw [hh']
  funext i
  simp

def out (v : Order × Data n) : Shape × Shape :=
  let x := shape v.2
  (x,fun j => Real.sqrt n * x (v.1 j))

theorem cover (hns : ¬ ∃ k : ℕ, n=k^2) (h : ValidShape n x b) (he : Similar n x b) :
    ∃ v : Order × Data n, out v = (x,b) := by
  obtain ⟨e,he⟩ := he
  obtain ⟨hh,_,M,hM,hb,_⟩ := constraint h
  obtain ⟨A,_,hMA⟩ := Finset.mem_image.mp hM
  let B := A ∘ e.symm
  have hh' (i) : action B x i = Real.sqrt n * x i := by
    have hk : b (e.symm i) = Real.sqrt n * x i := by rw [he,e.apply_symm_apply]
    rw [hb,← hMA] at hk
    simpa [act,liftTable,action,B] using hk
  obtain ⟨v,hv⟩ := shape_exists hns h.2.1 hh hh'
  refine ⟨(e,v),?_⟩
  change (shape v, fun j => Real.sqrt n * shape v (e j)) = _
  rw [hv]
  exact Prod.ext rfl (funext fun i => (he i).symm)
end Short

theorem cubic_bound (n : ℕ) (hns : ¬ ∃ k : ℕ, n=k^2) :
    (list n).card ≤ 72*(n+1)^3 := by
  have hsub : list n ⊆ Finset.univ.image (Short.out (n:=n)) := by
    rintro ⟨x,b⟩ h
    obtain ⟨hv,hs⟩ := (list_iff hns x b).mp h
    obtain ⟨v,hv⟩ := Short.cover hns hv hs
    exact Finset.mem_image.mpr ⟨v,Finset.mem_univ _,hv⟩
  refine (Finset.card_le_card hsub).trans (Finset.card_image_le.trans ?_)
  rw [Finset.card_univ,Fintype.card_prod]
  have h : Fintype.card Short.Order = 6 := by rw [Fintype.card_perm,Fintype.card_fin]; rfl
  rw [h]
  exact (Nat.mul_le_mul_left 6 (Short.card_data hns)).trans (le_of_eq (by ring))

end EP634.Structure.Rep
end
