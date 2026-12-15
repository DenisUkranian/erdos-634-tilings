import EP634.Letters
import EP634.Equivalence

/-!
# Boundary counts for arbitrary endpoint-matched dissections

Every tile edge on a supporting line of the target points forward along
that line. Test the matching permutation by the coordinate along the
line to obtain the usual boundary equations. Each tile contributes a
subpermutation matrix, even if two or three lengths are equal.
-/

noncomputable section
open scoped Classical
namespace EP634.Code
open EP634.Plane

namespace BM

private def rotate (t : Triangle) : Triangle := ⟨t.b,t.c,t.a⟩

private def face (t : Triangle) (f : Bool) : Fin 3 → Triangle :=
  if f then ![rotate t,t,rotate (rotate t)] else ![rotate t,rotate (rotate t),t]

private def axis (t : Triangle) (f : Bool) (i : Fin 3) : Line :=
  line (face t f i).a (face t f i).b

private def count (T t : Triangle) (f : Bool) (i j : Fin 3) : ℕ :=
  if axis t f j = axis T false i then 1 else 0

private theorem cyclic (a b c : Point) : det b c a = det a b c := by
  unfold det
  ring

private theorem face_pos {t : Triangle} (ht : t.Pos) (f : Bool) (i : Fin 3) :
    (face t f i).Pos := by
  have h1 : 0 < det t.b t.c t.a := by rw [cyclic t.a]; exact ht
  have h2 : 0 < det t.c t.a t.b := by rw [cyclic t.b]; exact h1
  cases f <;> fin_cases i <;> first | exact ht | exact h1 | exact h2

private theorem face_closed {t : Triangle} (ht : t.Pos) (f : Bool) (i : Fin 3) :
    t.Closed (face t f i).c := by
  have ha : t.Closed t.a :=
    ⟨by simp [det,mul_comm],by rw [cyclic t.a]; exact ht.le,by simp [det,mul_comm]⟩
  have hb : t.Closed t.b :=
    ⟨by simp [det,mul_comm],by simp [det,mul_comm],by rw [cyclic t.b,cyclic t.a]; exact ht.le⟩
  have hc : t.Closed t.c :=
    ⟨ht.le,by simp [det,mul_comm],by simp [det,mul_comm]⟩
  cases f <;> fin_cases i <;> first | exact ha | exact hb | exact hc

private theorem line_ne {a b c : Point} (h : 0 < det a b c) : line a b ≠ line b c := by
  intro he
  have : c ∈ line a b := by rw [he]; simp [line,det,mul_comm]
  exact h.ne' this

private theorem axis_inj {t : Triangle} (ht : t.Pos) (f : Bool) :
    Function.Injective (axis t f) := by
  have hab := line_ne (show 0 < det t.a t.b t.c from ht)
  have hbc := line_ne (show 0 < det t.b t.c t.a by rw [cyclic t.a]; exact ht)
  have hca := line_ne (show 0 < det t.c t.a t.b by rw [cyclic t.b,cyclic t.a]; exact ht)
  intro i j he
  cases f <;> fin_cases i <;> fin_cases j <;> first
    | rfl | exact (hab he).elim | exact (hbc he).elim | exact (hca he).elim | exact (hab he.symm).elim
    | exact (hbc he.symm).elim | exact (hca he.symm).elim

private theorem face_len {t : Triangle} {z : Fin 3 → ℝ} {f : Bool}
    (h : Canon t z f) (i : Fin 3) : dist2 (face t f i).a (face t f i).b = z i := by
  unfold Canon Triangle.sides at h
  cases f <;> simp only [Bool.false_eq_true,if_true,if_false,Prod.mk.injEq] at h
  all_goals fin_cases i <;> first | exact h.1 | exact h.2.1 | exact h.2.2

private theorem target_len (T : Triangle) (z : Fin 3 → ℝ) (i : Fin 3) :
    dist2 (face T false i).a (face T false i).b = six T z (Fin.natAdd 3 i) := by
  fin_cases i <;> rfl

private theorem one_hit (f : Fin 3 → Line) (hf : Function.Injective f) (L : Line) :
    (∑ j, (if f j = L then 1 else 0 : ℕ)) ≤ 1 := by
  by_cases h : ∃ j, f j = L
  · obtain ⟨j,rfl⟩ := h
    simp [hf.eq_iff]
  · push_neg at h
    simp [h]

