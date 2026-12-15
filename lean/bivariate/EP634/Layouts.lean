import EP634.FixedShapes
import EP634.BoundaryMatrix
import EP634.Simplex
import EP634.TernaryIndex

/-!
# Counting all normalized layouts for one prescribed tile

Use the target and the set of its triangles, forgetting tile indices.
Two bounded rows of side counts determine all ordered target lengths
up to a single choice of sign in Heron's formula.
-/
noncomputable section
namespace EP634.Code
open EP634.Plane EP634.Plane.Poly

abbrev Layout := Triangle × Set Triangle

/-- A normalized arrangement with specified side triples and unlabeled tiles. -/
def layouts (n : ℕ) (x b : Fin 3 → ℝ) : Set Layout :=
  {w | 0 < n ∧ (∀ i, 0 < x i) ∧ (∀ i, 0 < b i) ∧
    ∃ (ts : Fin n → Triangle) (F : Fin n → Bool),
      w.2 = Set.range ts ∧ w.1.a = (0,0) ∧ w.1.b.2 = 0 ∧ det w.1.a w.1.b w.1.c = (n:ℝ) ∧
      (∀ i, det (ts i).a (ts i).b (ts i).c = 1) ∧ Covers w.1 ts ∧
      (∀ i, Canon (ts i) (sqSides x) (F i)) ∧
      ∀ i, (b i)^2 = 2 * six w.1 (sqSides x) (Fin.natAdd 3 i)}

def rightward (n : ℕ) (x b : Fin 3 → ℝ) : Set Layout :=
  {w | w ∈ layouts n x b ∧ 0 < w.1.b.1}

variable {n : ℕ} {x b : Fin 3 → ℝ}

theorem layouts_nonempty (n : ℕ) (x b : Fin 3 → ℝ) :
    (layouts n x b).Nonempty ↔ ValidShape n x b := by
  constructor
  · rintro ⟨w,hn,hx,hb,ts,F,_,h⟩
    exact ⟨hn,hx,hb,w.1,ts,F,h⟩
  · rintro ⟨hn,hx,hb,T,ts,F,h⟩
    exact ⟨(T,Set.range ts),hn,hx,hb,ts,F,rfl,h⟩

namespace Layout

theorem size {α β : Type} [Fintype α] (f : α → β) {S : Set β} (h : S ⊆ Set.range f)
    {k : ℕ} (hk : Fintype.card α ≤ k) : S.Finite ∧ S.ncard ≤ k := by
  refine ⟨(Set.finite_range f).subset h, (Set.ncard_le_ncard h).trans ?_⟩
  rw [← Set.image_univ]
  refine (Set.ncard_image_le Set.finite_univ).trans ?_
  simpa only [Set.ncard_univ,Nat.card_eq_fintype_card] using hk

def build (x b : Fin 3 → ℝ) (p : Plan n) (s : Bool) : Layout :=
  let y := Slim.unpack (shapeRaw p (shapeR x b s))
  (target y,Set.range (tile y))

theorem represent {w : Layout} (h : w ∈ layouts n x b) :
    ∃ (p : Plan n) (s : Bool), build x b p s = w := by
  obtain ⟨hn,hx,hb,ts,F,hw,ha,hy,hd,hu,hcov,hc,ht⟩ := h
  obtain ⟨p,s,e,hraw,_⟩ := encode_shape hn hx hb w.1 ts F ha hy hd hu hcov hc ht
  refine ⟨p,s,Prod.ext ?_ ?_⟩
  · simp only [build,hraw]
    change Triangle.mk (0,0) (w.1.b.1,0) w.1.c = w.1
    rw [← ha,← hy]
  · simp only [build,hraw]
    change Set.range (ts ∘ e) = w.2
    rw [e.surjective.range_comp,hw]

theorem represent_pos {w : Layout} (h : w ∈ rightward n x b) :
    ∃ p : Plan n, build x b p true = w := by
  obtain ⟨p,s,he⟩ := represent h.1
  refine ⟨p,?_⟩
  cases s
  · have hp := h.2
    rw [← he] at hp
    let v := Fin.append x b
    have hv : ∀ i, 0 < v i := by
      intro i
      refine Fin.addCases (m:=3) (n:=3) ?_ ?_ i
      · intro k
        rw [show v (Fin.castAdd 3 k) = x k from Fin.append_left _ _ _]
        exact h.1.2.1 k
      · intro k
        rw [show v (Fin.natAdd 3 k) = b k from Fin.append_right _ _ _]
        exact h.1.2.2.1 k
    change 0 < -Real.sqrt ((∏ i, v i)^2 / 2) * (v 0)⁻¹ * (v 1)⁻¹ * (v 2)⁻¹ *
      (v 3)⁻¹ * (v 4)⁻¹ at hp
    have hi (i) : 0 ≤ (v i)⁻¹ := (inv_pos.mpr (hv i)).le
    exfalso
    exact (not_le.mpr hp) (mul_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
          (neg_nonpos.mpr (Real.sqrt_nonneg _)) (hi 0)) (hi 1)) (hi 2)) (hi 3)) (hi 4))
  · exact he

