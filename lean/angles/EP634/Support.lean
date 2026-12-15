import EP634.Plane

/-!
It suffices to match a finite family of point-line indicator functions.
Every relevant line has nonzero direction.
-/
noncomputable section
open scoped Classical
namespace EP634.Plane

def atom (l : Line) (p : Point) (m : Line) (q : Point) : ℤ :=
  if m = l ∧ q = p then 1 else 0

def axis (p d : Point) : Line := {q | cross d (q-p) = 0}

def support (t : Triangle) : Finset (Line × Point) :=
  {(line t.a t.b,t.a), (line t.a t.b,t.b),
   (line t.b t.c,t.b), (line t.b t.c,t.c),
   (line t.c t.a,t.c), (line t.c t.a,t.a)}

variable {n : ℕ}

def supportAll (T : Triangle) (tiles : Fin n → Triangle) : Finset (Line × Point) :=
  support T ∪ Finset.univ.biUnion (fun i => support (tiles i))

private lemma aligned (t : Triangle) (hp : t.Pos) (k : Line × Point) (hk : k ∈ support t) :
    ∃ d : Point, d ≠ 0 ∧ k.1 = axis k.2 d := by
  have hab : t.a ≠ t.b := by intro h; simp [Triangle.Pos,h,det] at hp
  have hbc : t.b ≠ t.c := by intro h; simp [Triangle.Pos,h,det,mul_comm] at hp
  have hca : t.c ≠ t.a := by intro h; simp [Triangle.Pos,h,det] at hp
  have src (a b : Point) (h : a ≠ b) : ∃ d : Point, d ≠ 0 ∧ line a b = axis a d :=
    ⟨b-a, sub_ne_zero.mpr h.symm, rfl⟩
  have dst (a b : Point) (h : a ≠ b) : ∃ d : Point, d ≠ 0 ∧ line a b = axis b d := by
    refine ⟨b-a, sub_ne_zero.mpr h.symm, ?_⟩
    ext q
    change det a b q = 0 ↔ cross (b-a) (q-b) = 0
    rw [show det a b q = cross (b-a) (q-b) by
      simp only [det,cross,Prod.fst_sub,Prod.snd_sub]
      ring]
  simp only [support, Finset.mem_insert,Finset.mem_singleton] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl
  · exact src _ _ hab
  · exact dst _ _ hab
  · exact src _ _ hbc
  · exact dst _ _ hbc
  · exact src _ _ hca
  · exact dst _ _ hca

private lemma recover (H : Line → Point → ℤ) (A : Finset (Line × Point)) (l : Line)
    (p : Point) (h : (l,p) ∈ A) :
    (∑ k ∈ A, H k.1 k.2 * atom k.1 k.2 l p) = H l p := by
  rw [Finset.sum_eq_single_of_mem (l,p) h]
  · simp [atom]
  · rintro ⟨m,q⟩ _ hne
    have h' : ¬(l = m ∧ p = q) := fun he => hne (Prod.ext he.1.symm he.2.symm)
    simp [atom,h']

private lemma decompose (H : Line → Point → ℤ) (A : Finset (Line × Point))
    (t : Triangle) (h : support t ⊆ A) :
    (∑ k ∈ A, H k.1 k.2 * boundary (atom k.1 k.2) t) = boundary H t := by
  simp only [boundary,edge,mul_add,mul_sub,Finset.sum_add_distrib,Finset.sum_sub_distrib]
  rw [recover H A _ _ (h (by simp [support])), recover H A _ _ (h (by simp [support])),
      recover H A _ _ (h (by simp [support])), recover H A _ _ (h (by simp [support])),
      recover H A _ _ (h (by simp [support])), recover H A _ _ (h (by simp [support]))]

theorem matched_iff_support {T : Triangle} {tiles : Fin n → Triangle} :
    Matched T tiles ↔ ∀ k ∈ supportAll T tiles,
      ∑ i, boundary (atom k.1 k.2) (tiles i) = boundary (atom k.1 k.2) T := by
  constructor
  · exact fun h k _ => h (atom k.1 k.2)
  intro ha H
  let A := supportAll T tiles
  have ht : support T ⊆ A := fun _ h => Finset.mem_union_left _ h
  have ho (i : Fin n) : support (tiles i) ⊆ A :=
    fun _ h => Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨i,Finset.mem_univ _,h⟩)
  calc
    _ = ∑ i, ∑ k ∈ A, H k.1 k.2 * boundary (atom k.1 k.2) (tiles i) :=
      Finset.sum_congr rfl fun i _ => (decompose H A _ (ho i)).symm
    _ = ∑ k ∈ A, H k.1 k.2 * boundary (atom k.1 k.2) T := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro k hk
      rw [← Finset.mul_sum, ha k hk]
    _ = _ := decompose H A T ht

theorem matched_of_atoms {T : Triangle} {tiles : Fin n → Triangle} (ht : T.Pos)
    (ho : ∀ i, (tiles i).Pos)
    (ha : ∀ p d : Point, d ≠ 0 →
      ∑ i, boundary (atom (axis p d) p) (tiles i) = boundary (atom (axis p d) p) T) :
    Matched T tiles := by
  apply matched_iff_support.mpr
  intro k hk
  have hh : ∃ d : Point, d ≠ 0 ∧ k.1 = axis k.2 d := by
    rcases Finset.mem_union.mp hk with h|h
    · exact aligned T ht k h
    · obtain ⟨i,_,hi⟩ := Finset.mem_biUnion.mp h
      exact aligned _ (ho i) _ hi
  obtain ⟨d,hd,hk'⟩ := hh
  rw [hk']
  exact ha _ _ hd

end EP634.Plane
end
