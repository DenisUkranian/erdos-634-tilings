import EP634.FanGate
import EP634.FanRational
import EP634.SimilarRank
import EP634.SquarePermute

/-!
# Finite lists from the side equations

Each choice of a target type and a nonnegative boundary row determines
one polynomial. Record its real roots as an ordered tile shape and a type.
The tile and target can then be reconstructed with independent relabellings.
-/
noncomputable section
open scoped Classical
namespace EP634.Fan
open Heron Code Structure Polynomial

namespace RootList

abbrev Order := Equiv.Perm (Fin 3)
abbrev Seed := Kind × Shape

def rows (n : ℕ) : Finset (Fin 3 → Fin (n+1)) :=
  Finset.univ.filter fun m => ∑ j, (m j).val ≤ n

abbrev Index (n : ℕ) := Kind × ↥(rows n)

def polynomial {n : ℕ} (i : Index n) : ℤ[X] :=
  gate n i.1 (fun j => (i.2.val j).val)

def seed (k : Kind) (t : ℝ) : Seed :=
  (k,rescale (model (family k) t))

def seeds (n : ℕ) : Finset Seed :=
  Finset.univ.biUnion fun i : Index n =>
    ((polynomial i).aroots ℝ).toFinset.image (seed i.1)

def angle (u v w : ℝ) : ℝ := Real.arccos ((v^2+w^2-u^2)/(2*v*w))

def targetAngles (s : Seed) : Shape :=
  let a := s.2 0
  let b := s.2 1
  let c := s.2 2
  target s.1 (angle a b c) (angle b c a) (angle c a b)

def tile (w : Seed × Order) : Shape := w.1.2 ∘ w.2.symm

def make (n : ℕ) (w : (Seed × Order) × Order) : Shape × Shape :=
  let y := targetAngles w.1.1 ∘ w.2.symm
  (tile w.1,fun j => Real.sqrt n * rescale (fun i => Real.sin (y i)) j)

theorem rows_bound (n : ℕ) : (rows n).card ≤ (n+3).choose 3 := by
  let f (m : Fin 3 → Fin (n+1)) : Fin 3 →₀ ℕ :=
    Finsupp.equivFunOnFinite.symm (fun i => (m i).val)
  have hf : Function.Injective f := by
    intro a b h
    have h' := Finsupp.equivFunOnFinite.symm.injective h
    exact funext fun i => Fin.ext (congrFun h' i)
  have hh := Box.simplex_count ((rows n).image f) n (by
    intro e he
    obtain ⟨A,hA,rfl⟩ := Finset.mem_image.mp he
    exact (Finset.mem_filter.mp hA).2)
  rw [Finset.card_image_of_injective _ hf,Fintype.card_fin,add_comm 3 n] at hh
  exact hh

theorem index_bound (n : ℕ) : Fintype.card (Index n) ≤ 14*(n+3).choose 3 := by
  have hk : Fintype.card Kind = 14 := by decide +kernel
  rw [Fintype.card_prod,Fintype.card_coe,hk]
  exact Nat.mul_le_mul_left _ (rows_bound n)

theorem seeds_bound {n : ℕ} (hd : ∀ i : Index n, (polynomial i).natDegree ≤ 6) :
    (seeds n).card ≤ (14*6)*(n+3).choose 3 := by
  calc
    _ ≤ ∑ i : Index n,
        (((polynomial i).aroots ℝ).toFinset.image (seed i.1)).card :=
      Finset.card_biUnion_le
    _ ≤ ∑ _i : Index n, 6 := Finset.sum_le_sum fun i _ =>
      Finset.card_image_le.trans ((Multiset.toFinset_card_le _).trans
        ((card_roots' _).trans (natDegree_map_le.trans (hd i))))
    _ = Fintype.card (Index n) * 6 := by simp
    _ ≤ _ := (Nat.mul_le_mul_right 6 (index_bound n)).trans (by exact le_of_eq (by ring))

theorem seeds_mem {n : ℕ} {x b : Shape} (h : ValidShape n x b)
    (k : Kind) (m : Fin 3 → ℕ) (hm : ∑ j, m j ≤ n) (e : Order) (t r : ℝ) (hr : 0 < r)
    (hx : ∀ j, x (e j) = r * model (family k) t j)
    (hne : gate n k m ≠ 0) (hz : aeval t (gate n k m) = (0:ℝ)) :
    (k,x ∘ e) ∈ seeds n := by
  have hb (j : Fin 3) : m j ≤ n :=
    (Finset.single_le_sum (f := m) (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)).trans hm
  let v : Fin 3 → Fin (n+1) := fun j => ⟨m j,Nat.lt_succ_of_le (hb j)⟩
  have hv : v ∈ rows n := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hm⟩
  let i : Index n := (k,⟨v,hv⟩)
  refine Finset.mem_biUnion.mpr ⟨i,Finset.mem_univ _,Finset.mem_image.mpr
    ⟨t,Multiset.mem_toFinset.mpr (mem_aroots.mpr ⟨hne,hz⟩),?_⟩⟩
  have h₁ : H (x ∘ e) = 16 := (Relabel.perm_H x e).trans (constraint h).1
  refine Prod.ext rfl (Rep.recover (w:=model (family k) t) h₁ (inv_pos.mpr hr) ?_)
  funext j
  simp only [Function.comp_apply,hx,inv_mul_cancel_left₀ hr.ne']

end RootList

open RootList

def sixPairs (n : ℕ) : Finset (Shape × Shape) :=
  (((RootList.seeds n ×ˢ (Finset.univ : Finset Order)) ×ˢ (Finset.univ : Finset Order)).image
    (make n)).filter (admissible n)

theorem six_valid {n : ℕ} {x b : Structure.Shape} (h : (x,b) ∈ sixPairs n) :
    Code.ValidShape n x b :=
  (fixed_shapes _ _ _).mpr (Finset.mem_filter.mp h).2

theorem six_tiles_sub (n : ℕ) :
    (sixPairs n).image Prod.fst ⊆ (RootList.seeds n ×ˢ Finset.univ).image tile := by
  intro x hx
  obtain ⟨z,hz,rfl⟩ := Finset.mem_image.mp hx
  obtain ⟨w,hw,rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hz).1
  exact Finset.mem_image.mpr ⟨w.1,(Finset.mem_product.mp hw).1,rfl⟩

end EP634.Fan
end