private def edgeR (H : Line → Point → ℝ) (x y : Point) :=
  H (line x y) x - H (line x y) y

private def valR (H : Line → Point → ℝ) (t : Triangle) :=
  edgeR H t.a t.b + edgeR H t.b t.c + edgeR H t.c t.a

private theorem valR_eq (H : Line → Point → ℝ) (t : Triangle) (f : Bool) :
    valR H t = ∑ j, edgeR H (face t f j).a (face t f j).b := by
  rw [Fin.sum_univ_three]
  cases f <;> simp [valR,face,rotate] <;> ring

private theorem edgeR_rev (H : Line → Point → ℝ) (a b : Point) :
    edgeR H b a = -edgeR H a b := by
  have hl : line b a = line a b := by
    ext p
    change det b a p = 0 ↔ det a b p = 0
    have h : det b a p = -det a b p := by unfold det; ring
    rw [h,neg_eq_zero]
  unfold edgeR
  rw [hl,neg_sub]

private theorem balance {n : ℕ} {T : Triangle} {ts : Fin n → Triangle}
    (hm : Matched T ts) (H : Line → Point → ℝ) :
    ∑ k, valR H (ts k) = valR H T := by
  obtain ⟨σ,hσ⟩ := (matched_iff_perm T ts).mp hm
  have hz : ∑ i : Slot n, edgeR H (src T ts i) (dst T ts i) = 0 := by
    unfold edgeR
    rw [Finset.sum_sub_distrib,sub_eq_zero]
    refine Fintype.sum_equiv σ _ _ (fun i => ?_)
    rw [(hσ i).2,(hσ i).1]
  rw [Fintype.sum_prod_type,Fintype.sum_option] at hz
  simp only [Fin.sum_univ_three] at hz
  change edgeR H T.a T.c + edgeR H T.c T.b + edgeR H T.b T.a +
    (∑ j, valR H (ts j)) = 0 at hz
  rw [edgeR_rev H T.c T.a,edgeR_rev H T.b T.c,edgeR_rev H T.a T.b] at hz
  unfold valR at *
  linarith


private def coord (a b : Point) (L : Line) (p : Point) : ℝ :=
  if L = line a b then
    ((a.1 - p.1)*(b.1 - a.1) + (a.2 - p.2)*(b.2 - a.2)) / Real.sqrt (dist2 a b)
  else 0

