import EP634.SmallFan
import EP634.Fibres

/-!
# The bounded-denominator branches

The three target angles are integer sums of tile angles. An angle
denominator for the tiles therefore works for both shapes at once.
The finite list uses positive numerators summing to that denominator.
-/
noncomputable section
open scoped Classical
namespace EP634.Fan
open EP634.Plane EP634.Plane.Turn EP634.Heron EP634.Code EP634.Structure

namespace RationalList

abbrev Triple := Fin 3 → Fin 34

def numerators (d : ℕ) : Finset Triple :=
  Finset.univ.filter fun z => (∀ i, 0 < (z i).val) ∧ ∑ i, (z i).val = d

def read (d : ℕ) (z : Triple) : Shape :=
  fun i => ((z i).val : ℝ) * Real.pi / (d:ℝ)

def sides (d : ℕ) (z : Triple) : Shape :=
  rescale (fun i => Real.sin (read d z i))

def make (n d : ℕ) (u : Triple × Triple) : Shape × Shape :=
  (sides d u.1,fun i => Real.sqrt n * sides d u.2 i)

def pairs (n d : ℕ) : Finset (Shape × Shape) :=
  (numerators d ×ˢ numerators d).image (make n d)

theorem encode {a : Shape} {d : ℕ} (hd : 0 < d) (hb : d ≤ 33) (z : Fin 3 → ℕ)
    (hz : ∀ i, 0 < z i) (hs : ∑ i, z i = d)
    (hh : ∀ i, a i * (d:ℝ) = (z i : ℝ) * Real.pi) :
    ∃ u ∈ numerators d, read d u = a := by
  have hlt (i) : z i < 34 :=
    lt_of_le_of_lt ((Finset.single_le_sum (f:=z) (fun _ _ => Nat.zero_le _)
      (Finset.mem_univ i)).trans hs.le) (by omega)
  let u : Triple := fun i => ⟨z i,hlt i⟩
  refine ⟨u,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hz,hs⟩,funext fun i => ?_⟩
  exact (div_eq_iff (show (d:ℝ) ≠ 0 by positivity)).mpr (hh i).symm

attribute [irreducible] numerators

