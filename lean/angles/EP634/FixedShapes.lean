import EP634.SlimIff
import EP634.Ordinary
import EP634.ShapeLengths
import EP634.TernaryPlan

/-!
# All normalized arrangements for two prescribed side triples

Side lengths include the common factor √2. The geometry definition uses
closed coverage and disjoint interiors. Its finite test uses a plan, one
sign and elementary arithmetic on those six lengths.
-/
noncomputable section
namespace EP634.Code
open EP634.Plane EP634.Plane.Poly

def sqSides (x : Fin 3 → ℝ) (i : Fin 3) : ℝ := (x i)^2 / 2

def ValidShape (n : ℕ) (x b : Fin 3 → ℝ) : Prop :=
  0 < n ∧ (∀ i, 0 < x i) ∧ (∀ i, 0 < b i) ∧
    ∃ (T : Triangle) (ts : Fin n → Triangle) (F : Fin n → Bool),
      T.a = (0,0) ∧ T.b.2 = 0 ∧ det T.a T.b T.c = (n:ℝ) ∧
      (∀ i, det (ts i).a (ts i).b (ts i).c = 1) ∧ Covers T ts ∧
      (∀ i, Canon (ts i) (sqSides x) (F i)) ∧
      ∀ i, (b i)^2 = 2 * six T (sqSides x) (Fin.natAdd 3 i)

def shapeR (x b : Fin 3 → ℝ) (s : Bool) : Fin 7 → ℝ :=
  let v := Fin.append x b
  let q := Real.sqrt ((∏ i, v i)^2 / 2)
  ![(v 0)⁻¹, (v 1)⁻¹, (v 2)⁻¹, (v 3)⁻¹, (v 4)⁻¹, (v 5)⁻¹, if s then q else -q]

def shapeRaw {n : ℕ} (p : Plan n) (r : Fin 7 → ℝ) : Slim.Key n → ℝ :=
  raw (List.ofFn (expand tag (planTicket p))) (seven n r)

def DecodedShape (n : ℕ) (x b : Fin 3 → ℝ) (p : Plan n) (r : Fin 7 → ℝ) : Prop :=
  0 < n ∧ (∀ i, 0 < x i) ∧ (∀ i, 0 < b i) ∧
    let w := shapeRaw p r
    Slim.form w = 0 ∧
    (∀ i, ∃ f, Canon (tile (Slim.unpack w) i) (sqSides x) f) ∧
    ∀ i, (b i)^2 = 2 * six (target (Slim.unpack w)) (sqSides x) (Fin.natAdd 3 i)

variable {n : ℕ} {x b : Fin 3 → ℝ}