private theorem along {a b x y p : Point} (hab : a ≠ b) (hp : 0 ≤ det a b p)
    (hd : 0 < det x y p) (hl : line x y = line a b) :
    edgeR (coord a b) x y = Real.sqrt (dist2 x y) := by
  have hx : x ∈ line a b := by rw [← hl]; simp [line,det]
  have hy : y ∈ line a b := by rw [← hl]; simp [line,det,mul_comm]
  change det a b x = 0 at hx
  change det a b y = 0 at hy
  let d := (y.1 - x.1)*(b.1 - a.1) + (y.2 - x.2)*(b.2 - a.2)
  have hpar : (b.1-a.1)*(y.2-x.2) - (b.2-a.2)*(y.1-x.1) = 0 := by
    unfold det at hx hy
    linear_combination hy - hx
  have hproj : d * det a b p = dist2 a b * det x y p := by
    unfold d dist2 det
    unfold det at hx
    linear_combination
      ((p.1-x.1)*(b.1-a.1) + (p.2-x.2)*(b.2-a.2)) * hpar +
      ((y.1-x.1)*(b.1-a.1) + (y.2-x.2)*(b.2-a.2)) * hx
  have hpos := dist2_pos_ne hab
  have hsign : 0 < d := by
    by_contra! hk
    have := mul_nonpos_of_nonpos_of_nonneg hk hp
    rw [hproj] at this
    exact not_le_of_gt (mul_pos hpos hd) this
  have hsq : d^2 = dist2 a b * dist2 x y := by
    unfold d dist2
    linear_combination -((b.1-a.1)*(y.2-x.2) - (b.2-a.2)*(y.1-x.1)) * hpar
  have he := congrArg Real.sqrt hsq
  rw [Real.sqrt_sq hsign.le,Real.sqrt_mul hpos.le] at he
  unfold edgeR coord
  rw [if_pos hl,if_pos hl,← sub_div,div_eq_iff (Real.sqrt_pos.mpr hpos).ne']
  rw [mul_comm (Real.sqrt (dist2 x y)),← he]
  unfold d
  ring

private theorem face_inside {T : Triangle} {p : Point} (h : T.Closed p) (i : Fin 3) :
    0 ≤ det (face T false i).a (face T false i).b p := by
  fin_cases i <;> first | exact h.1 | exact h.2.1 | exact h.2.2

private def test (T : Triangle) (i : Fin 3) := coord (face T false i).a (face T false i).b

private theorem valR_count {T t : Triangle} (ht : T.Pos) (ho : t.Pos)
    (hsub : ∀ p, t.Closed p → T.Closed p) (f : Bool) (i : Fin 3) :
    valR (test T i) t =
      ∑ j, (count T t f i j : ℝ) * Real.sqrt (dist2 (face t f j).a (face t f j).b) := by
  rw [valR_eq _ t f]
  refine Finset.sum_congr rfl fun j _ => ?_
  by_cases h : axis t f j = axis T false i
  · rw [count,if_pos h,Nat.cast_one,one_mul]
    apply along _ (face_inside (hsub _ (face_closed ho f j)) i) (face_pos ho f j) h
    intro he
    have hn := face_pos ht false i
    unfold Triangle.Pos at hn
    rw [he] at hn
    simp [det] at hn
  · rw [count,if_neg h,Nat.cast_zero,zero_mul]
    unfold axis at h
    simp only [edgeR,test,coord,if_neg h,sub_zero]

private theorem valR_target {T : Triangle} (ht : T.Pos) (z : Fin 3 → ℝ) (i : Fin 3) :
    valR (test T i) T = Real.sqrt (six T z (Fin.natAdd 3 i)) := by
  rw [valR_count ht ht (fun _ h => h) false]
  simp [count,(axis_inj ht false).eq_iff,target_len T z]


private def hits (T : Triangle) (x y : Point) : ℕ :=
  ∑ i, if line x y = axis T false i then 1 else 0

private theorem limits {a b c x y z : Point} (ht : 0 < det a b c)
    (hx : 0 ≤ det c a x) (hy : 0 ≤ det b c y) (hz : 0 ≤ det a b z)
    (hd : 0 < det x y z) (hl : line x y = line a b) :
    y ∉ line c a ∧ x ∉ line b c := by
  have ha : a ∈ line x y := by rw [hl]; simp [line,det]
  have hb : b ∈ line x y := by rw [hl]; simp [line,det,mul_comm]
  change det x y a = 0 at ha
  change det x y b = 0 at hb
  have he : det x y c * det a b z = det x y z * det a b c := by
    unfold det at ha hb ⊢
    linear_combination
      ((b.1 - c.1)*(z.2 - c.2) - (b.2 - c.2)*(z.1 - c.1)) * ha +
      ((c.1 - a.1)*(z.2 - a.2) - (c.2 - a.2)*(z.1 - a.1)) * hb
  have hs : 0 < det x y c := by
    by_contra! hn
    have := mul_nonpos_of_nonpos_of_nonneg hn hz
    rw [he] at this
    exact not_le_of_gt (mul_pos hd ht) this
  constructor
  · change det c a y ≠ 0
    have h : det c a y - det c a x = det x y c := by
      unfold det at ha ⊢
      linear_combination -ha
    linarith
  · change det b c x ≠ 0
    have h : det b c x - det b c y = det x y c := by
      unfold det at hb ⊢
      linear_combination -hb
    linarith

private theorem axis_trichotomy (T : Triangle) (i j : Fin 3) :
    axis T false j = axis T false i ∨
      axis T false j = line (face T false i).b (face T false i).c ∨
      axis T false j = line (face T false i).c (face T false i).a := by
  fin_cases i <;> fin_cases j <;> first | exact .inl rfl | exact .inr (.inl rfl) | exact .inr (.inr rfl)

private theorem face_limits {T : Triangle} {x y z : Point} (ht : T.Pos)
    (hx : T.Closed x) (hy : T.Closed y) (hz : T.Closed z) (hd : 0 < det x y z)
    (i : Fin 3) (hl : line x y = axis T false i) :
    y ∉ line (face T false i).c (face T false i).a ∧
    x ∉ line (face T false i).b (face T false i).c := by
  apply limits (face_pos ht false i) _ _ (face_inside hz i) hd hl
  · fin_cases i <;> first | exact hx.1 | exact hx.2.1 | exact hx.2.2
  · fin_cases i <;> first | exact hy.1 | exact hy.2.1 | exact hy.2.2

private theorem all_inside {t T : Triangle} (ho : t.Pos)
    (hsub : ∀ p, t.Closed p → T.Closed p) :
    T.Closed t.a ∧ T.Closed t.b ∧ T.Closed t.c :=
  ⟨hsub _ (face_closed ho false 0),hsub _ (face_closed ho false 1),
    hsub _ (face_closed ho false 2)⟩

private theorem row_pos {T : Triangle} {z : Fin 3 → ℝ}
    {M : Fin 3 → Fin 3 → ℕ} (ht : T.Pos)
    (h : ∀ i, ∑ j, (M i j : ℝ) * Real.sqrt (z j) = Real.sqrt (six T z (Fin.natAdd 3 i)))
    (i : Fin 3) : 0 < ∑ j, M i j := by
  have hne : (face T false i).a ≠ (face T false i).b := by
    intro he
    have hn := face_pos ht false i
    unfold Triangle.Pos at hn
    rw [he] at hn
    simp [det] at hn
  have hp := Real.sqrt_pos.mpr (dist2_pos_ne hne)
  rw [target_len T z i,← h i] at hp
  by_contra! hbad
  have hz (j : Fin 3) : M i j = 0 :=
    Nat.eq_zero_of_le_zero ((Finset.single_le_sum (f := M i) (fun _ _ => Nat.zero_le _)
      (Finset.mem_univ j)).trans hbad)
  simp [hz] at hp

/- Choose a linear coordinate distinct on the three vertices of every
triangle. Each tile has just one middle vertex in this order. At any
boundary point choose the supporting side which does not terminate
there. V marks that supporting line and the lines whose ray going into
the supporting half-plane decreases in the side's coordinate direction.

At a tile vertex the change of V from the incoming to the outgoing
line pays for the exposed outgoing edge, with one unit charged to the
middle vertex when necessary. The same test on the target yields at
most two. This avoids any assumptions about edge-to-edge incidence. -/
private def g (r : ℝ) (p : Point) := p.1 + r*p.2

private def spread (r : ℝ) (t : Triangle) :=
  g r t.a ≠ g r t.b ∧ g r t.b ≠ g r t.c ∧ g r t.c ≠ g r t.a

private def w (r : ℝ) (u : Triangle) (x y : Point) :=
  (g r y-g r x)*(g r u.b - g r u.a)

private def mid (r : ℝ) (x y z : Point) : ℤ :=
  if 0 < (g r x - g r z)*(g r y-g r x) then 1 else 0

private def V (T : Triangle) (r : ℝ) (L : Line) (x : Point) : ℤ :=
  if ∃ i, let u := face T false i
          x ∈ axis T false i ∧ x ∉ line u.b u.c ∧
          (L = axis T false i ∨ ∃ q ∈ L, 0 < det u.a u.b q ∧ w r u x q < 0) then 1 else 0

private theorem distinct {r : ℝ} {T : Triangle} (h : spread r T) (i : Fin 3) :
    g r (face T false i).a ≠ g r (face T false i).b := by
  fin_cases i <;> first | exact h.1 | exact h.2.1 | exact h.2.2

private theorem same {x y z : Point} {u : Triangle} {r : ℝ} (hx : det u.a u.b x = 0)
    (hy : det u.a u.b y = 0) (hz : 0 ≤ det u.a u.b z) (hd : 0 < det x y z)
    (hu : g r u.a ≠ g r u.b) : 0 < w r u x y := by
  have he : det x y z * (g r u.b - g r u.a) = det u.a u.b z * (g r y - g r x) := by
    unfold det at hx hy ⊢
    unfold g
    linear_combination (z.1+r*z.2-y.1-r*y.2)*hx + (x.1+r*x.2-z.1-r*z.2)*hy
  have hh := mul_pos hd (sq_pos_of_ne_zero (sub_ne_zero.mpr hu.symm))
  rw [sq,← mul_assoc,he,mul_assoc] at hh
  exact pos_of_mul_pos_right hh hz

private theorem turn {x y z : Point} {T : Triangle} {r : ℝ}
    (ht : T.Pos) (hr : spread r T) (hx : T.Closed x) (hy : T.Closed y) (hz : T.Closed z)
    (hd : 0 < det x y z) (hg : g r y ≠ g r x) (hgg : g r x ≠ g r z) :
    (hits T x y : ℤ) ≤ V T r (line x y) x - V T r (line z x) x + mid r x y z := by
  have hout : (hits T x y : ℤ) ≤ V T r (line x y) x := by
    by_cases h : ∃ i, line x y = axis T false i
    · obtain ⟨i,hi⟩ := h
      have hm : x ∈ axis T false i := by rw [← hi]; simp [line,det]
      have hv : V T r (line x y) x = 1 :=
        if_pos ⟨i,hm,(face_limits ht hx hy hz hd i hi).2,.inl hi⟩
      rw [hv]
      simp [hits,hi,(axis_inj ht false).eq_iff]
    · push_neg at h
      simp [hits,h]
      unfold V
      split <;> decide
  have hm : 0 ≤ mid r x y z := by unfold mid; split <;> decide
  have hgoal : (hits T x y : ℤ) = V T r (line x y) x → V T r (line z x) x = 1 →
      mid r x y z = 1 := by
    intro h1 h2
    unfold V at h2
    split at h2
    case isFalse => contradiction
    rename_i hin
    obtain ⟨i,ha,hb,hc⟩ := hin
    let u := face T false i
    change det u.a u.b x = 0 at ha
    have hU : g r u.a ≠ g r u.b := distinct hr i
    have hzx : 0 < w r u z x := by
      rcases hc with hh|⟨q,hq,hq',hqw⟩
      · have hs : z ∈ axis T false i := by rw [← hh]; simp [line,det]
        exact same hs ha (face_inside hy i)
          (show 0 < det z x y by rw [cyclic y,cyclic x]; exact hd) hU
      · change det z x q = 0 at hq
        change 0 < det u.a u.b q at hq'
        change w r u x q < 0 at hqw
        have he : det u.a u.b q * w r u z x = -(det u.a u.b z * w r u x q) := by
          unfold w g
          unfold det at ha hq ⊢
          linear_combination (u.b.1+r*u.b.2-u.a.1-r*u.a.2) *
            ((q.1+r*q.2-z.1-r*z.2) * ha + (u.b.1+r*u.b.2-u.a.1-r*u.a.2) * hq)
        have hh : 0 ≤ det u.a u.b z := face_inside hz i
        have hp := mul_nonpos_of_nonneg_of_nonpos hh hqw.le
        have he' : 0 ≤ w r u z x := nonneg_of_mul_nonneg_right (he.symm ▸ neg_nonneg.mpr hp) hq'
        exact lt_of_le_of_ne he' (mul_ne_zero (sub_ne_zero.mpr hgg) (sub_ne_zero.mpr hU.symm)).symm
    have hxy : 0 < w r u x y := by
      by_cases hs : det u.a u.b y = 0
      · exact same ha hs (face_inside hz i) hd hU
      have hp : 0 < det u.a u.b y := lt_of_le_of_ne (face_inside hy i) (Ne.symm hs)
      refine lt_of_not_ge ?_
      intro hn
      have hneg := lt_of_le_of_ne hn (mul_ne_zero (sub_ne_zero.mpr hg) (sub_ne_zero.mpr hU.symm))
      have hv : V T r (line x y) x = 1 := if_pos ⟨i,ha,hb,.inr ⟨y,by simp [line,det,mul_comm],hp,hneg⟩⟩
      have hnot (j : Fin 3) : line x y ≠ axis T false j := by
        intro hj
        have hh := (face_limits ht hx hy hz hd j hj).2
        rcases axis_trichotomy T i j with e|e|e
        · exact hs (show y ∈ axis T false i by rw [← e,← hj]; simp [line,det,mul_comm])
        · exact hb (show x ∈ line u.b u.c by change x ∈ line (face T false i).b (face T false i).c; rw [← e,← hj]; simp [line,det])
        · apply hh
          have hne : i ≠ j := by
            intro hij; subst j
            exact hs (show y ∈ axis T false i by rw [← hj]; simp [line,det,mul_comm])
          have he' : axis T false i = line (face T false j).b (face T false j).c := by
            have hnx : axis T false j ≠ line (face T false i).b (face T false i).c := by
              intro hn'
              apply hb
              rw [← hn',← hj]; simp [line,det]
            fin_cases i <;> fin_cases j <;> first | rfl | exact (hne rfl).elim | exact (hnx rfl).elim
          rw [← he']
          exact ha
      simp [hits,hnot,hv] at h1
    apply if_pos
    have hp := mul_pos hzx hxy
    unfold w at hp
    rw [mul_mul_mul_comm] at hp
    exact pos_of_mul_pos_left hp (mul_self_nonneg _)
  have hv : V T r (line z x) x ≤ 1 := by unfold V; split <;> decide
  by_cases he : (hits T x y : ℤ) = V T r (line x y) x
  · by_cases h : V T r (line z x) x = 1
    · rw [hgoal he h]; omega
    · omega
  · omega

private theorem mid_sum {t : Triangle} {r : ℝ} (hr : spread r t) :
    mid r t.a t.b t.c + mid r t.b t.c t.a + mid r t.c t.a t.b = 1 := by
  obtain ⟨h1,h2,h3⟩ := hr
  unfold mid
  rcases lt_or_gt_of_ne h1 with a|a <;> rcases lt_or_gt_of_ne h2 with b|b <;> rcases lt_or_gt_of_ne h3 with c|c
  all_goals first | solve | linarith
                  | simp [mul_pos_iff,sub_pos,a,b,c,not_lt_of_gt a,not_lt_of_gt b,not_lt_of_gt c]

private theorem target_mid {T : Triangle} (ht : T.Pos) (r : ℝ) (i : Fin 3) :
    let t := face T false i
    mid r t.a t.b t.c ≤ V T r (line t.c t.a) t.a := by
  let t := face T false i
  have hp : 0 < det t.a t.b t.c := face_pos ht false i
  change mid r t.a t.b t.c ≤ V T r (line t.c t.a) t.a
  unfold mid
  split
  · rename_i h
    have hm : t.a ∉ line t.b t.c := by
      change det t.b t.c t.a ≠ 0
      rw [cyclic t.a]
      exact hp.ne'
    have he : V T r (line t.c t.a) t.a = 1 := by
      apply if_pos
      refine ⟨i,show t.a ∈ line t.a t.b by simp [line,det],hm,.inr ⟨t.c, by simp [line,det],hp,?_⟩⟩
      change w r t t.a t.c < 0
      unfold w
      rw [← neg_sub (g r t.a),neg_mul]
      exact neg_neg_of_pos h
    exact he.ge
  · unfold V; split <;> decide

private theorem target_val {T : Triangle} {r : ℝ} (ht : T.Pos) (hr : spread r T) :
    boundary (V T r) T ≤ 2 := by
  have up (L p) : V T r L p ≤ 1 := by unfold V; split <;> decide
  have h1 : mid r T.a T.b T.c ≤ V T r (line T.c T.a) T.a := target_mid ht r 2
  have h2 : mid r T.b T.c T.a ≤ V T r (line T.a T.b) T.b := target_mid ht r 0
  have h3 : mid r T.c T.a T.b ≤ V T r (line T.b T.c) T.c := target_mid ht r 1
  unfold boundary edge
  linarith [mid_sum hr,up (line T.a T.b) T.a,up (line T.b T.c) T.b,up (line T.c T.a) T.c]

private theorem tile_val {t T : Triangle} {r : ℝ} (ht : T.Pos) (ho : t.Pos)
    (hr : spread r T) (hr' : spread r t)
    (hsub : ∀ p, t.Closed p → T.Closed p) (f : Bool) :
    ((∑ i, ∑ j, count T t f i j : ℕ) : ℤ) ≤ 1 + boundary (V T r) t := by
  obtain ⟨ha,hb,hc⟩ := all_inside ho hsub
  have h1 := turn ht hr ha hb hc ho hr'.1.symm hr'.2.2.symm
  have h2 := turn ht hr hb hc ha (show 0 < det t.b t.c t.a by rw [cyclic t.a]; exact ho)
    hr'.2.1.symm hr'.1.symm
  have h3 := turn ht hr hc ha hb (show 0 < det t.c t.a t.b by rw [cyclic t.b,cyclic t.a]; exact ho)
    hr'.2.2.symm hr'.2.1.symm
  have he : (∑ i, ∑ j, count T t f i j) = hits T t.a t.b + hits T t.b t.c + hits T t.c t.a := by
    rw [Finset.sum_comm,Fin.sum_univ_three]
    cases f
    · change hits T t.b t.c + hits T t.c t.a + hits T t.a t.b = _
      omega
    · change hits T t.b t.c + hits T t.a t.b + hits T t.c t.a = _
      omega
  rw [he,Nat.cast_add,Nat.cast_add]
  unfold boundary edge
  linarith [mid_sum hr']

private theorem generic_dir {n : ℕ} {T : Triangle} {ts : Fin n → Triangle}
    (ht : T.Pos) (ho : ∀ i, (ts i).Pos) :
    ∃ r, spread r T ∧ ∀ k, spread r (ts k) := by
  let p := src T ts
  let q := dst T ts
  obtain ⟨r,hr⟩ := Finset.exists_not_mem
    (Finset.univ.image fun i => ((q i).1-(p i).1)/((p i).2-(q i).2))
  have he (i : Slot n) : g r (p i) ≠ g r (q i) := by
    intro h
    unfold g at h
    by_cases h2 : (p i).2 = (q i).2
    · rw [h2] at h
      exact slot_ne ht ho i (Prod.ext (show (p i).1 = (q i).1 by linarith) h2)
    · apply hr
      exact Finset.mem_image.mpr ⟨i,Finset.mem_univ _,(div_eq_iff (sub_ne_zero.mpr h2)).mpr (by linarith)⟩
  exact ⟨r,⟨(he (none,2)).symm,(he (none,1)).symm,(he (none,0)).symm⟩,
    fun k => ⟨he (some k,0),he (some k,1),he (some k,2)⟩⟩

private theorem sharp_count {n : ℕ} {T : Triangle} {ts : Fin n → Triangle}
    (ht : T.Pos) (ho : ∀ i, (ts i).Pos) (hm : Matched T ts) (F : Fin n → Bool) :
    (∑ i, ∑ j, ∑ k, count T (ts k) (F k) i j) ≤ n + 2 := by
  have hsub (k : Fin n) (p : Point) (h : (ts k).Closed p) : T.Closed p :=
    (((covers_iff_matched ht ho).mpr hm).1 p).mpr ⟨k,h⟩
  obtain ⟨r,hr,hr'⟩ := generic_dir ht ho
  have hsum := Finset.sum_le_sum (s := Finset.univ)
    (fun k _ => tile_val ht (ho k) hr (hr' k) (hsub k) (F k))
  have hcap := target_val ht hr
  rw [Finset.sum_add_distrib,hm] at hsum
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one] at hsum
  have he : (∑ i, ∑ j, ∑ k, count T (ts k) (F k) i j) =
      ∑ k, ∑ i, ∑ j, count T (ts k) (F k) i j := by
    rw [Finset.sum_comm (f := fun k i => ∑ j, count T (ts k) (F k) i j)]
    exact Finset.sum_congr rfl (fun i _ => Finset.sum_comm)
  rw [he]
  have hl : ((∑ k, ∑ i, ∑ j, count T (ts k) (F k) i j : ℕ) : ℤ) ≤ (n : ℤ) + 2 := by
    rw [Nat.cast_sum]
    exact hsum.trans (add_le_add_left hcap _)
  exact_mod_cast hl

end BM

open BM in
theorem boundary_sharp {n : ℕ} (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (F : Fin n → Bool) (hc : ∀ i, Canon (ts i) z (F i))
    (ht : T.Pos) (ho : ∀ i, (ts i).Pos) (hm : Matched T ts) :
    ∃ M : Fin 3 → Fin 3 → ℕ, (∀ i, ∑ j, M i j ≤ n) ∧ (∀ j, ∑ i, M i j ≤ n) ∧
      (∑ i, ∑ j, M i j ≤ n + 2) ∧ (∀ i, 0 < ∑ j, M i j) ∧
      ∀ i, ∑ j, (M i j : ℝ) * Real.sqrt (z j) = Real.sqrt (six T z (Fin.natAdd 3 i)) := by
  let M := fun i j => ∑ k, BM.count T (ts k) (F k) i j
  suffices h : ∀ i, ∑ j, (M i j : ℝ) * Real.sqrt (z j) = Real.sqrt (six T z (Fin.natAdd 3 i)) by
    refine ⟨M,?_,?_,sharp_count ht ho hm F,row_pos ht h,h⟩ <;> unfold M
    · intro i
      rw [Finset.sum_comm]
      calc
        _ ≤ ∑ _ : Fin n, 1 := Finset.sum_le_sum fun k _ =>
          one_hit _ (axis_inj (ho k) (F k)) (axis T false i)
        _ = n := by simp
    · intro j
      rw [Finset.sum_comm]
      calc
        _ ≤ ∑ _ : Fin n, 1 := Finset.sum_le_sum fun k _ => by
          simpa only [BM.count,eq_comm] using
            one_hit _ (axis_inj ht false) (axis (ts k) (F k) j)
        _ = n := by simp
  · intro i
    unfold M
    have hsub (k : Fin n) (p : Point) (h : (ts k).Closed p) : T.Closed p :=
      (((covers_iff_matched ht ho).mpr hm).1 p).mpr ⟨k,h⟩
    rw [← valR_target ht z i,← balance hm]
    simp only [Nat.cast_sum,Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [valR_count ht (ho k) (hsub k) (F k)]
    simp only [face_len (hc k)]

theorem boundary_tight {n : ℕ} (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (F : Fin n → Bool) (hc : ∀ i, Canon (ts i) z (F i))
    (ht : T.Pos) (ho : ∀ i, (ts i).Pos) (hm : Matched T ts) :
    ∃ M : Fin 3 → Fin 3 → ℕ, (∀ i, ∑ j, M i j ≤ n) ∧ (∀ j, ∑ i, M i j ≤ n) ∧
      (∑ i, ∑ j, M i j ≤ n + 3) ∧ (∀ i, 0 < ∑ j, M i j) ∧
      ∀ i, ∑ j, (M i j : ℝ) * Real.sqrt (z j) = Real.sqrt (six T z (Fin.natAdd 3 i)) := by
  obtain ⟨M,hr,hcol,hs,hp,he⟩ := boundary_sharp T ts z F hc ht ho hm
  exact ⟨M,hr,hcol,by omega,hp,he⟩

theorem boundary_counts {n : ℕ} (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (F : Fin n → Bool) (hc : ∀ i, Canon (ts i) z (F i))
    (ht : T.Pos) (ho : ∀ i, (ts i).Pos) (hm : Matched T ts) :
    ∃ M : Fin 3 → Fin 3 → ℕ, (∀ i, ∑ j, M i j ≤ n) ∧ (∀ j, ∑ i, M i j ≤ n) ∧
      ∀ i, ∑ j, (M i j : ℝ) * Real.sqrt (z j) = Real.sqrt (six T z (Fin.natAdd 3 i)) := by
  obtain ⟨M,hr,hc',_,_,hm'⟩ := boundary_tight T ts z F hc ht ho hm
  exact ⟨M,hr,hc',hm'⟩

theorem boundary_matrix {n : ℕ} (T : Triangle) (ts : Fin n → Triangle) (z : Fin 3 → ℝ)
    (F : Fin n → Bool) (hc : ∀ i, Canon (ts i) z (F i))
    (ht : T.Pos) (ho : ∀ i, (ts i).Pos) (hm : Matched T ts) :
    ∃ M : Fin 3 → Fin 3 → ℤ, (∀ i j, |M i j| ≤ 3 * (n : ℤ)) ∧
      ∀ i, ∑ j, (M i j : ℝ) * Real.sqrt (z j) = Real.sqrt (six T z (Fin.natAdd 3 i)) := by
  obtain ⟨M,hrow,_,hm'⟩ := boundary_counts T ts z F hc ht ho hm
  refine ⟨fun i j => (M i j : ℤ),fun i j => ?_,by simpa using hm'⟩
  have h : M i j ≤ n :=
    (Finset.single_le_sum (f := M i) (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)).trans (hrow i)
  rw [abs_of_nonneg (Int.natCast_nonneg (M i j))]
  omega

end EP634.Code
end
