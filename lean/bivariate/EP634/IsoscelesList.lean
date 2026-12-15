import EP634.IsoscelesShapes
import EP634.Fibres

/-!
# A finite, exact list for isosceles tiles
Use the base-to-leg ratio as the only variable and combine the columns
of the boundary matrix corresponding to the equal legs.
-/
noncomputable section
open scoped Classical
namespace EP634.Structure
open Code Heron Polynomial

def isoPair (r : IsoRow) (t : ℝ) : Shape × Shape :=
  let x := rescale ![1,1,t]
  (x,isoTarget r x)

def isoCandidates (n : ℕ) : Finset (Shape × Shape) :=
  (isoRows n).biUnion fun r => ((isoPolynomial n r).aroots ℝ).toFinset.image (isoPair r)

def isoList (n : ℕ) : Finset (Shape × Shape) :=
  (isoCandidates n).filter (fun z => admissible n z ∧ z.1 0 = z.1 1 ∧ ¬standard n z.1 z.2)

private theorem iso_recover (x : Shape) (hh : H x = 16) (hx : x 0 = x 1) (hp : 0 < x 0) :
    rescale ![1,1,x 2/x 0] = x := by
  have he : ![1,1,x 2/x 0] = fun i => (x 0)⁻¹ * x i := by
    ext i
    fin_cases i <;> simp [← hx,hp.ne',div_eq_inv_mul]
  have hH : H (fun i => (x 0)⁻¹ * x i) = ((x 0)⁻¹)^4 * H x := by unfold H; ring
  have hd : 16 / H (fun i => (x 0)⁻¹ * x i) = (x 0)^4 := by
    rw [hH,hh]
    field_simp
  funext i
  rw [he,rescale,hd,show (x 0)^4 = ((x 0)^2)^2 by ring, Real.sqrt_sq (sq_nonneg _),
    Real.sqrt_sq hp.le,← mul_assoc,mul_inv_cancel₀ hp.ne',one_mul]

theorem isoList_iff (n : ℕ) (x b : Shape) :
    (x,b) ∈ isoList n ↔ ValidShape n x b ∧ x 0 = x 1 ∧ ¬standard n x b := by
  rw [isoList,Finset.mem_filter]
  constructor
  · rintro ⟨_,h,hx,hs⟩
    exact ⟨(fixed_shapes _ _ _).mpr h,hx,hs⟩
  · rintro ⟨h,hx,hs⟩
    obtain ⟨r,hr,hb,hp,he⟩ := (iso_table h hx).resolve_left hs
    refine ⟨?_,(fixed_shapes _ _ _).mp h,hx,hs⟩
    apply Finset.mem_biUnion.mpr
    refine ⟨r,hr, Finset.mem_image.mpr ⟨x 2 / x 0,Multiset.mem_toFinset.mpr
      (mem_aroots.mpr ⟨hp,he⟩),?_⟩⟩
    rw [isoPair,iso_recover x (constraint h).1 hx (h.2.1 0),hb]

theorem isoCandidates_bound (n : ℕ) : (isoCandidates n).card ≤ 4 * (n+8).choose 6 := by
  calc
    _ ≤ ∑ r ∈ isoRows n, (((isoPolynomial n r).aroots ℝ).toFinset.image (isoPair r)).card :=
      Finset.card_biUnion_le
    _ ≤ ∑ _ ∈ isoRows n, 4 := Finset.sum_le_sum fun r _ =>
      Finset.card_image_le.trans ((Multiset.toFinset_card_le _).trans
        ((card_roots' _).trans (natDegree_map_le.trans (Heron.Iso.deg_quartic _ _ _ _ _ _ _))))
    _ = 4 * (isoRows n).card := by simp [Nat.mul_comm]
    _ ≤ _ := Nat.mul_le_mul_left 4 (isoRows_card n)

theorem isosceles_list (n : ℕ) : ∃ S : Finset (Shape × Shape), S.card ≤ 4*(n+8).choose 6 ∧
    ∀ x b, (x,b) ∈ S ↔ ValidShape n x b ∧ x 0 = x 1 ∧ ¬standard n x b :=
  ⟨isoList n,(Finset.card_filter_le _ _).trans (isoCandidates_bound n),isoList_iff n⟩

end EP634.Structure
end
