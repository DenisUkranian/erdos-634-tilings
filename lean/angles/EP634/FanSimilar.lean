import EP634.SimilarPairs
import EP634.InventoryBase
import EP634.SquarePermute

/-! If the three corner inventories use each tile angle exactly once,
they form a permutation. The length factor is fixed by the area ratio. -/
noncomputable section
namespace EP634.Fan
open Heron Code Structure

theorem corner_permutation {n : ℕ} {a y : Fin 3 → ℝ}
    (I : Plane.Turn.Inventory a y n) (hpos : ∀ i, 0 < y i)
    (he : ∀ j, ∑ i, I.e i j = 1) :
    ∃ e : Equiv.Perm (Fin 3), ∀ i, y i = a (e i) := by
  have hem (i) : ∃ j, 0 < I.e i j := by
    by_contra! h
    have hz (j) : I.e i j = 0 := Nat.eq_zero_of_le_zero (h j)
    have h' := I.corners i
    simp [hz] at h'
    exact (hpos i).ne h'
  choose f hf using hem
  have hs (i j k : Fin 3) (hu : 0 < I.e i k) (hv : 0 < I.e j k) : i = j := by
    have ht := he k
    rw [Fin.sum_univ_three] at ht
    fin_cases i <;> fin_cases j <;> simp only [Fin.zero_eta,Fin.mk_one, show (⟨2, by decide⟩ : Fin 3) = 2 by rfl] at * <;> omega
  have hi : Function.Injective f := by
    intro i j h
    exact hs _ _ _ (hf i) (by rw [h]; exact hf j)
  let e := Equiv.ofBijective f (Finite.injective_iff_bijective.mp hi)
  have hn (i) : I.e i (f i) = 1 := by
    have hl : I.e i (f i) ≤ 1 := (Finset.single_le_sum (f:=fun j => I.e j (f i))
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)).trans (he (f i)).le
    exact le_antisymm hl (hf i)
  refine ⟨e,fun i => ?_⟩
  rw [← I.corners i,Finset.sum_eq_single (f i),hn,Nat.cast_one,one_mul]
  · rfl
  · intro j _ hne
    obtain ⟨k,rfl⟩ := (Finite.surjective_of_injective hi) j
    have hz : I.e i (f k) = 0 := Nat.eq_zero_of_not_pos
      (fun h => hne (congrArg f (hs k i _ (hf k) h)))
    rw [hz,Nat.cast_zero,zero_mul]
  · simp

theorem top_similar {n : ℕ} {x b a y : Fin 3 → ℝ}
    (h : Code.ValidShape n x b) (I : Plane.Turn.Inventory a y n)
    (hpos : ∀ i, 0 < y i) (he : ∀ j, ∑ i, I.e i j = 1)
    (hx : ∃ c : ℝ, 0 < c ∧ ∀ i, x i = c * Real.sin (a i))
    (hb : ∃ d : ℝ, 0 < d ∧ ∀ i, b i = d * Real.sin (y i)) :
    ∃ e : Equiv.Perm (Fin 3), ∀ i, b i = Real.sqrt n * x (e i) := by
  obtain ⟨e,he'⟩ := corner_permutation I hpos he
  obtain ⟨c,hc,hx⟩ := hx
  obtain ⟨d,hd,hb⟩ := hb
  let t := d/c
  have ht : 0 < t := div_pos hd hc
  have hh (i) : b i = t * x (e i) := by
    rw [hb,hx,he',← mul_assoc,div_mul_cancel₀ d hc.ne']
  have hs : H b = t^4 * H (x ∘ e) := by
    rw [funext hh]
    simp only [H,Function.comp_apply]
    ring
  obtain ⟨h₁,h₂,_⟩ := constraint h
  rw [Relabel.perm_H,h₁,h₂] at hs
  have heq : (t^2)^2 = (n:ℝ)^2 := by linarith
  have hsq : t^2 = n := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp heq with hp|hp
    · exact hp
    · linarith [sq_nonneg t,Nat.cast_nonneg (α:=ℝ) n]
  have hrt : Real.sqrt n = t := by rw [← hsq, Real.sqrt_sq ht.le]
  exact ⟨e,fun i => by rw [hrt,hh]⟩

end EP634.Fan
end
