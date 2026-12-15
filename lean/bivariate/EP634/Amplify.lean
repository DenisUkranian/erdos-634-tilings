import EP634.Equivalence

/-!
# Multiplication by an arbitrary positive square

Each row of the triangular grid consists of paired blocks followed by one
upright block. The outer-edge contribution of each packet is added exactly
using arbitrary point-line test functions.
-/
noncomputable section
namespace EP634.Plane
namespace Grid

abbrev Test := Line → Point → ℤ
abbrev Shapes := Set (ℝ × ℝ × ℝ)
def bd (T : Triangle) (H : Test) := boundary H T

def Packet (S : Shapes) (m : ℕ) (b : Test → ℤ) :=
  ∃ u : Fin m → Triangle, (∀ i, (u i).Pos ∧ (u i).sides ∈ S) ∧
    ∀ H, ∑ i, boundary H (u i) = b H

variable {S : Shapes} {m n : ℕ} {a b c : Test → ℤ} {T : Triangle}

private theorem empty (hm : m = 0) (hb : ∀ H, b H = 0) : Packet S m b := by
  subst m
  refine ⟨Fin.elim0, fun i => Fin.elim0 i, fun H => ?_⟩
  simp [hb H]

theorem merge {j : ℕ} (ha : Packet S m a) (hb : Packet S n b) (hm : j = m+n)
    (hc : ∀ H, c H = a H + b H) : Packet S j c := by
  subst j
  obtain ⟨t,ht,hf⟩ := ha
  obtain ⟨u,hu,hg⟩ := hb
  refine ⟨Fin.append t u, ?_, ?_⟩
  · intro i
    induction i using Fin.addCases with
    | left i => rw [Fin.append_left]; exact ht i
    | right i => rw [Fin.append_right]; exact hu i
  · intro H
    rw [Fin.sum_univ_add]
    simp only [Fin.append_left,Fin.append_right,hf,hg,hc]

theorem single (t : Triangle) (ht : t.Pos) (hs : t.sides ∈ S) :
    Packet S 1 (bd t) := by
  refine ⟨fun _ => t, fun _ => ⟨ht,hs⟩, ?_⟩
  intro H
  simp [bd]

private def move (p : Point) (e : ℝ) (x : Point) : Point :=
  (p.1+e*x.1,p.2+e*x.2)
private def copy (p : Point) (e : ℝ) (U : Triangle) : Triangle :=
  ⟨move p e U.a,move p e U.b,move p e U.c⟩

private theorem move_det (p : Point) (e : ℝ) (he : e^2 = 1) (x y z : Point) :
    det (move p e x) (move p e y) (move p e z) = det x y z := by
  simp only [det,move]
  linear_combination ((y.1-x.1)*(z.2-x.2)-(y.2-x.2)*(z.1-x.1)) * he

private theorem move_dist (p : Point) (e : ℝ) (he : e^2 = 1) (x y : Point) :
    dist2 (move p e x) (move p e y) = dist2 x y := by
  simp only [dist2,move]
  linear_combination ((x.1-y.1)^2+(x.2-y.2)^2) * he

private theorem move_line (p : Point) (e : ℝ) (he : e^2 = 1) (x y : Point) :
    line (move p e x) (move p e y) = move p e '' line x y := by
  ext z
  constructor
  · intro h
    let w : Point := (e*(z.1-p.1),e*(z.2-p.2))
    have hw : move p e w = z := by
      apply Prod.ext
      · simp only [w,move]
        linear_combination (z.1-p.1) * he
      · simp only [w,move]
        linear_combination (z.2-p.2) * he
    refine ⟨w,?_,hw⟩
    change det x y w = 0
    rw [← move_det p e he,hw]
    exact h
  · rintro ⟨w,hw,rfl⟩
    change det (move p e x) (move p e y) (move p e w) = 0
    rw [move_det p e he]
    exact hw