theorem encode_target {a y : Shape} {n d : ℕ} (I : Inventory a y n)
    (hy : ∑ i, y i = Real.pi) (hne : ∀ i, y i ≠ 0)
    (hd : 0 < d) (hb : d ≤ 33) (z : Fin 3 → ℕ)
    (hh : ∀ i, a i * (d:ℝ) = (z i : ℝ) * Real.pi) :
    ∃ u ∈ numerators d, read d u = y := by
  let w (i) := ∑ j, I.e i j * z j
  have hw (i) : y i * (d:ℝ) = (w i : ℝ) * Real.pi := by
    rw [← I.corners i]
    simp only [w,Nat.cast_sum,Nat.cast_mul,Finset.sum_mul,mul_assoc,hh]
  have hp (i) : 0 < w i := by
    apply Nat.pos_of_ne_zero
    intro h
    have h' := hw i
    rw [h,Nat.cast_zero,zero_mul] at h'
    exact hne i ((mul_eq_zero.mp h').resolve_right (by positivity))
  have hs : ∑ i, w i = d := by
    apply Nat.cast_injective (R:=ℝ)
    apply mul_right_cancel₀ Real.pi_ne_zero
    rw [Nat.cast_sum,Finset.sum_mul]
    simp_rw [← hw]
    rw [← Finset.sum_mul,hy,mul_comm]
  exact encode hd hb w hp hs hw

theorem scale {x a : Shape} {r : ℝ} (hr : 0 < r) (hH : H x = 16*r^4)
    (hx : ∃ c : ℝ, 0 < c ∧ ∀ i, x i = c * Real.sin (a i)) :
    (fun i => r * rescale (fun j => Real.sin (a j)) i) = x := by
  obtain ⟨c,hc,hc'⟩ := hx
  have he : H x = c^4 * H (fun j => Real.sin (a j)) := by
    rw [funext hc']
    unfold H
    ring
  have hd : 16 / H (fun j => Real.sin (a j)) = (c/r)^4 := by
    have hn : H (fun j => Real.sin (a j)) ≠ 0 := by
      intro h
      rw [h,mul_zero,hH] at he
      exact (show 0 < 16 * r^4 by positivity).ne he.symm
    rw [div_pow,div_eq_div_iff hn (by positivity),← he,hH]
  funext i
  rw [rescale,hd,show (c/r)^4 = ((c/r)^2)^2 by ring,Real.sqrt_sq (sq_nonneg _),
    Real.sqrt_sq (div_pos hc hr).le,← mul_assoc,mul_div_cancel₀ c hr.ne',hc']

private theorem nums_spec {k : ℕ} {z : Triple} (h : z ∈ numerators (k+3)) :
    (∀ i, 0 < (z i).val) ∧ (z 0).val + (z 1).val + (z 2).val = k+3 := by
  unfold numerators at h
  exact ⟨(Finset.mem_filter.mp h).2.1,by
    rw [← Fin.sum_univ_three (fun i => (z i).val)]
    exact (Finset.mem_filter.mp h).2.2⟩

theorem num_bound (k : ℕ) : (numerators (k+3)).card ≤ (k+2).choose 2 := by
  let f (z : Triple) : Fin 2 →₀ ℕ :=
    Finsupp.equivFunOnFinite.symm (fun i => (z i.castSucc).val - 1)
  have hi : Set.InjOn f (numerators (k+3) : Set Triple) := by
    intro z hz w hw he
    obtain ⟨hzp,hzs⟩ := nums_spec hz
    obtain ⟨hwp,hws⟩ := nums_spec hw
    have h := Finsupp.equivFunOnFinite.symm.injective he
    have h0 : (z 0).val - 1 = (w 0).val - 1 := congrFun h 0
    have h1 : (z 1).val - 1 = (w 1).val - 1 := congrFun h 1
    have hz0 := hzp 0
    have hz1 := hzp 1
    have hw0 := hwp 0
    have hw1 := hwp 1
    funext i
    apply Fin.ext
    fin_cases i <;> simp only [Fin.zero_eta,Fin.mk_one,show (⟨2,by decide⟩ : Fin 3) = 2 by rfl] <;> omega
  have h := Box.simplex_count ((numerators (k+3)).image f) k (by
    intro v hv
    obtain ⟨z,hz,rfl⟩ := Finset.mem_image.mp hv
    obtain ⟨hp,hs⟩ := nums_spec hz
    have hp0 := hp 0
    have hp1 := hp 1
    have hp2 := hp 2
    rw [Fin.sum_univ_two]
    change (z 0).val - 1 + ((z 1).val - 1) ≤ k
    omega)
  rw [Finset.card_image_iff.mpr hi,Fintype.card_fin,add_comm 2 k] at h
  exact h

theorem pairs_bound (n k : ℕ) : (pairs n (k+3)).card ≤ ((k+2).choose 2)^2 := by
  refine Finset.card_image_le.trans ?_
  rw [Finset.card_product,pow_two]
  exact Nat.mul_le_mul (num_bound k) (num_bound k)

end RationalList

open RationalList

@[irreducible] private def countDenoms : ℕ := 31

def ratPairs (n : ℕ) : Finset (Shape × Shape) :=
  ((Finset.range countDenoms).biUnion (fun k => pairs n (k+3))).filter (admissible n)

theorem rat_mem {n : ℕ} {x b a y : Fin 3 → ℝ} (h : Code.ValidShape n x b)
    (I : Plane.Turn.Inventory a y n) (hy : ∑ i, y i = Real.pi) (ha : RationalAngles a)
    (hx : ∃ c : ℝ, 0 < c ∧ ∀ i, x i = c * Real.sin (a i))
    (hb : ∃ d : ℝ, 0 < d ∧ ∀ i, b i = d * Real.sin (y i)) : (x,b) ∈ ratPairs n := by
  unfold ratPairs
  obtain ⟨d,hd,hu,z,hz,hs,hh⟩ := ha
  have h3 : 3 ≤ d := by
    rw [Fin.sum_univ_three] at hs
    have := hz 0
    have := hz 1
    have := hz 2
    omega
  have hy' (i) : y i ≠ 0 := by
    intro h₀
    obtain ⟨_,_,h'⟩ := hb
    have hi := h.2.2.1 i
    simp [h',h₀] at hi
  obtain ⟨u,hu',he⟩ := encode hd hu z hz hs hh
  obtain ⟨v,hv,hf⟩ := encode_target I hy hy' hd hu z hh
  refine Finset.mem_filter.mpr ⟨Finset.mem_biUnion.mpr
    ⟨d-3,Finset.mem_range.mpr (by unfold countDenoms; omega),?_⟩,(fixed_shapes n x b).mp h⟩
  rw [Nat.sub_add_cancel h3]
  refine Finset.mem_image.mpr ⟨(u,v),Finset.mem_product.mpr ⟨hu',hv⟩,?_⟩
  obtain ⟨h₁,h₂,_⟩ := constraint h
  simp only [make,sides,he,hf]
  refine Prod.ext ?_ ?_
  · simpa using scale (r:=1) one_pos (by simpa using h₁) hx
  · refine scale (by have := h.1; positivity) ?_ hb
    rw [show (Real.sqrt n)^4 = ((Real.sqrt n)^2)^2 by ring,Real.sq_sqrt (by positivity)]
    exact h₂

theorem rat_valid {n : ℕ} {x b : Fin 3 → ℝ} (h : (x,b) ∈ ratPairs n) :
    Code.ValidShape n x b := by
  unfold ratPairs at h
  exact (fixed_shapes _ _ _).mpr (Finset.mem_filter.mp h).2

set_option maxRecDepth 4000 in
set_option maxHeartbeats 800000 in
private theorem total_bound : ∑ k ∈ Finset.range countDenoms, ((k+2).choose 2)^2 = 1674992 := by
  unfold countDenoms
  decide +kernel

def ratPool (n : ℕ) : Finset (Shape × Shape) :=
  (Finset.range countDenoms).biUnion (fun k => pairs n (k+3))

theorem rat_sub (n : ℕ) : ratPairs n ⊆ ratPool n :=
  Finset.filter_subset _ _

theorem ratPool_bound (n : ℕ) : (ratPool n).card ≤ 1674992 := by
  refine Finset.card_biUnion_le.trans ?_
  rw [← total_bound]
  exact Finset.sum_le_sum fun k _ => pairs_bound n k

theorem rat_bound (n : ℕ) : (ratPairs n).card ≤ 1674992 :=
  (Finset.card_le_card (rat_sub n)).trans (ratPool_bound n)

end EP634.Fan
end
