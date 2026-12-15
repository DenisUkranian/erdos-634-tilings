import EP634.TurnBase
import EP634.Equivalence

/-!
# Local exact angle inventories

Write a corner angle as a difference of two unoriented inclinations plus
a half-turn if the corner captures a horizontal probe, with a fixed
tie-breaking convention at horizontal edges. Inclinations telescope by
the marked-edge permutation. Probe counts add by local coverage.
-/
noncomputable section
open scoped Classical
namespace EP634.Plane.Turn

private def mark (A : Point → ℝ) (p a b : Point) :=
  (if b = p then A (b-a) else 0) - (if a = p then A (b-a) else 0)

private def flux (A : Point → ℝ) (p : Point) (t : Triangle) :=
  mark A p t.a t.b + mark A p t.b t.c + mark A p t.c t.a

private def hits (t : Triangle) (p : Point) : ℤ :=
  val t p (1,0) (0,1) + val t p (-1,0) (0,-1)

private def loss (t : Triangle) (p : Point) : ℤ :=
  if t.a = p ∨ t.b = p ∨ t.c = p then 0 else hits t p

private theorem hits_bound (t : Triangle) (p : Point) :
    0 ≤ loss t p ∧ loss t p ≤ hits t p ∧ hits t p ≤ 2 := by
  have h : 0 ≤ hits t p ∧ hits t p ≤ 2 := by
    unfold hits val
    split_ifs <;> norm_num
  unfold loss
  split <;> omega

variable {n : ℕ} {T : Triangle} {ts : Fin n → Triangle}
  (θ : Point → Point → Point → ℝ) (A : Point → ℝ)
  (hA : ∀ {x y : Point}, cross x y = 0 → x ≠ 0 → y ≠ 0 → A x = A y)
  (hform : ∀ {t : Triangle}, t.Pos → θ t.a t.b t.c = A (t.c-t.a) - A (t.b-t.a) +
    Real.pi * ((val t t.a (1,0) (0,1) + val t t.a (-1,0) (0,-1) : ℤ) : ℝ))
  (hb : ∀ {t : Triangle}, t.Pos → 0 < θ t.a t.b t.c ∧ θ t.a t.b t.c < Real.pi)

include hA in
private theorem swap_dir {a b : Point} (hab : a ≠ b) : A (b-a) = A (a-b) := by
  apply hA _ (sub_ne_zero.mpr hab.symm) (sub_ne_zero.mpr hab)
  simp only [cross,Prod.fst_sub,Prod.snd_sub]
  ring

include hA in
private theorem swap_mark (p a b : Point) (h : a ≠ b) : mark A p b a = -mark A p a b := by
  simp only [mark,swap_dir A hA h,neg_sub]

private theorem slot_distinct (ht : T.Pos) (ho : ∀ i, (ts i).Pos) (i : Slot n) :
    src T ts i ≠ dst T ts i := by
  rcases i with ⟨_|j,k⟩
  · obtain ⟨ha,hb,hc⟩ := distinct ht
    fin_cases k <;> first | exact hc.symm | exact hb.symm | exact ha.symm
  · obtain ⟨ha,hb,hc⟩ := distinct (ho j)
    fin_cases k <;> first | exact ha | exact hb | exact hc

include hA in
private theorem flux_sum (ht : T.Pos) (ho : ∀ i, (ts i).Pos) (cov : Covers T ts) (p : Point) :
    ∑ i, flux A p (ts i) = flux A p T := by
  obtain ⟨σ,hσ⟩ := (covers_iff_perm ht ho).mp cov
  have hsum : ∑ i : Slot n, mark A p (src T ts i) (dst T ts i) = 0 := by
    unfold mark
    rw [Finset.sum_sub_distrib,sub_eq_zero]
    symm
    refine Fintype.sum_equiv σ _ _ (fun i => ?_)
    have hd : A (dst T ts i - src T ts i) = A (dst T ts (σ i) - src T ts (σ i)) := by
      apply hA _ (sub_ne_zero.mpr (slot_distinct ht ho i).symm)
        (sub_ne_zero.mpr (slot_distinct ht ho (σ i)).symm)
      have h : src T ts (σ i) ∈ line (src T ts i) (dst T ts i) := by
        rw [(hσ i).2]
        simp [line,det]
      change det _ _ _ = 0 at h
      have e := (hσ i).1
      rw [e] at h ⊢
      simp only [det,cross,Prod.fst_sub,Prod.snd_sub] at h ⊢
      linarith only [h]
    rw [hd,(hσ i).1]
  rw [Fintype.sum_prod_type,Fintype.sum_option] at hsum
  simp only [Fin.sum_univ_three] at hsum
  change mark A p T.a T.c + mark A p T.c T.b + mark A p T.b T.a +
      (∑ j, flux A p (ts j)) = 0 at hsum
  obtain ⟨ha,hb,hc⟩ := distinct ht
  rw [swap_mark A hA p _ _ hc,swap_mark A hA p _ _ hb,swap_mark A hA p _ _ ha] at hsum
  unfold flux at *
  linarith only [hsum]

