import Mathlib.Tactic

noncomputable section
open scoped Classical
namespace EP634.Plane
abbrev Point := ℝ × ℝ
structure Triangle where
  a : Point
  b : Point
  c : Point

def det (a b p : Point) := (b.1 - a.1)*(p.2-a.2) - (b.2-a.2)*(p.1-a.1)
def Triangle.Pos (T : Triangle) : Prop := 0 < det T.a T.b T.c
def Triangle.Inside (T : Triangle) (p : Point) : Prop :=
  0 < det T.a T.b p ∧ 0 < det T.b T.c p ∧ 0 < det T.c T.a p
def Triangle.Closed (T : Triangle) (p : Point) : Prop :=
  0 ≤ det T.a T.b p ∧ 0 ≤ det T.b T.c p ∧ 0 ≤ det T.c T.a p
def dist2 (a b : Point) := (a.1 - b.1)^2 + (a.2 - b.2)^2
def Triangle.sides (t : Triangle) :=
  (dist2 t.b t.c, dist2 t.c t.a, dist2 t.a t.b)
def Triangle.Congruent (s t : Triangle) : Prop :=
  let (a,b,c) := s.sides
  t.sides = (a,b,c) ∨ t.sides = (b,c,a) ∨ t.sides = (c,a,b) ∨
  t.sides = (a,c,b) ∨ t.sides = (b,a,c) ∨ t.sides = (c,b,a)
def Covers {n : ℕ} (T : Triangle) (tiles : Fin n → Triangle) : Prop :=
  (∀ p, T.Closed p ↔ ∃ i, (tiles i).Closed p) ∧
  (∀ i j p, (tiles i).Inside p → (tiles j).Inside p → i = j)
def Tileable (n : ℕ) : Prop :=
  0 < n ∧ ∃ (T : Triangle) (tiles : Fin n → Triangle), T.Pos ∧
    (∀ i, (tiles i).Pos) ∧ (∀ i j, (tiles i).Congruent (tiles j)) ∧ Covers T tiles

def indicator (t : Triangle) (p : Point) : ℤ := if t.Inside p then 1 else 0
def Good (t : Triangle) (p : Point) : Prop :=
  t.a.2 ≠ p.2 ∧ t.b.2 ≠ p.2 ∧ t.c.2 ≠ p.2 ∧
  det t.a t.b p ≠ 0 ∧ det t.b t.c p ≠ 0 ∧ det t.c t.a p ≠ 0
abbrev Line := Set Point
def line (a b : Point) : Line := {p | det a b p = 0}
def edge (H : Line → Point → ℤ) (a b : Point) := H (line a b) a - H (line a b) b
def boundary (H : Line → Point → ℤ) (t : Triangle) :=
  edge H t.a t.b + edge H t.b t.c + edge H t.c t.a
def Matched {n : ℕ} (T : Triangle) (tiles : Fin n → Triangle) : Prop :=
  ∀ H : Line → Point → ℤ, ∑ i, boundary H (tiles i) = boundary H T

def cross (d w : Point) : ℝ := d.1*w.2-d.2*w.1
def lex (a b p d w : Point) : Prop :=
  0 < det a b p ∨ (det a b p = 0 ∧
    (0 < cross (b-a) d ∨ (cross (b-a) d = 0 ∧ 0 < cross (b-a) w)))
def sector (T : Triangle) (p d w : Point) : Prop :=
  lex T.a T.b p d w ∧ lex T.b T.c p d w ∧ lex T.c T.a p d w
def val (T : Triangle) (p d w : Point) : ℤ := if sector T p d w then 1 else 0
end EP634.Plane
end
