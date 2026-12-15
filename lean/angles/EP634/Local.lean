import EP634.Support
import EP634.NotVertex
import EP634.Vertex
import EP634.Probe

/-!
Recover a line endpoint coefficient by a four-point mixed difference.
No assumption on how the opposite side of a seam is partitioned is used.
-/
noncomputable section
open scoped Classical
namespace EP634.Plane

private lemma parallel {u d : Point} (hu : u ≠ 0) (hd : d ≠ 0)
    (hp : cross u d = 0) (v : Point) : cross u v = 0 ↔ cross d v = 0 := by
  have cancel (a b : Point) (ha : a ≠ 0) (h : cross a b = 0)
      (hv : cross a v = 0) : cross b v = 0 := by
    have h1 : a.1 * cross b v = 0 := by
      unfold cross at *
      linear_combination b.1 * hv - v.1 * h
    have h2 : a.2 * cross b v = 0 := by
      unfold cross at *
      linear_combination b.2 * hv - v.2 * h
    by_contra hc
    exact ha (Prod.ext ((mul_eq_zero.mp h1).resolve_right hc)
      ((mul_eq_zero.mp h2).resolve_right hc))
  exact ⟨cancel u d hu hp, cancel d u hd (by unfold cross at *; linarith)⟩

private lemma line_axis (a b d : Point) (hb : b ≠ a) (hd : d ≠ 0) :
    line a b = axis a d ↔ cross (b-a) d = 0 := by
  constructor
  · intro h
    have mem : a + d ∈ axis a d := by
      change cross d (a + d - a) = 0
      rw [add_sub_cancel_left]
      unfold cross
      ring
    rw [← h] at mem
    change det a b (a+d) = 0 at mem
    simpa [det,cross] using mem
  · intro h
    ext p
    exact parallel (sub_ne_zero.mpr hb) hd h (p-a)

private lemma line_axis_end (a b d : Point) (ha : a ≠ b) (hd : d ≠ 0) :
    line a b = axis b d ↔ cross (b-a) d = 0 := by
  have swap : line a b = line b a := by
    ext x
    change det a b x = 0 ↔ det b a x = 0
    unfold det
    constructor <;> intro h <;> linarith
  rw [swap, line_axis _ _ _ ha hd]
  unfold cross
  simp only [Prod.fst_sub, Prod.snd_sub]
  constructor <;> intro h <;> linarith


def jump (t : Triangle) (p d w : Point) : ℤ :=
  val t p d w - val t p d (-w) - val t p (-d) w + val t p (-d) (-w)

private lemma first_corner (t : Triangle) (ht : t.Pos) (d w : Point)
    (hd : d ≠ 0) (hw : 0 < cross d w) :
    jump t t.a d w = boundary (atom (axis t.a d) t.a) t := by
  have hba : t.b ≠ t.a := by
    intro h
    simp [Triangle.Pos, h, det] at ht
  have hca : t.c ≠ t.a := by
    intro h
    simp [Triangle.Pos, h, det] at ht
  unfold jump
  rw [at_vertex _ ht _ _ hw]
  simp [boundary, edge, atom, hba, hca, line_axis _ _ _ hba hd, line_axis_end _ _ _ hca hd, sub_eq_add_neg]

private def rotate (t : Triangle) : Triangle := ⟨t.b,t.c,t.a⟩

private theorem rotate_pos {t : Triangle} (ht : t.Pos) : (rotate t).Pos := by
  change 0 < det t.b t.c t.a
  unfold Triangle.Pos det at ht
  unfold det
  linarith

private theorem rotate_val (t : Triangle) (p d w : Point) :
    val (rotate t) p d w = val t p d w := by
  simp [rotate,val,sector,and_left_comm,and_comm,and_assoc]

private theorem rotate_jump (t : Triangle) (p d w : Point) :
    jump (rotate t) p d w = jump t p d w := by simp only [jump, rotate_val]

private theorem rotate_boundary (H : Line → Point → ℤ) (t : Triangle) :
    boundary H (rotate t) = boundary H t := by
  simp only [rotate, boundary]
  abel

theorem jump_eq (t : Triangle) (ht : t.Pos) (p d w : Point)
    (hd : d ≠ 0) (hw : 0 < cross d w) :
    jump t p d w = boundary (atom (axis p d) p) t := by
  by_cases ha : p = t.a
  · subst p; exact first_corner t ht d w hd hw
  by_cases hb : p = t.b
  · subst p
    rw [← rotate_jump t, ← rotate_boundary _ t]
    exact first_corner _ (rotate_pos ht) d w hd hw
  by_cases hc : p = t.c
  · subst p
    rw [← rotate_jump t, ← rotate_boundary _ t, ← rotate_jump (rotate t),
      ← rotate_boundary _ (rotate t)]
    exact first_corner _ (rotate_pos (rotate_pos ht)) d w hd hw
  unfold jump
  rw [not_vertex t ht p d w ha hb hc]
  simp [boundary,edge,atom,Ne.symm ha,Ne.symm hb,Ne.symm hc]

theorem matched_of_covers {n : ℕ} {T : Triangle} {tiles : Fin n → Triangle}
    (ht : T.Pos) (ho : ∀ i, (tiles i).Pos) (cov : Covers T tiles) : Matched T tiles := by
  apply matched_of_atoms ht ho
  intro p d hd
  let w : Point := (-d.2,d.1)
  have hw : 0 < cross d w := by
    simp only [cross,w]
    by_cases hx : d.1 = 0
    · have hy : d.2 ≠ 0 := fun h => hd (Prod.ext hx h)
      nlinarith [sq_pos_of_ne_zero hy]
    · nlinarith [sq_pos_of_ne_zero hx, sq_nonneg d.2]
  have hn₁ : cross d (-w) ≠ 0 := by simp [cross] at *; linarith
  have hn₂ : cross (-d) w ≠ 0 := by simp [cross] at *; linarith
  have hn₃ : cross (-d) (-w) ≠ 0 := by simp [cross] at *; linarith
  calc
    _ = ∑ i, jump (tiles i) p d w := Finset.sum_congr rfl fun i _ => (jump_eq _ (ho i) p d w hd hw).symm
    _ = jump T p d w := by
      unfold jump
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
        sum_val ht ho cov p d w hw.ne', sum_val ht ho cov p d (-w) hn₁,
        sum_val ht ho cov p (-d) w hn₂, sum_val ht ho cov p (-d) (-w) hn₃]
    _ = _ := jump_eq _ ht p d w hd hw

end EP634.Plane
end