private def spin (t : Triangle) : Triangle := ⟨t.b,t.c,t.a⟩

private theorem spin_pos {t : Triangle} (ht : t.Pos) : (spin t).Pos := by
  simp only [Triangle.Pos,spin,det] at ht ⊢
  linarith only [ht]

private theorem at_spin (t : Triangle) (p : Point) : atPoint θ (spin t) p = atPoint θ t p := by
  simp only [atPoint,spin]
  abel

private theorem flux_spin (t : Triangle) (p : Point) : flux A p (spin t) = flux A p t := by
  simp only [flux,spin]
  abel

private theorem hits_spin (t : Triangle) (p : Point) : hits (spin t) p = hits t p := by
  simp [hits,val,sector,spin,and_assoc,and_comm,and_left_comm]
  split_ifs <;> rfl

include hA hform in
private theorem at_first {t : Triangle} (ht : t.Pos) :
    atPoint θ t t.a = flux A t.a t + Real.pi * (hits t t.a : ℝ) := by
  obtain ⟨ha,_,hc⟩ := distinct ht
  rw [atPoint_a θ ht,hform ht]
  simp only [flux,mark,if_false,if_true,hits,ha.symm,hc,swap_dir A hA hc.symm]
  ring

include hA hform in
private theorem local_eq {t : Triangle} (ht : t.Pos) (p : Point) :
    atPoint θ t p = flux A p t + Real.pi * ((hits t p : ℝ) - loss t p) := by
  by_cases hp : t.a = p ∨ t.b = p ∨ t.c = p
  · rw [loss,if_pos hp,Int.cast_zero,sub_zero]
    rcases hp with rfl|rfl|rfl
    · exact at_first θ A hA hform ht
    · rw [← at_spin θ t,← flux_spin A t,← hits_spin t]
      exact at_first θ A hA hform (spin_pos ht)
    · rw [← at_spin θ t,← flux_spin A t,← hits_spin t,← at_spin θ (spin t),
        ← flux_spin A (spin t),← hits_spin (spin t)]
      exact at_first θ A hA hform (spin_pos (spin_pos ht))
  · rw [loss,if_neg hp]
    push_neg at hp
    simp [atPoint,flux,mark,hp.1,hp.2.1,hp.2.2]

include hb in
theorem atPoint_bounds {t : Triangle} (ht : t.Pos) (p : Point) :
    0 ≤ atPoint θ t p ∧ atPoint θ t p < Real.pi := by
  by_cases hp : t.a = p ∨ t.b = p ∨ t.c = p
  · rcases hp with rfl|rfl|rfl
    · rw [atPoint_a θ ht]
      exact ⟨(hb ht).1.le,(hb ht).2⟩
    · rw [atPoint_b θ ht]
      exact ⟨(hb (spin_pos ht)).1.le,(hb (spin_pos ht)).2⟩
    · rw [atPoint_c θ ht]
      exact ⟨(hb (spin_pos (spin_pos ht))).1.le,(hb (spin_pos (spin_pos ht))).2⟩
  · push_neg at hp
    simp [atPoint,hp.1,hp.2.1,hp.2.2,Real.pi_pos]

include hA hform hb in
theorem balance (ht : T.Pos) (ho : ∀ i, (ts i).Pos) (cov : Covers T ts) (p : Point) :
    ∃ k : ℕ, k ≤ 2 ∧ ((T.a = p ∨ T.b = p ∨ T.c = p) → k = 0) ∧
      ∑ i, atPoint θ (ts i) p = atPoint θ T p + k * Real.pi := by
  let l : ℤ := ∑ i, loss (ts i) p
  have hnp : 0 ≤ l := Finset.sum_nonneg fun i _ => (hits_bound _ _).1
  have hs : ∑ i, hits (ts i) p = hits T p := by
    unfold hits
    rw [Finset.sum_add_distrib,sum_val ht ho cov p (1,0) (0,1) (by norm_num [cross]),
      sum_val ht ho cov p (-1,0) (0,-1) (by norm_num [cross])]
  have hl : l ≤ hits T p := by
    rw [← hs]
    exact Finset.sum_le_sum fun i _ => (hits_bound _ _).2.1
  have he : ∑ i, atPoint θ (ts i) p = atPoint θ T p + (↑(loss T p - l) : ℝ) * Real.pi := by
    simp_rw [fun i => local_eq θ A hA hform (ho i) p]
    rw [Finset.sum_add_distrib,flux_sum A hA ht ho cov p,← Finset.mul_sum,
      Finset.sum_sub_distrib,← Int.cast_sum,← Int.cast_sum,hs,local_eq θ A hA hform ht p,
      Int.cast_sub]
    dsimp [l]
    ring
  have hn : 0 ≤ loss T p - l := by
    by_contra! h
    have h1 : loss T p - l ≤ -1 := by omega
    have h2 : (↑(loss T p - l) : ℝ) ≤ -1 := by exact_mod_cast h1
    have h3 : 0 ≤ ∑ i, atPoint θ (ts i) p := Finset.sum_nonneg fun i _ =>
      (atPoint_bounds θ hb (ho i) p).1
    linarith only [he,h3,(atPoint_bounds θ hb ht p).2,
      mul_le_mul_of_nonneg_right h2 Real.pi_pos.le]
  refine ⟨(loss T p - l).toNat,?_,?_,?_⟩
  · have h := hits_bound T p
    omega
  · intro hp
    rw [loss,if_pos hp]
    omega
  · rw [← Int.cast_natCast,Int.toNat_of_nonneg hn]
    exact he

