import EP634.Primitive
import EP634.FanIdentities
import EP634.FanLink
import EP634.FanCandidates
import EP634.FanFoldSquare

/-! The complete geometric reduction, before choosing a finite list
for the similar branch and a parametrization for the folds. -/
noncomputable section
open scoped Classical
namespace EP634.Fan
open Code Structure Heron

variable {n : ℕ} {x b : Shape}

def residual (n : ℕ) : Finset (Shape × Shape) := ratPairs n ∪ sixPairs n

theorem residual_valid (h : (x,b) ∈ residual n) : ValidShape n x b := by
  rcases Finset.mem_union.mp h with h|h
  · exact rat_valid h
  · exact six_valid h

theorem residual_bound (n : ℕ) :
    (residual n).card ≤ 1674992 + 3024*(n+3).choose 3 :=
  (Finset.card_union_le _ _).trans (Nat.add_le_add (rat_bound _) (six_bound _))

def foldData (n : ℕ) (x b : Shape) : Prop :=
  (∃ l : ℕ, n = 2*l^2) ∧ ∃ (a y : Shape) (e f : Equiv.Perm (Fin 3)),
    (∀ i, 0 < a i) ∧ (∑ i, a i) = Real.pi ∧
    (∃ s : ℝ, 0 < s ∧ ∀ i, x i = s * Real.sin (a i)) ∧
    (∃ s : ℝ, 0 < s ∧ ∀ i, b i = s * Real.sin (y i)) ∧
    relation (family .fold) (a (e 0)) (a (e 1)) (a (e 2)) ∧
    ∀ i, y (f i) = target .fold (a (e 0)) (a (e 1)) (a (e 2)) i

theorem reduction (h : ValidShape n x b) :
    Rep.Similar n x b ∨ foldData n x b ∨ (x,b) ∈ residual n := by
  obtain ⟨a,y,hp,hq,ha,hy,⟨I⟩,hx,hb⟩ := evidence h
  have hpos (i) := (hp i).1
  rcases corner_bound I hpos ha hy with hc | hc
  · rcases partition I hpos (fun i => (hq i).1) ha hy hc with he|⟨k,e,f,he,ht⟩
    · exact .inl (similar_of_match h he hx hb)
    right
    by_cases hu : k = .fold ∧ ∃ l : ℕ, n=2*l^2
    · obtain ⟨rfl,h2⟩ := hu
      exact .inl ⟨h2,a,y,e,f,hpos,ha,hx,hb,he,ht⟩
    obtain ⟨m,hm,t,s,hs,hx',hz⟩ := boundary_root h hpos ha hy hx hb k e f he ht
    exact .inr (Finset.mem_union_right _ (six_mem h k (fun hf h2 => hu ⟨hf,h2⟩)
      m hm e t s hs hx' hz f a y hpos ha hx hb ht))
  · exact .inr (.inr (Finset.mem_union_left _ (rat_mem h I hy hc hx hb)))

def exceptional (n : ℕ) : Prop := ∃ k : ℕ, 0 < k ∧ (n = k^2 ∨ n = 2*k^2)

def finiteList (n : ℕ) : Finset (Shape × Shape) :=
  if ∃ k : ℕ, n=k^2 then residual n else Rep.list n ∪ residual n

theorem finiteList_valid (h : (x,b) ∈ finiteList n) : ValidShape n x b := by
  unfold finiteList at h
  split at h
  · exact residual_valid h
  next he =>
    rcases Finset.mem_union.mp h with h|h
    · exact ((Rep.list_iff he x b).mp h).1
    · exact residual_valid h

theorem standard_of_similar (h : Rep.Similar n x b) (hs : ∃ k : ℕ, n=k^2) : standard n x b := by
  obtain ⟨k,rfl⟩ := hs
  obtain ⟨e,he⟩ := h
  exact ⟨k,e,rfl,fun i => by rw [he,Nat.cast_pow,Real.sqrt_sq (by positivity)]⟩

theorem main_cases (h : ValidShape n x b) :
    standard n x b ∨ foldData n x b ∨ (x,b) ∈ finiteList n := by
  rcases reduction h with hs|hf|hr
  · by_cases he : ∃ k : ℕ, n=k^2
    · exact Or.inl (standard_of_similar hs he)
    right; right
    rw [finiteList,if_neg he]
    exact Finset.mem_union_left _ ((Rep.list_iff he x b).mpr ⟨h,hs⟩)
  · exact .inr (.inl hf)
  · right; right
    unfold finiteList
    split
    · exact hr
    · exact Finset.mem_union_right _ hr

theorem occurs {n : ℕ} (h : exceptional n) : OrdinaryTiling n := by
  obtain ⟨k,hk,hk'⟩ := h
  obtain h|h := hk'
  · rw [h]
    exact (ordinary_iff _).mpr (Plane.tileable_square hk)
  · rw [h]
    exact (ordinary_shapes _).mpr ⟨_,_,twice_shapes hk (t:=1) one_pos⟩

theorem outside (hne : ¬exceptional n) (x b : Shape) :
    (x,b) ∈ finiteList n ↔ ValidShape n x b := by
  refine ⟨finiteList_valid,fun h => ?_⟩
  have hn := h.1
  rcases main_cases h with ⟨k,_,rfl,_⟩ | ⟨⟨k,rfl⟩,_⟩ | hh
  · exact (hne ⟨k,Nat.pos_of_ne_zero (fun h0 => by simp [h0] at hn),Or.inl rfl⟩).elim
  · exact (hne ⟨k,Nat.pos_of_ne_zero (fun h0 => by simp [h0] at hn),Or.inr rfl⟩).elim
  · exact hh

theorem count_iff (n : ℕ) :
    OrdinaryTiling n ↔ exceptional n ∨ (finiteList n).Nonempty := by
  constructor
  · intro h
    by_cases he : exceptional n
    · exact .inl he
    obtain ⟨x,b,hx⟩ := (ordinary_shapes n).mp h
    exact .inr ⟨_,(outside he x b).mpr hx⟩
  · rintro (he|⟨⟨x,b⟩,hz⟩)
    · exact occurs he
    · exact (ordinary_shapes n).mpr ⟨x,b,finiteList_valid hz⟩

def tiles (n : ℕ) := {x : Shape | ∃ b, ValidShape n x b}
def targets (n : ℕ) := {b : Shape | ∃ x, ValidShape n x b}

theorem tiles_infinite (n : ℕ) : (tiles n).Infinite ↔ exceptional n := by
  constructor
  · intro hi
    by_contra he
    apply hi
    refine ((finiteList n).finite_toSet.image Prod.fst).subset ?_
    rintro x ⟨b,h⟩
    exact ⟨(x,b),(outside he x b).mpr h,rfl⟩
  · rintro ⟨k,hk,h|h⟩
    · rw [h]; exact square_infinite hk
    · rw [h]; exact twice_infinite hk

theorem targets_infinite (n : ℕ) : (targets n).Infinite ↔ exceptional n := by
  constructor
  · intro hi
    by_contra he
    apply hi
    refine ((finiteList n).finite_toSet.image Prod.snd).subset ?_
    rintro b ⟨x,h⟩
    exact ⟨(x,b),(outside he x b).mpr h,rfl⟩
  · rintro ⟨k,hk,h|h⟩
    · rw [h]; exact square_targets_infinite hk
    · rw [h]; exact twice_targets_infinite hk

end EP634.Fan
end