private theorem copy_packet (ht : Packet S n (bd T)) (p : Point) (e : ℝ) (he : e^2 = 1) :
    Packet S n (bd (copy p e T)) := by
  obtain ⟨u,hu,hm⟩ := ht
  refine ⟨fun i => copy p e (u i), ?_, ?_⟩
  · intro i
    simp only [copy,Triangle.Pos,Triangle.sides,move_det p e he,move_dist p e he]
    exact hu i
  · intro H
    have h := hm (fun L x => H (move p e '' L) (move p e x))
    simpa only [bd,copy,boundary,edge,move_line p e he] using h

private theorem refl_edge (H : Test) (p : Point) : edge H p p = 0 := sub_self _

theorem flip (H : Test) (p q : Point) : edge H q p = -edge H p q := by
  have h : line q p = line p q := by
    ext x
    change det q p x = 0 ↔ det p q x = 0
    unfold det
    constructor <;> intro h <;> linarith
  simp only [edge,h,neg_sub]

def Straight (p : ℕ → Point) := ∃ a v : Point,
  ∀ i : ℕ, p i = (a.1+(i:ℝ)*v.1,a.2+(i:ℝ)*v.2)

theorem collapse (H : Test) {p : ℕ → Point} (hp : Straight p) (i j k : ℕ) :
    edge H (p i) (p j) + edge H (p j) (p k) = edge H (p i) (p k) := by
  obtain ⟨a,v,hv⟩ := hp
  have h (r s : ℕ) : edge H (p r) (p s) =
      H (axis a v) (p r) - H (axis a v) (p s) := by
    by_cases hrs : s = r
    · subst s; rw [refl_edge,sub_self]
    have hsr : (s:ℝ) - (r:ℝ) ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast hrs)
    have hl : line (p r) (p s) = axis a v := by
      ext x
      change det (p r) (p s) x = 0 ↔ cross v (x-a) = 0
      rw [show det (p r) (p s) x = ((s:ℝ)-(r:ℝ))*cross v (x-a) by
        simp only [hv,det,cross,Prod.fst_sub,Prod.snd_sub]
        ring]
      simp [hsr]
    rw [edge,hl]
  rw [h,h,h]; abel

def node (T : Triangle) (j i : ℕ) : Point :=
  ((j:ℝ)*(T.b.1-T.a.1)+(i:ℝ)*(T.c.1-T.b.1),
   (j:ℝ)*(T.b.2-T.a.2)+(i:ℝ)*(T.c.2-T.b.2))

def dilate (T : Triangle) (j : ℕ) : Triangle := ⟨node T 0 0,node T j 0,node T j j⟩

private theorem level (T : Triangle) (j : ℕ) : Straight (node T j) := by
  refine ⟨node T j 0,T.c-T.b,?_⟩
  intro i
  simp [node]

private theorem left (T : Triangle) : Straight (fun j => node T j 0) := by
  refine ⟨0,T.b-T.a,?_⟩
  intro j
  simp [node]

private theorem right (T : Triangle) : Straight (fun j => node T j j) := by
  refine ⟨0,T.c-T.a,?_⟩
  intro j
  apply Prod.ext <;> simp [node] <;> ring

private theorem big_pos (ht : T.Pos) {k : ℕ} (hk : 0 < k) : (dilate T k).Pos := by
  have h : det (node T 0 0) (node T k 0) (node T k k) = (k:ℝ)^2 * det T.a T.b T.c := by
    simp [node,det]
    ring
  change 0 < det (node T 0 0) (node T k 0) (node T k k)
  rw [h]
  exact (mul_pos (show 0 < (k:ℝ)^2 by positivity) ht)

private theorem up_packet (ht : Packet S n (bd T)) (j i : ℕ) :
    Packet S n (bd ⟨node T j i, node T (j+1) i, node T (j+1) (i+1)⟩) := by
  have h := copy_packet ht (node T j i-T.a) 1 (by norm_num)
  have he : copy (node T j i-T.a) 1 T =
      ⟨node T j i, node T (j+1) i, node T (j+1) (i+1)⟩ := by
    simp [copy,move,node,Prod.mk.injEq,Triangle.mk.injEq]
    all_goals repeat' first | apply And.intro | ring1
  rw [he] at h
  exact h