end Layout

theorem fixed_layouts (n : ℕ) (x b : Fin 3 → ℝ) :
    (layouts n x b).Finite ∧ (layouts n x b).ncard ≤ 2 * count n := by
  apply Layout.size (fun a : Bool × Plan n => Layout.build x b a.2 a.1)
  · intro w hw
    obtain ⟨p,s,h⟩ := Layout.represent hw
    exact ⟨(s,p),h⟩
  · rw [Fintype.card_prod,Fintype.card_bool,card_plan,count]

theorem positive_layouts (n : ℕ) (x b : Fin 3 → ℝ) :
    (rightward n x b).Finite ∧ (rightward n x b).ncard ≤ count n := by
  apply Layout.size (fun p : Plan n => Layout.build x b p true)
  · intro w hw
    exact Layout.represent_pos hw
  · rw [card_plan,count]

namespace Layout

abbrev Rows (n : ℕ) := Fin 2 → Fin 3 → Fin (n+1)

def pairs (n : ℕ) : Finset (Rows n) :=
  Finset.univ.filter (fun A => ∑ i, ∑ j, (A i j).val ≤ n+1)

theorem pairs_le (n : ℕ) : (pairs n).card ≤ (n+7).choose 6 := by
  let f (A : Rows n) : (Fin 2 × Fin 3) →₀ ℕ :=
    Finsupp.equivFunOnFinite.symm (fun i => (A i.1 i.2).val)
  have hf : Function.Injective f := by
    intro a b h
    have h' := Finsupp.equivFunOnFinite.symm.injective h
    exact funext fun i => funext fun j => Fin.ext (congrFun h' (i,j))
  have hh := Box.simplex_count ((pairs n).image f) (n+1) (by
    intro e he
    obtain ⟨A,hA,rfl⟩ := Finset.mem_image.mp he
    rw [Fintype.sum_prod_type]
    exact (Finset.mem_filter.mp hA).2)
  rw [Finset.card_image_of_injective _ hf,Fintype.card_prod,Fintype.card_fin,Fintype.card_fin,
    show 2*3=6 by rfl,show 6+(n+1)=n+7 by omega] at hh
  exact hh

def complete (n : ℕ) (d e : ℝ) (s : Bool) : Fin 3 → ℝ :=
  let q := Real.sqrt (4*d^2*e^2 - 16 * (n:ℝ)^2)
  ![d,e,Real.sqrt (d^2 + e^2 - (if s then q else -q))]

theorem completion (hb : 0 < b 2) (hH : Heron.H b = 16 * (n:ℝ)^2) :
    ∃ s : Bool, complete n (b 0) (b 1) s = b := by
  let z := (b 0)^2 + (b 1)^2 - (b 2)^2
  let q := Real.sqrt (4*(b 0)^2*(b 1)^2 - 16 * (n:ℝ)^2)
  have h : 4*(b 0)^2*(b 1)^2 - 16 * (n:ℝ)^2 = z^2 := by
    rw [Lengths.heron_formula] at hH
    unfold z
    linarith
  have hq : z^2 = q^2 := by
    unfold q
    rw [h,Real.sq_sqrt (sq_nonneg _)]
  have hs : ∃ s : Bool, (if s then q else -q) = z := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hq with e|e
    · exact ⟨true,e.symm⟩
    · exact ⟨false,e.symm⟩
  obtain ⟨s,he⟩ := hs
  refine ⟨s,?_⟩
  funext i
  fin_cases i
  · rfl
  · rfl
  · change Real.sqrt ((b 0)^2+(b 1)^2-(if s then q else -q)) = b 2
    rw [he,show (b 0)^2+(b 1)^2-z = (b 2)^2 by unfold z; ring,Real.sqrt_sq hb.le]

abbrev TargetCode (n : ℕ) := Bool × ↥(pairs n)

def candidate (x : Fin 3 → ℝ) (a : TargetCode n) : Fin 3 → ℝ :=
  let t (i : Fin 2) := ∑ j, ((a.2.val i j).val : ℝ) * x j
  complete n (t 0) (t 1) a.1

theorem targets_cover (h : ValidShape n x b) :
    ∃ a : TargetCode n, candidate x a = b := by
  obtain ⟨hn,hx,hb,T,ts,F,ha,hy,hd,hu,hcov,hc,ht⟩ := h
  have hT : T.Pos := by unfold Triangle.Pos; rw [hd]; exact_mod_cast hn
  have hO (j : Fin n) : (ts j).Pos := by unfold Triangle.Pos; rw [hu j]; exact one_pos
  have hm := (covers_iff_matched hT hO).mp hcov
  obtain ⟨M,hr,_,htot,hpos,hM⟩ := boundary_sharp T ts (sqSides x) F hc hT hO hm
  have hH : Heron.H b = 16*(n:ℝ)^2 := by
    rw [Lengths.heron_triangle T b (ht 0) (ht 1) (ht 2),hd]
  obtain ⟨s,hs⟩ := completion (hb 2) hH
  have hle (i j) : M i j ≤ n :=
    (Finset.single_le_sum (f := M i) (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)).trans (hr i)
  let A : Rows n := fun i j => ⟨M i.castSucc j,Nat.lt_succ_of_le (hle _ _)⟩
  have ha' : A ∈ pairs n := by
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _,?_⟩
    rw [Fin.sum_univ_two]
    rw [Fin.sum_univ_three] at htot
    change (∑ j, M 0 j) + (∑ j, M 1 j) ≤ n+1
    have h2 := hpos 2
    omega
  have he (i) : ∑ j, (M i j : ℝ) * x j = b i := by
    have hl (j) : x j = Real.sqrt (2 * sqSides x j) := by
      rw [sqSides,show 2 * ((x j)^2/2) = (x j)^2 by ring,Real.sqrt_sq (hx j).le]
    calc
      _ = Real.sqrt 2 * ∑ j, (M i j : ℝ) * Real.sqrt (sqSides x j) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun j _ => ?_
        conv => lhs; rw [hl j,Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 2)]
        exact mul_left_comm _ _ _
      _ = b i := by
        rw [hM,← Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 2),← ht,Real.sqrt_sq (hb i).le]
  refine ⟨(s,⟨A,ha'⟩),?_⟩
  change complete n (∑ j, (M 0 j : ℝ) * x j) (∑ j, (M 1 j : ℝ) * x j) s = b
  rw [he,he,hs]

theorem target_codes (n : ℕ) : Fintype.card (TargetCode n) ≤ 2 * (n+7).choose 6 := by
  rw [Fintype.card_prod,Fintype.card_bool,Fintype.card_coe]
  exact Nat.mul_le_mul_left _ (pairs_le _)

end Layout

theorem targets_bound (n : ℕ) (x : Fin 3 → ℝ) :
    {b | ValidShape n x b}.Finite ∧
    {b | ValidShape n x b}.ncard ≤ 2 * (n+7).choose 6 :=
  Layout.size (Layout.candidate (n:=n) x) (fun _ h => Layout.targets_cover h) (Layout.target_codes n)

theorem all_layouts (n : ℕ) (x : Fin 3 → ℝ) :
    (⋃ b, layouts n x b).Finite ∧
    (⋃ b, layouts n x b).ncard ≤ 4 * (n+7).choose 6 * count n := by
  apply Layout.size (fun a : Layout.TargetCode n × Bool × Plan n =>
    Layout.build x (Layout.candidate x a.1) a.2.2 a.2.1)
  · intro w hw
    obtain ⟨b,hb⟩ := Set.mem_iUnion.mp hw
    obtain ⟨a,rfl⟩ := Layout.targets_cover ((layouts_nonempty _ _ _).mp ⟨w,hb⟩)
    obtain ⟨p,s,h⟩ := Layout.represent hb
    exact ⟨(a,s,p),h⟩
  · rw [Fintype.card_prod,Fintype.card_prod (α := Bool) (β := Plan n),Fintype.card_bool,card_plan,← count]
    refine (Nat.mul_le_mul_right _ (Layout.target_codes n)).trans ?_
    exact le_of_eq (by ring)

theorem all_positive_layouts (n : ℕ) (x : Fin 3 → ℝ) :
    (⋃ b, rightward n x b).Finite ∧
    (⋃ b, rightward n x b).ncard ≤ 2 * (n+7).choose 6 * count n := by
  apply Layout.size (fun a : Layout.TargetCode n × Plan n =>
    Layout.build x (Layout.candidate x a.1) a.2 true)
  · intro w hw
    obtain ⟨b,hb⟩ := Set.mem_iUnion.mp hw
    obtain ⟨a,rfl⟩ := Layout.targets_cover ((layouts_nonempty _ _ _).mp ⟨w,hb.1⟩)
    obtain ⟨p,h⟩ := Layout.represent_pos hb
    exact ⟨(a,p),h⟩
  · rw [Fintype.card_prod,card_plan,← count]
    exact Nat.mul_le_mul_right _ (Layout.target_codes n)

/-- Finite test for a prescribed normalized tile, without a prescribed target. -/
theorem prescribed_tile (n : ℕ) (x : Fin 3 → ℝ) :
    (∃ b, ValidShape n x b) ↔
    ∃ (a : Layout.TargetCode n) (p : Plan n) (s : Bool),
      let b := Layout.candidate x a
      DecodedShape n x b p (shapeR x b s) := by
  constructor
  · rintro ⟨b,h⟩
    obtain ⟨a,rfl⟩ := Layout.targets_cover h
    exact ⟨a,(fixed_shapes _ _ _).mp h⟩
  · rintro ⟨a,p,s,h⟩
    exact ⟨Layout.candidate x a,(fixed_shapes _ _ _).mpr ⟨p,s,h⟩⟩

end EP634.Code
end
