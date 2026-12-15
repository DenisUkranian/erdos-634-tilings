import EP634.IsoscelesList

/-! The standard branch requires no geometric test, even for labeled side triples. -/
noncomputable section
namespace EP634.Structure
open Plane Code Heron

namespace Relabel

private theorem orders (i j k : Fin 3) (h : i ≠ j) (g : j ≠ k) (u : i ≠ k) :
    (i = 0 ∧ j = 1 ∧ k = 2) ∨ (i = 1 ∧ j = 2 ∧ k = 0) ∨ (i = 2 ∧ j = 0 ∧ k = 1) ∨
    (i = 0 ∧ j = 2 ∧ k = 1) ∨ (i = 2 ∧ j = 1 ∧ k = 0) ∨ (i = 1 ∧ j = 0 ∧ k = 2) := by
  revert i j k
  decide

private def cycle (t : Triangle) : Triangle := ⟨t.b,t.c,t.a⟩

private theorem cycle_values (t : Triangle) :
    det (cycle t).a (cycle t).b (cycle t).c = det t.a t.b t.c ∧
    (∀ p, (cycle t).Inside p ↔ t.Inside p) ∧
    (∀ p, (cycle t).Closed p ↔ t.Closed p) := by
  constructor
  · simp only [cycle,det]
    ring
  · simp only [cycle,Triangle.Inside,Triangle.Closed]
    constructor <;> intro p <;> tauto

private def Same (u t : Triangle) : Prop :=
    det u.a u.b u.c = det t.a t.b t.c ∧
    (∀ p, u.Inside p ↔ t.Inside p) ∧ (∀ p, u.Closed p ↔ t.Closed p)

private theorem Same.trans {s t u : Triangle} (h : Same s t) (g : Same t u) : Same s u :=
  ⟨h.1.trans g.1,fun p => (h.2.1 p).trans (g.2.1 p),fun p => (h.2.2 p).trans (g.2.2 p)⟩

private theorem adjust (t : Triangle) (x : Shape) (i j k : Fin 3)
    (h : i ≠ j) (g : j ≠ k) (u : i ≠ k)
    (e : t.sides = (sqSides x i,sqSides x j,sqSides x k)) :
    ∃ (s : Triangle) (f : Bool), Same s t ∧ Canon s (sqSides x) f := by
  have h0 : Same t t := ⟨rfl,fun _ => Iff.rfl,fun _ => Iff.rfl⟩
  have h1 : Same (cycle t) t := cycle_values t
  have h2 : Same (cycle (cycle t)) t := Same.trans (cycle_values _) h1
  simp only [Triangle.sides, Prod.mk.injEq] at e
  obtain ⟨p,q,r⟩ := e
  rcases orders i j k h g u with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|
    ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩
  · exact ⟨_,false,h0,by simp [Canon,Triangle.sides,p,q,r]⟩
  · exact ⟨_,false,h2,by simp [Canon,Triangle.sides,cycle,p,q,r]⟩
  · exact ⟨_,false,h1,by simp [Canon,Triangle.sides,cycle,p,q,r]⟩
  · exact ⟨_,true,h0,by simp [Canon,Triangle.sides,p,q,r]⟩
  · exact ⟨_,true,h2,by simp [Canon,Triangle.sides,cycle,p,q,r]⟩
  · exact ⟨_,true,h1,by simp [Canon,Triangle.sides,cycle,p,q,r]⟩

theorem relabel {n : ℕ} {x b : Shape} (e : Equiv.Perm (Fin 3))
    (h : ValidShape n (x ∘ e) b) : ValidShape n x b := by
  obtain ⟨hn,hx,hb,T,ts,F,ha,hy,hd,hu,hcov,hc,ht⟩ := h
  have hx' (i : Fin 3) : 0 < x i := by simpa using hx (e.symm i)
  have h0 : e 0 ≠ e 1 := e.injective.ne (by decide)
  have h1 : e 1 ≠ e 2 := e.injective.ne (by decide)
  have h2 : e 0 ≠ e 2 := e.injective.ne (by decide)
  have hg (i) : ∃ (s : Triangle) (f : Bool), Same s (ts i) ∧ Canon s (sqSides x) f := by
    specialize hc i
    unfold Canon at hc
    split at hc
    · exact adjust _ _ _ _ _ h2 h1.symm h0 hc
    · exact adjust _ _ _ _ _ h0 h1 h2 hc
  choose s f hs hc' using hg
  refine ⟨hn,hx',hb,T,s,f,ha,hy,hd,fun i => (hs i).1.trans (hu i),?_,hc',?_⟩
  · exact ⟨fun p => (hcov.1 p).trans (exists_congr (fun i => ((hs i).2.2 p).symm)),
      fun i j p hi hj => hcov.2 i j p (((hs i).2.1 p).mp hi) (((hs j).2.1 p).mp hj)⟩
  · intro i
    fin_cases i
    · exact ht 0
    · exact ht 1
    · exact ht 2

theorem perm_H (x : Shape) (e : Equiv.Perm (Fin 3)) : H (x ∘ e) = H x := by
  have he (a : Shape) : H a = (∑ i, a i ^ 2)^2 - 2 * ∑ i, (a i ^ 2)^2 := by
    simp [Fin.sum_univ_three,H]
    ring
  rw [he,he]
  simp only [Function.comp_apply,Equiv.sum_comp e (fun i => (x i)^2),
    Equiv.sum_comp e (fun i => ((x i)^2)^2)]

end Relabel

theorem standard_valid {n : ℕ} {x b : Shape} (hn : 0 < n)
    (hx : ∀ i, 0 < x i) (hh : H x = 16) (hs : standard n x b) : ValidShape n x b := by
  obtain ⟨k,e,rfl,hk⟩ := hs
  have hp : 0 < k := Nat.pos_of_ne_zero (fun he => by simp [he] at hn)
  rw [funext hk]
  exact Relabel.relabel e (square_shapes hp (fun i => hx (e i)) ((Relabel.perm_H x e).trans hh))

theorem isosceles_iff (n : ℕ) (x b : Shape) (he : x 0 = x 1) :
    ValidShape n x b ↔ (0 < n ∧ (∀ i, 0 < x i) ∧ H x = 16 ∧ standard n x b) ∨
      (x,b) ∈ isoList n := by
  rw [isoList_iff]
  constructor
  · intro h
    by_cases hs : standard n x b
    · exact .inl ⟨h.1,h.2.1,(constraint h).1,hs⟩
    · exact .inr ⟨h,he,hs⟩
  · rintro (⟨hn,hx,hh,hs⟩|⟨h,_,_⟩)
    · exact standard_valid hn hx hh hs
    · exact h

end EP634.Structure
end
