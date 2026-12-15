import EP634.FanSeeds

/-! At most one long multiplicity per boundary row. -/
noncomputable section
namespace EP634.Fan.RootList

def smallRows (n : ℕ) : Finset (Fin 3 → Fin (n+1)) :=
  (rows n).filter fun m => ∀ i j, i ≠ j →
    (m i).val ≤ Nat.sqrt (3*n) ∨ (m j).val ≤ Nat.sqrt (3*n)

theorem smallRows_bound (n : ℕ) : (smallRows n).card ≤ 12*(n+1)^2 := by
  let s := Nat.sqrt (3*n)
  let C := Fin 3 × Fin (n+1) × Fin (s+1) × Fin (s+1)
  let read (w : C) : Fin 3 → ℕ :=
    let u := w.2.1.val
    let v := w.2.2.1.val
    let z := w.2.2.2.val
    if w.1 = 0 then ![u,v,z] else if w.1 = 1 then ![v,u,z] else ![v,z,u]
  let value (m : Fin 3 → Fin (n+1)) (i : Fin 3) := (m i).val
  have hin : Function.Injective value := fun _ _ h => funext fun i => Fin.ext (congrFun h i)
  have cover : (smallRows n).image value ⊆ Finset.univ.image read := by
    intro g hg
    obtain ⟨m,hm,rfl⟩ := Finset.mem_image.mp hg
    have h (i j : Fin 3) (he : i ≠ j) : (m i).val ≤ s ∨ (m j).val ≤ s :=
      (Finset.mem_filter.mp hm).2 i j he
    have h01 := h 0 1 (by decide)
    have h02 := h 0 2 (by decide)
    have h12 := h 1 2 (by decide)
    let small (i : Fin 3) (hi : (m i).val ≤ s) : Fin (s+1) := ⟨_,Nat.lt_succ_of_le hi⟩
    apply Finset.mem_image.mpr
    by_cases ha : (m 0).val ≤ s
    · rcases h12 with hb|hc
      · refine ⟨(2,m 2,small 0 ha,small 1 hb),Finset.mem_univ _,?_⟩
        funext i
        fin_cases i <;> rfl
      · refine ⟨(1,m 1,small 0 ha,small 2 hc),Finset.mem_univ _,?_⟩
        funext i
        fin_cases i <;> rfl
    · refine ⟨(0,m 0,small 1 (h01.resolve_left ha),small 2 (h02.resolve_left ha)),
        Finset.mem_univ _,?_⟩
      funext i
      fin_cases i <;> rfl
  have hs : s^2 ≤ 3*n := Nat.sqrt_le' _
  have hh : (s+1)^2 ≤ 4*(n+1) := by
    have hu : 6*s ≤ s^2+9 := by
      rcases le_total s 3 with h|h <;> nlinarith
    nlinarith
  calc
    _ = ((smallRows n).image value).card := (Finset.card_image_of_injective _ hin).symm
    _ ≤ (Finset.univ.image read).card := Finset.card_le_card cover
    _ ≤ Fintype.card C := Finset.card_image_le.trans_eq Finset.card_univ
    _ = 3*(n+1)*(s+1)^2 := by
      simp only [C,Fintype.card_prod,Fintype.card_fin]
      ring
    _ ≤ 3*(n+1)*(4*(n+1)) := Nat.mul_le_mul_left _ hh
    _ = 12*(n+1)^2 := by ring

end EP634.Fan.RootList
end
