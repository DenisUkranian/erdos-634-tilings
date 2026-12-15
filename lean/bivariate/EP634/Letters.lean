import EP634.SmallBase
import EP634.Canonical
import EP634.Palettes

/-! A parent slot and a single handedness bit determine the distance indices.
No shape parameters besides the twelve scalar entries are needed. -/
namespace EP634.Code
open EP634.Plane
variable {n : ℕ}

def side (f : Bool) (r : Fin 3) : Fin 3 :=
  if f then ![1,0,2] r else ![2,0,1] r

def parentPair (f : Option Bool) (r : Fin 3) : Fin 3 × Fin 3 :=
  match f with
  | none => ![(0,2),(2,1),(1,0)] r
  | some _ => ![(0,1),(1,2),(2,0)] r

def parentSide (f : Option Bool) (r : Fin 3) : Fin 6 :=
  match f with
  | none => ![4,3,5] r
  | some b => Fin.castAdd 3 (side b r)

def nxt (r : Fin 3) : Fin 3 := ![1,2,0] r

def tag (f : Option Bool) (l : Letter) : Tag :=
  let s := l.2.1
  let r := l.2.2.1
  (parentPair f l.1, parentSide f l.1, side s r, side s (nxt r),
    side s (nxt (nxt r)), l.2.2.2, r)

def state (F : Fin n → Bool) : Option (Fin n) → Option Bool := Option.map F

noncomputable section

def six (T : Triangle) (z : Fin 3 → ℝ) : Fin 6 → ℝ :=
  ![z 0,z 1,z 2, dist2 T.b T.c, dist2 T.c T.a, dist2 T.a T.b]

def data (T : Triangle) (z : Fin 3 → ℝ) : Key → ℝ
  | .inl i => ![T.b.1,T.c.1,T.c.2] i
  | .inr (.inl j) => z j
  | .inr (.inr k) => invEdge (six T z k)

theorem start_data (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (ha : T.a = (0,0)) (hb : T.b.2 = 0) :
    root (data T z) = faces T ts none := by
  change ((0,0),(T.b.1,0),(T.c.1,T.c.2)) = (T.a,T.b,T.c)
  rw [← ha,← hb]

private theorem six_side (T : Triangle) (z : Fin 3 → ℝ) (i : Fin 3) :
    six T z (Fin.castAdd 3 i) = z i := by fin_cases i <;> rfl

private theorem lengths (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (F : Fin n → Bool) (hc : ∀ i, Canon (ts i) z (F i)) (j : Fin n) (r : Fin 3) :
    dist2 (src T ts (some j,r)) (dst T ts (some j,r)) = z (side (F j) r) := by
  have h := hc j
  unfold Canon Triangle.sides at h
  cases hf : F j <;> rw [hf] at h <;> simp only [Bool.false_eq_true,if_true,if_false,
    Prod.mk.injEq] at h
  all_goals
    fin_cases r
    · exact h.2.2
    · exact h.1
    · exact h.2.1

private theorem parent_data (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (F : Fin n → Bool) (hc : ∀ i, Canon (ts i) z (F i)) (p : Slot n) :
    vertex (faces T ts p.1) (parentPair (state F p.1) p.2).1 = src T ts p ∧
    vertex (faces T ts p.1) (parentPair (state F p.1) p.2).2 = dst T ts p ∧
    dist2 (src T ts p) (dst T ts p) = six T z (parentSide (state F p.1) p.2) := by
  rcases p with ⟨_ | j,r⟩
  · fin_cases r <;> exact ⟨rfl,rfl,dist2_swap _ _⟩
  · refine ⟨?_,?_,(lengths T ts z F hc j r).trans (six_side T z _).symm⟩
    all_goals fin_cases r <;> rfl

private theorem det_cycle (a b c : Point) : det b c a = det a b c := by unfold det; ring

private theorem next_data (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (F : Fin n → Bool) (hc : ∀ i, Canon (ts i) z (F i))
    (hd : ∀ i, det (ts i).a (ts i).b (ts i).c = 1) (j : Fin n) (r : Fin 3) :
    let c := src T ts (some j,r)
    let a := dst T ts (some j,r)
    ∃ d : Point, det c a d = 1 ∧ turn r c a d = trip (ts j) ∧
       dist2 a d = z (side (F j) (nxt r)) ∧
       dist2 d c = z (side (F j) (nxt (nxt r))) := by
  have h := lengths T ts z F hc j
  have h1 : det (ts j).b (ts j).c (ts j).a = 1 := (det_cycle _ _ _).trans (hd j)
  have h2 : det (ts j).c (ts j).a (ts j).b = 1 := (det_cycle _ _ _).trans h1
  fin_cases r
  · exact ⟨(ts j).c,hd j,rfl,h 1,h 2⟩
  · exact ⟨(ts j).a,h1,rfl,h 2,h 0⟩
  · exact ⟨(ts j).b,h2,rfl,h 0,h 1⟩

theorem one_letter (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (F : Fin n → Bool) (hc : ∀ i, Canon (ts i) z (F i))
    (hd : ∀ i, det (ts i).a (ts i).b (ts i).c = 1)
    (p : Slot n) (hne : src T ts p ≠ dst T ts p) (j : Fin n) (r : Fin 3)
    (he : src T ts p = dst T ts (some j,r))
    (hl : line (src T ts p) (dst T ts p) =
      line (src T ts (some j,r)) (dst T ts (some j,r))) :
    ∃ l : Letter, l.1 = p.2 ∧ state F (some j) = some l.2.1 ∧
      trip (ts j) = step (data T z) (tag (state F p.1) l) (faces T ts p.1) := by
  obtain ⟨hi,hk,hP⟩ := parent_data T ts z F hc p
  have hU := lengths T ts z F hc j r
  obtain ⟨d,hdet,htr,hv,hw⟩ := next_data T ts z F hc hd j r
  rw [he] at hne hl hi hP
  obtain ⟨s,hs,ht⟩ := hinge_exists hne hl hdet
  refine ⟨(p.2,F j,r,s),rfl,rfl,?_⟩
  simp only [tag,step,data,hi,hk,← hP,six_side,← hU,← hv,← hw,← hs,← ht]
  exact htr.symm

end
end EP634.Code
