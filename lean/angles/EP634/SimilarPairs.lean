import EP634.SimilarRank

/-!
# A finite list of all normalized similar pairs

Two rows cost six nonnegative integers of total at most n+1. The
additional data are the choice of the omitted row and a permutation
relating the two orderings of side lengths.
-/
noncomputable section
open scoped Classical
namespace EP634.Structure
open Heron Code
namespace Rep
variable {n : ℕ} {x b : Shape}

theorem rows_mem {A : Table n} (h : eligible n A)
    (e : Equiv.Perm (Fin 3)) (s : Bool) :
    rows s (A ∘ e) ∈ Layout.pairs n := by
  let p := (order s).trans e
  let d (i) := ∑ j, (A i j).val
  have hs : ∑ i, d (p i) ≤ n+2 :=
    (Equiv.sum_comp p d).le.trans h.2.2.2
  rw [Fin.sum_univ_three] at hs
  have hp : 0 < d (p 2) := h.1 (p 2)
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_univ _,?_⟩
  have hr (i : Fin 2) : ∑ j, (rows s (A ∘ e) i j).val = d (p i.castSucc) :=
    Equiv.sum_comp (order s) (fun j => (A (p i.castSucc) j).val)
  rw [Fin.sum_univ_two,hr,hr]
  change d (p 0) + d (p 1) ≤ n+1
  omega

abbrev Index (n : ℕ) := Equiv.Perm (Fin 3) × Bool × ↥(Layout.pairs n)

def make (n : ℕ) (i : Index n) : Shape × Shape :=
  let y := build n i.2.1 i.2.2.val
  (y, fun j => Real.sqrt n * y (i.1 j))

theorem index_le (n : ℕ) : Fintype.card (Index n) ≤ 12*(n+7).choose 6 := by
  rw [Fintype.card_prod,Fintype.card_prod,Fintype.card_perm,Fintype.card_fin,
    Fintype.card_bool,Fintype.card_coe,← mul_assoc]
  exact Nat.mul_le_mul_left _ (Layout.pairs_le _)

theorem make_exists (hns : ¬ ∃ k : ℕ, n = k^2)
    (h : ValidShape n x b) (he : Similar n x b) :
    ∃ i : Index n, make n i = (x,b) := by
  obtain ⟨e,he⟩ := he
  obtain ⟨hh,_,M,hM,hb,_⟩ := constraint h
  obtain ⟨A,hA,hMA⟩ := Finset.mem_image.mp hM
  have ha : eligible n A := (Finset.mem_filter.mp hA).2
  let B := A ∘ e.symm
  have hh' (i) : action B x i = Real.sqrt n * x i := by
    have hk : b (e.symm i) = Real.sqrt n * x i := by rw [he,e.apply_symm_apply]
    rw [hb,← hMA] at hk
    simpa [act,liftTable,action,B] using hk
  have hm : rows (select B) B ∈ Layout.pairs n := rows_mem ha _ _
  refine ⟨(e, select B, ⟨_,hm⟩),?_⟩
  change (build n (select B) (rows (select B) B),
    fun j => Real.sqrt n * build n (select B) (rows (select B) B) (e j)) = _
  rw [build_eq hns h.2.1 hh hh']
  exact Prod.ext rfl (funext fun j => (he j).symm)

def list (n : ℕ) : Finset (Shape × Shape) :=
  (Finset.univ.image (make n)).filter (fun z => admissible n z ∧ Similar n z.1 z.2)

theorem list_iff (hns : ¬ ∃ k : ℕ, n = k^2) (x b : Shape) :
    (x,b) ∈ list n ↔ ValidShape n x b ∧ Similar n x b := by
  constructor
  · intro h
    have he := (Finset.mem_filter.mp h).2
    exact ⟨(fixed_shapes n x b).mpr he.1,he.2⟩
  · rintro ⟨h,h'⟩
    obtain ⟨i,hi⟩ := make_exists hns h h'
    exact Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨_,Finset.mem_univ i,hi⟩,
      (fixed_shapes n x b).mp h,h'⟩

theorem list_bound (n : ℕ) : (list n).card ≤ 12*(n+7).choose 6 := by
  refine (Finset.card_filter_le _ _).trans (Finset.card_image_le.trans ?_)
  rw [Finset.card_univ]
  exact index_le n

end Rep

theorem similar_pairs (n : ℕ) (hns : ¬ ∃ k : ℕ, n = k^2) :
    ∃ f : Finset (Shape × Shape), f.card ≤ 12*(n+7).choose 6 ∧ ∀ x b,
      (x,b) ∈ f ↔ ValidShape n x b ∧
      ∃ e : Equiv.Perm (Fin 3), ∀ i, b i = Real.sqrt n * x (e i) :=
  ⟨Rep.list n,Rep.list_bound n,Rep.list_iff hns⟩

end EP634.Structure
end