theorem shape_data (hn : 0 < n) (hx : ∀ i, 0 < x i) (hb : ∀ i, 0 < b i)
    (T : Triangle) (ts : Fin n → Triangle) (F : Fin n → Bool)
    (ha : T.a = (0,0)) (hy : T.b.2 = 0) (hd : det T.a T.b T.c = (n:ℝ))
    (hu : ∀ i, det (ts i).a (ts i).b (ts i).c = 1)
    (hc : ∀ i, Canon (ts i) (sqSides x) (F i))
    (ht : ∀ i, (b i)^2 = 2 * six T (sqSides x) (Fin.natAdd 3 i)) :
    ∃ s : Bool, seven n (shapeR x b s) = data T (sqSides x) := by
  obtain ⟨r,hr⟩ := exists_seven T ts (sqSides x) F hn ha hy hd hu hc
  let v := Fin.append x b
  have hv (i) : 0 < v i ∧ (v i)^2 = 2 * six T (sqSides x) i := by
    refine Fin.addCases (m:=3) (n:=3) ?_ ?_ i
    · intro k
      rw [show v (Fin.castAdd 3 k) = x k from Fin.append_left _ _ _]
      refine ⟨hx k,?_⟩
      rw [show six T (sqSides x) (Fin.castAdd 3 k) = sqSides x k by fin_cases k <;> rfl]
      unfold sqSides
      ring
    · intro k
      rw [show v (Fin.natAdd 3 k) = b k from Fin.append_right _ _ _]
      exact ⟨hb k,ht k⟩
  have hi (i : Fin 6) : r (Fin.castAdd 1 i) = (v i)⁻¹ := by
    have he : r (Fin.castAdd 1 i) = invEdge (six T (sqSides x) i) :=
      congrFun hr (.inr (.inr i))
    rw [he,invEdge,← (hv i).2,Real.sqrt_sq (hv i).1.le]
  have hprod (i : Fin 6) : r (Fin.castAdd 1 i) * v i = 1 := by
    rw [hi,inv_mul_cancel₀ (hv i).1.ne']
  have h5 : 2 * sevenX r ^ 2 * r 5 ^ 2 = 1 := by
    have hX : sevenX r = T.b.1 := congrFun hr (.inl 0)
    have hsq := (hv 5).2.symm
    change 2 * dist2 T.a T.b = (v 5)^2 at hsq
    have hr5 : r 5 * v 5 = 1 := hprod 5
    simp [dist2,ha,hy] at hsq
    rw [hX,hsq, mul_comm,← mul_pow,hr5,one_pow]
  let q := Real.sqrt ((∏ i, v i)^2 / 2)
  have hq : (r 6)^2 = q^2 := by
    unfold q
    rw [Real.sq_sqrt (by positivity)]
    linarith [Lengths.last_factor r v hprod h5]
  have hs : ∃ s : Bool, r 6 = if s then q else -q := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hq with e|e
    · exact ⟨true,e⟩
    · exact ⟨false,e⟩
  obtain ⟨s,hs⟩ := hs
  have hre : r = shapeR x b s := by
    funext i
    fin_cases i
    · exact hi 0
    · exact hi 1
    · exact hi 2
    · exact hi 3
    · exact hi 4
    · exact hi 5
    · exact hs
  exact ⟨s,hre ▸ hr⟩

theorem encode_shape (hn : 0 < n) (hx : ∀ i, 0 < x i) (hb : ∀ i, 0 < b i)
    (T : Triangle) (ts : Fin n → Triangle) (F : Fin n → Bool)
    (ha : T.a = (0,0)) (hy : T.b.2 = 0) (hd : det T.a T.b T.c = (n:ℝ))
    (hu : ∀ i, det (ts i).a (ts i).b (ts i).c = 1) (hcov : Covers T ts)
    (hc : ∀ i, Canon (ts i) (sqSides x) (F i))
    (ht : ∀ i, (b i)^2 = 2 * six T (sqSides x) (Fin.natAdd 3 i)) :
    ∃ (p : Plan n) (s : Bool) (e : Equiv.Perm (Fin n)),
      shapeRaw p (shapeR x b s) = Slim.pack T (ts ∘ e) ∧
      DecodedShape n x b p (shapeR x b s) := by
  have hT : T.Pos := by unfold Triangle.Pos; rw [hd]; exact_mod_cast hn
  have hO (j : Fin n) : (ts j).Pos := by unfold Triangle.Pos; rw [hu j]; exact one_pos
  have hm := (covers_iff_matched hT hO).mp hcov
  obtain ⟨s,hs⟩ := shape_data hn hx hb T ts F ha hy hd hu hc ht
  obtain ⟨p,e,he⟩ := travel_plan T ts (sqSides x) F hc hT hO hu hm ha hy
  let u := ts ∘ e
  have hraw : shapeRaw p (shapeR x b s) = Slim.pack T u := by
    rw [shapeRaw,hs]
    funext key
    rcases key with j | ⟨i,j⟩
    · rfl
    · simp only [raw,he]
      rfl
  have h1 : target (Slim.unpack (Slim.pack T u)) = T := by
    change Triangle.mk (0,0) (T.b.1,0) (T.c.1,T.c.2) = T
    rw [← ha, ← hy]
  have h2 : tile (Slim.unpack (Slim.pack T u)) = u := rfl
  refine ⟨p,s,e,hraw,hn,hx,hb,?_⟩
  dsimp only
  rw [hraw,Slim.form_iff hn,h1,h2]
  refine ⟨⟨hd,fun i => hu (e i),fun i j => canon_congruent (hc (e i)) (hc (e j)),?_⟩,
    fun i => ⟨F (e i),hc (e i)⟩,ht⟩
  intro H
  exact (Fintype.sum_equiv e (fun j => boundary H (u j))
    (fun j => boundary H (ts j)) (fun _ => rfl)).trans (hm H)

theorem DecodedShape.valid {p : Plan n} {r : Fin 7 → ℝ}
    (h : DecodedShape n x b p r) : ValidShape n x b := by
  obtain ⟨hn,hx,hb,hform,hc,ht⟩ := h
  obtain ⟨hd,hu,_,hm⟩ := (Slim.form_iff hn _).mp hform
  choose F hF using hc
  let w := Slim.unpack (shapeRaw p r)
  have hT : (target w).Pos := by
    change 0 < Slim.area2 (target (Slim.unpack (shapeRaw p r)))
    rw [hd]
    exact_mod_cast hn
  have ho (i) : (tile w i).Pos := by
    change 0 < Slim.area2 (tile (Slim.unpack (shapeRaw p r)) i)
    rw [hu]
    exact one_pos
  exact ⟨hn,hx,hb,target w,tile w,F,rfl,rfl,hd,hu,(covers_iff_matched hT ho).mpr hm,hF,ht⟩

theorem fixed_shapes (n : ℕ) (x b : Fin 3 → ℝ) :
    ValidShape n x b ↔ ∃ (p : Plan n) (s : Bool), DecodedShape n x b p (shapeR x b s) := by
  constructor
  · rintro ⟨hn,hx,hb,T,ts,F,ha,hy,hd,hu,hcov,hc,ht⟩
    obtain ⟨p,s,_,_,h⟩ := encode_shape hn hx hb T ts F ha hy hd hu hcov hc ht
    exact ⟨p,s,h⟩
  · rintro ⟨_,_,h⟩
    exact h.valid

theorem ordinary_shapes (n : ℕ) : OrdinaryTiling n ↔ ∃ x b, ValidShape n x b := by
  rw [ordinary_iff]
  constructor
  · intro h
    obtain ⟨T,ts,z,F,ha,hy,hd,hu,_,hm,hc⟩ := canonical h
    have hT : T.Pos := by unfold Triangle.Pos; rw [hd]; exact_mod_cast h.1
    have ho (i) : (ts i).Pos := by unfold Triangle.Pos; rw [hu i]; exact one_pos
    let k : Fin n := ⟨0,h.1⟩
    let x := fun i => Real.sqrt (2 * z i)
    let b := fun i : Fin 3 => Real.sqrt (2 * six T z (Fin.natAdd 3 i))
    have hz (i) : 0 < 2 * z i :=
      mul_pos (by norm_num) (Lengths.canon_pos (ho k) (hc k) i)
    have ht (i : Fin 3) : 0 < 2 * six T z (Fin.natAdd 3 i) := by
      obtain ⟨h3,h4,h5⟩ := Lengths.pos T hT
      refine mul_pos (by norm_num) ?_
      fin_cases i <;> first | exact h3 | exact h4 | exact h5
    have he : sqSides x = z := by
      funext i
      rw [sqSides,show x i = Real.sqrt (2 * z i) from rfl,Real.sq_sqrt (hz i).le]
      ring
    refine ⟨x,b,h.1,fun i => Real.sqrt_pos_of_pos (hz i),fun i => Real.sqrt_pos_of_pos (ht i),
      T,ts,F,ha,hy,hd,hu,(covers_iff_matched hT ho).mpr hm,?_⟩
    rw [he]
    exact ⟨hc,fun i => Real.sq_sqrt (ht i).le⟩
  · rintro ⟨x,b,hn,_,_,T,ts,F,_,_,hd,hu,hcov,hc,_⟩
    have hT : T.Pos := by unfold Triangle.Pos; rw [hd]; exact_mod_cast hn
    have ho (i) : (ts i).Pos := by unfold Triangle.Pos; rw [hu i]; exact one_pos
    exact ⟨hn,T,ts,hT,ho,fun i j => canon_congruent (hc i) (hc j),hcov⟩

end EP634.Code
end
