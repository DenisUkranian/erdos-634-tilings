import EP634.FanReduction
import EP634.FanFoldMatch
import EP634.FanFoldPerm

/-! The two continuous families and all remaining ordered pairs. -/
noncomputable section
open scoped Classical
namespace EP634.Fan
open Code Structure Heron
variable {n : ℕ} {x b : Shape}

def Dilated (n : ℕ) (x b : Shape) : Prop :=
  0 < n ∧ (∀ i, 0 < x i) ∧ H x = 16 ∧ standard n x b

theorem folded_valid (h : Folded n x b) : ValidShape n x b := by
  obtain ⟨l,t,e,f,hl,ht,rfl,hx,hb⟩ := h
  apply Relabel.relabel e
  have h1 : x ∘ e = foldTile t := funext hx
  have h2 : (fun j => (l:ℝ) * foldTarget t j) ∘ f.symm = b := by
    funext j
    simp only [Function.comp_apply,← hb,f.apply_symm_apply]
  rw [h1,← h2]
  exact permute_target (twice_shapes hl ht) _

theorem data_folded (h : ValidShape n x b) (hf : foldData n x b) : Folded n x b := by
  obtain ⟨h2,a,y,e,f,ha,has,hx,hb,hre,ht⟩ := hf
  exact folded_of_match h h2 e f ha has hx hb hre ht

def remainder (n : ℕ) : Finset (Shape × Shape) :=
  (finiteList n).filter (fun z => ¬ Dilated n z.1 z.2 ∧ ¬ Folded n z.1 z.2)

theorem remainder_iff (n : ℕ) (x b : Shape) :
    (x,b) ∈ remainder n ↔ ValidShape n x b ∧ ¬ Dilated n x b ∧ ¬ Folded n x b := by
  rw [remainder,Finset.mem_filter]
  constructor
  · exact fun h => ⟨finiteList_valid h.1,h.2⟩
  · rintro ⟨h,hd,hf⟩
    refine ⟨?_,hd,hf⟩
    rcases main_cases h with hs|ht|hm
    · exact (hd ⟨h.1,h.2.1,(constraint h).1,hs⟩).elim
    · exact (hf (data_folded h ht)).elim
    · exact hm

theorem shape_iff (n : ℕ) (x b : Shape) :
    ValidShape n x b ↔ Dilated n x b ∨ Folded n x b ∨ (x,b) ∈ remainder n := by
  rw [remainder_iff]
  constructor
  · intro h
    by_cases hd : Dilated n x b
    · exact .inl hd
    by_cases hf : Folded n x b
    · exact .inr (.inl hf)
    exact .inr (.inr ⟨h,hd,hf⟩)
  · rintro (⟨hn,hx,hh,hs⟩|hf|⟨h,_,_⟩)
    · exact standard_valid hn hx hh hs
    · exact folded_valid hf
    · exact h

theorem remainder_count (n : ℕ) :
    OrdinaryTiling n ↔ exceptional n ∨ (remainder n).Nonempty := by
  constructor
  · intro h
    obtain ⟨x,b,hv⟩ := (ordinary_shapes n).mp h
    rcases (shape_iff n x b).mp hv with ⟨hn,_,_,k,e,hk,_⟩|⟨k,_,_,_,hk,_,h2,_⟩|hm
    · exact .inl ⟨k,Nat.pos_of_ne_zero (fun he => by simp [hk,he] at hn),.inl hk⟩
    · exact .inl ⟨k,hk,.inr h2⟩
    · exact .inr ⟨_,hm⟩
  · rintro (he|⟨⟨x,b⟩,hz⟩)
    · exact occurs he
    · exact (ordinary_shapes n).mpr ⟨x,b,((remainder_iff n x b).mp hz).1⟩

theorem remainder_le (n : ℕ) : (remainder n).card ≤ (finiteList n).card :=
  Finset.card_filter_le _ _

theorem pairs_infinite (n : ℕ) :
    {z : Shape × Shape | ValidShape n z.1 z.2}.Infinite ↔ exceptional n := by
  constructor
  · intro hi
    by_contra he
    apply hi
    refine (finiteList n).finite_toSet.subset ?_
    rintro ⟨x,b⟩ h
    exact (outside he x b).mpr h
  · intro he hfin
    apply (tiles_infinite n).mpr he
    refine (hfin.image Prod.fst).subset ?_
    rintro x ⟨b,h⟩
    exact ⟨(x,b),h,rfl⟩

end EP634.Fan
end