private def flag (x : Point) := 0 < cross x (1,0) ∨
    (cross x (1,0) = 0 ∧ 0 < cross x (0,1))

private theorem flag_neg {x : Point} (hx : x ≠ 0) :
    (0 < cross x (-1,0) ∨ (cross x (-1,0) = 0 ∧ 0 < cross x (0,-1))) ↔ ¬flag x := by
  have h : x.1 ≠ 0 ∨ x.2 ≠ 0 := not_and_or.mp (fun h => hx (Prod.ext h.1 h.2))
  simp [flag,cross]
  rcases lt_trichotomy x.2 0 with hy|hy|hy
  · simp [hy,hy.ne,not_lt_of_ge hy.le]
  · rcases lt_or_gt_of_ne (h.resolve_right (not_not.mpr hy)) with hx|hx <;>
      simp [hy,hx,hx.le,not_lt_of_ge hx.le]
  · simp [hy,hy.ne',hy.le]

private theorem at_hit {t : Triangle} (ht : t.Pos) :
    hits t t.a = if flag (t.b-t.a) ↔ flag (t.a-t.c) then 1 else 0 := by
  obtain ⟨ha,_,hc⟩ := distinct ht
  have hd : 0 < det t.b t.c t.a := spin_pos ht
  have e : det t.a t.b t.a = 0 := by simp [det]
  have f : det t.c t.a t.a = 0 := by simp [det,mul_comm]
  have hp : sector t t.a (1,0) (0,1) ↔ flag (t.b-t.a) ∧ flag (t.a-t.c) := by
    simp [sector,lex,flag,hd,e,f]
  have hm : sector t t.a (-1,0) (0,-1) ↔ ¬flag (t.b-t.a) ∧ ¬flag (t.a-t.c) := by
    simp [sector,lex,hd,e,f,flag_neg (sub_ne_zero.mpr ha.symm),flag_neg (sub_ne_zero.mpr hc.symm)]
  by_cases X : flag (t.b-t.a) <;> by_cases Y : flag (t.a-t.c) <;>
    simp [hits,val,hp,hm,X,Y]

private theorem hit_choices {t : Triangle} (ht : t.Pos) :
    hits t t.a + hits t t.b + hits t t.c = 1 ∨
    hits t t.a + hits t t.b + hits t t.c = 3 := by
  have h1 := at_hit (spin_pos ht)
  have h2 := at_hit (spin_pos (spin_pos ht))
  rw [hits_spin] at h1
  rw [hits_spin,hits_spin] at h2
  simp only [spin] at h1 h2
  rw [at_hit ht,h1,h2]
  by_cases X : flag (t.b-t.a) <;> by_cases Y : flag (t.a-t.c) <;>
    by_cases Z : flag (t.c-t.b) <;> norm_num [X,Y,Z]

include hA hform hb in
theorem face_sum {t : Triangle} (ht : t.Pos) :
    θ t.a t.b t.c + θ t.b t.c t.a + θ t.c t.a t.b = Real.pi := by
  have h : θ t.a t.b t.c + θ t.b t.c t.a + θ t.c t.a t.b =
      Real.pi * ((hits t t.a + hits t t.b + hits t t.c : ℤ) : ℝ) := by
    obtain ⟨ha,hb,hc⟩ := distinct ht
    have h1 := hform (spin_pos ht)
    have h2 := hform (spin_pos (spin_pos ht))
    change θ t.b t.c t.a = A (t.a-t.b) - A (t.c-t.b) + Real.pi * (hits (spin t) t.b : ℝ) at h1
    change θ t.c t.a t.b = A (t.b-t.c) - A (t.a-t.c) + Real.pi * (hits (spin (spin t)) t.c : ℝ) at h2
    rw [hform ht,h1,h2,hits_spin,hits_spin,hits_spin,Int.cast_add,Int.cast_add,
      swap_dir A hA ha,swap_dir A hA hb,swap_dir A hA hc]
    simp only [hits,Int.cast_add]
    ring
  rcases hit_choices ht with h'|h'
  · simpa only [h',Int.cast_one,mul_one] using h
  · rw [h'] at h
    norm_num only [Int.cast_ofNat] at h
    have hb' : θ t.b t.c t.a < Real.pi := (hb (spin_pos ht)).2
    have hc' : θ t.c t.a t.b < Real.pi := (hb (spin_pos (spin_pos ht))).2
    linarith only [h,hb',hc',(hb ht).2]

end EP634.Plane.Turn
end
