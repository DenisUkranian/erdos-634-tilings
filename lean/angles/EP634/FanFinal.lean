import EP634.FanMain
import EP634.FanRaw
import EP634.SimilarRaw
import EP634.FanRatRaw

/-!
# Classification with one test per representative

The input to the finite search is only n. All labels may be restored
after the test. The representatives need not be unique.
-/
noncomputable section
open scoped Classical
namespace EP634.Fan
open Code Structure

def representatives (n : ℕ) : Finset (Shape × Shape) :=
  let A := plainRat n ∪ plainShort n
  if ∃ k : ℕ, n = k^2 then A else Rep.plainPool n ∪ A

theorem representative_bound (n : ℕ) :
    (representatives n).card ≤ 58387 + 1025*(n+1)^2 := by
  have ha : (plainRat n ∪ plainShort n).card ≤ 58387 + 1008*(n+1)^2 :=
    (Finset.card_union_le _ _).trans (Nat.add_le_add (plainRat_le n) (plainShort_le n))
  simp only [representatives]
  split
  · exact ha.trans (Nat.add_le_add_left (Nat.mul_le_mul_right _
      (by decide : 1008 ≤ 1025)) _)
  · refine (Finset.card_union_le _ _).trans ((Nat.add_le_add (Rep.plain_le n) ha).trans ?_)
    exact le_of_eq (by ring)

def labelling (x b : Shape) (z : Shape × Shape) : Prop :=
  ∃ e f : Equiv.Perm (Fin 3), x = z.1 ∘ e ∧ b = z.2 ∘ f

theorem represented (n : ℕ) (x b : Shape) (h : (x,b) ∈ candidates n) :
    ∃ z ∈ representatives n, labelling x b z := by
  have ha (hu : (x,b) ∈ anglePool n) :
      ∃ z ∈ plainRat n ∪ plainShort n, labelling x b z := by
    rcases Finset.mem_union.mp hu with ht|ht
    · obtain ⟨z,hz,hl⟩ := plainRat_sub n x b ht
      exact ⟨z,Finset.mem_union_left _ hz,hl⟩
    · obtain ⟨z,hz,hl⟩ := plainShort_sub n x b ht
      exact ⟨z,Finset.mem_union_right _ hz,hl⟩
  simp only [candidates,representatives] at h ⊢
  split at h
  next he => rw [if_pos he]; exact ha h
  next he =>
    rw [if_neg he]
    rcases Finset.mem_union.mp h with ht|ht
    · obtain ⟨z,hz,hl⟩ := Rep.plain_sub n x b ht
      exact ⟨z,Finset.mem_union_left _ hz,hl⟩
    · obtain ⟨z,hz,hl⟩ := ha ht
      exact ⟨z,Finset.mem_union_right _ hz,hl⟩

theorem restore {n : ℕ} {x b : Shape} {z : Shape × Shape} (hl : labelling x b z) :
    ValidShape n x b ↔ admissible n z := by
  obtain ⟨e,f,rfl,rfl⟩ := hl
  rw [show admissible n z ↔ ValidShape n z.1 z.2 from (fixed_shapes n _ _).symm]
  constructor
  · intro h
    have ht := permute_target (Relabel.relabel e h) f.symm
    rw [show (z.2 ∘ f) ∘ f.symm = z.2 from funext fun i => by simp] at ht
    exact ht
  · intro h
    apply Relabel.relabel e.symm
    rw [show (z.1 ∘ e) ∘ e.symm = z.1 from funext fun i => by simp]
    exact permute_target h f

theorem all_pairs (n : ℕ) (x b : Shape) :
    ValidShape n x b ↔ Dilated n x b ∨ Folded n x b ∨
      ∃ z ∈ representatives n, admissible n z ∧ labelling x b z := by
  constructor
  · intro h
    rcases (tested_pair n x b).mp h with hd|hf|⟨hs,_⟩
    · exact .inl hd
    · exact .inr (.inl hf)
    obtain ⟨z,hz,hl⟩ := represented n x b hs
    exact .inr (.inr ⟨z,hz,(restore hl).mp h,hl⟩)
  · rintro (hd|hf|⟨_,_,hv,hl⟩)
    · exact (shape_iff n x b).mpr (.inl hd)
    · exact folded_valid hf
    · exact (restore hl).mpr hv

theorem erdos634 (n : ℕ) :
    OrdinaryTiling n ↔ exceptional n ∨ ∃ z ∈ representatives n, admissible n z := by
  constructor
  · intro h
    rcases (finite_test n).mp h with he|⟨⟨x,b⟩,hs,hv⟩
    · exact .inl he
    obtain ⟨z,hz,hl⟩ := represented n x b hs
    exact .inr ⟨z,hz,(restore hl).mp ((fixed_shapes n x b).mpr hv)⟩
  · rintro (he|⟨⟨x,b⟩,_,hv⟩)
    · exact occurs he
    · exact (ordinary_shapes n).mpr ⟨x,b,(fixed_shapes n x b).mpr hv⟩

theorem result (n : ℕ) :
    (OrdinaryTiling n ↔ exceptional n ∨ ∃ z ∈ representatives n, admissible n z) ∧
    (∀ x b, ValidShape n x b ↔ Dilated n x b ∨ Folded n x b ∨
      ∃ z ∈ representatives n, admissible n z ∧ labelling x b z) ∧
    (representatives n).card ≤ 58387 + 1025*(n+1)^2 ∧
    ((tiles n).Infinite ↔ exceptional n) ∧ ((targets n).Infinite ↔ exceptional n) ∧
    ({z : Shape × Shape | ValidShape n z.1 z.2}.Infinite ↔ exceptional n) ∧
    Fintype.card (Kind × ↥(RootList.smallRows n)) ≤ 168*(n+1)^2 ∧
    (∀ k m, (gate n k m).natDegree ≤ 6) ∧
    (∀ k m, (∑ j, m j) ≤ n → ∀ i, ((gate n k m).coeff i).natAbs ≤ 54*n^2 + 81*n) ∧
    Fintype.card (Plan n) = (3*(n+1)).choose n * 12^n :=
  ⟨erdos634 n,all_pairs n,representative_bound n,tiles_infinite n,targets_infinite n,
    pairs_infinite n,short_index_bound n,gate_degree n,fun k _ h => gate_height k h,card_plan n⟩

end EP634.Fan
end