private theorem down_packet (ht : Packet S n (bd T)) (j i : ℕ) :
    Packet S n (bd ⟨node T (j+1) (i+1), node T j (i+1), node T j i⟩) := by
  have h := copy_packet ht (node T (j+1) (i+1)+T.a) (-1) (by norm_num)
  have he : copy (node T (j+1) (i+1)+T.a) (-1) T =
      ⟨node T (j+1) (i+1), node T j (i+1), node T j i⟩ := by
    simp [copy,move,node,Prod.mk.injEq,Triangle.mk.injEq]
    all_goals repeat' first | apply And.intro | ring1
  rw [he] at h
  exact h

private def strip (T : Triangle) (j i : ℕ) (H : Test) : ℤ :=
  edge H (node T j 0) (node T (j+1) 0) + edge H (node T (j+1) 0) (node T (j+1) i) +
  edge H (node T (j+1) i) (node T j i) + edge H (node T j i) (node T j 0)

private theorem strip_packet (ht : Packet S n (bd T)) (j i : ℕ) :
    Packet S (n*2*i) (strip T j i) := by
  induction i with
  | zero =>
    apply empty (by simp)
    intro H
    simp only [strip,refl_edge,flip H (node T j 0) (node T (j+1) 0)]
    abel
  | succ i ih =>
    refine merge (merge ih (up_packet ht j i) rfl (c:= fun H =>
      strip T j i H + bd ⟨node T j i, node T (j+1) i, node T (j+1) (i+1)⟩ H) (fun _ => rfl))
      (down_packet ht j i) (by ring) ?_
    intro H
    simp only [strip,bd,boundary]
    rw [flip H (node T j i) (node T (j+1) i),flip H (node T j i) (node T (j+1) (i+1))]
    linear_combination -collapse H (level T (j+1)) 0 i (i+1) -
      collapse H (level T j) (i+1) i 0

theorem grid_packet (ht : Packet S n (bd T)) (k : ℕ) :
    Packet S (n*k^2) (bd (dilate T k)) := by
  induction k with
  | zero =>
    apply empty (by simp)
    intro H
    simp [bd,dilate,boundary,refl_edge]
  | succ j ih =>
    refine merge (merge ih (strip_packet ht j j) rfl
      (c:= fun H => bd (dilate T j) H + strip T j j H) (fun _ => rfl))
        (up_packet ht j j) (by ring) ?_
    intro H
    simp only [bd,dilate,strip,boundary]
    rw [flip H (node T j 0) (node T j j),flip H (node T j j) (node T (j+1) j)]
    linear_combination -collapse H (left T) 0 j (j+1) -
      collapse H (level T (j+1)) 0 j (j+1) - collapse H (right T) (j+1) j 0

end Grid

/-- Every congruent triangular dissection admits square amplification. -/
theorem amplify {n k : ℕ} (h : Tileable n) (hk : 0 < k) : Tileable (n*k^2) := by
  obtain ⟨hn,T,t,ht,ho,hc,hm⟩ := (tileable_iff_matched n).mp h
  let S : Grid.Shapes := Set.range fun i => (t i).sides
  have ht' : Grid.Packet S n (Grid.bd T) := ⟨t,fun i => ⟨ho i,i,rfl⟩,hm⟩
  obtain ⟨u,hu,hb⟩ := Grid.grid_packet ht' k
  refine (tileable_iff_matched _).mpr ⟨by positivity,Grid.dilate T k,u,
    Grid.big_pos ht hk,fun i => (hu i).1,?_,hb⟩
  intro i j
  obtain ⟨a,ha⟩ := (hu i).2
  obtain ⟨b,hb⟩ := (hu j).2
  unfold Triangle.Congruent
  rw [← ha,← hb]
  exact hc a b

end EP634.Plane
end
