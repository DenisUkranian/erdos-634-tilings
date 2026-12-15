import EP634.InventoryBase
import EP634.TurnBase

/-!
Counting angle labels at each geometric point. The total multiplicity is
deduced from the angle identities alone, without an Euler formula.
-/
noncomputable section
open scoped Classical
namespace EP634.Plane.Turn

variable {n : ℕ} {x y : Fin 3 → ℝ}

private def cornersOf (t : Triangle) : Fin 3 → Point := ![t.a,t.b,t.c]

private def tally (v : Fin n → Fin 3 → Point) (p : Point) (j : Fin 3) : ℕ :=
  ∑ i, if v i j = p then (1 : ℕ) else 0

private def away (T : Triangle) (v : Fin n → Fin 3 → Point) : Finset Point :=
  (Finset.univ.image (fun u : Fin n × Fin 3 => v u.1 u.2)).filter
    (fun p => p ≠ T.a ∧ p ≠ T.b ∧ p ≠ T.c)

private theorem away_mem (T : Triangle) (v : Fin n → Fin 3 → Point) (i : Fin n) (j : Fin 3) :
    v i j ∈ away T v ↔ v i j ≠ T.a ∧ v i j ≠ T.b ∧ v i j ≠ T.c := by
  have h : v i j ∈ Finset.univ.image (fun u : Fin n × Fin 3 => v u.1 u.2) :=
    Finset.mem_image.mpr ⟨(i,j), Finset.mem_univ _,rfl⟩
  exact Finset.mem_filter.trans (and_iff_right h)

private theorem corner_or_away {T : Triangle} (hT : T.Pos) (v : Fin n → Fin 3 → Point)
    (i : Fin n) (j : Fin 3) :
    (∑ r, if v i j = cornersOf T r then (1 : ℕ) else 0) +
      (∑ p ∈ away T v, if v i j = p then (1 : ℕ) else 0) = 1 := by
  obtain ⟨hab,hbc,hca⟩ := distinct hT
  simp only [Fin.sum_univ_three,Finset.sum_ite_eq,away_mem]
  by_cases h₁ : v i j = T.a
  · simp [cornersOf,h₁,hab,hca.symm]
  by_cases h₂ : v i j = T.b
  · simp [cornersOf,h₂,hab.symm,hbc]
  by_cases h₃ : v i j = T.c
  · simp [cornersOf,h₃,hca,hbc.symm]
  simp [cornersOf,h₁,h₂,h₃]

private theorem tally_total {T : Triangle} (hT : T.Pos) (v : Fin n → Fin 3 → Point)
    (j : Fin 3) :
    (∑ r, tally v (cornersOf T r) j) + ∑ p ∈ away T v, tally v p j = n := by
  unfold tally
  rw [Finset.sum_comm,Finset.sum_comm (s := away T v),← Finset.sum_add_distrib]
  simp_rw [corner_or_away hT v]
  simp

private theorem tally_eval (θ : Point → Point → Point → ℝ)
    (ts : Fin n → Triangle) (σ : Fin n → Equiv.Perm (Fin 3))
    (hσ : ∀ i j, angles θ (ts i) j = x (σ i j)) (p : Point) :
    ∑ j, (tally (fun i j => cornersOf (ts i) ((σ i).symm j)) p j : ℝ) * x j =
      ∑ i, atPoint θ (ts i) p := by
  simp only [tally,Nat.cast_sum,Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Equiv.sum_comp (σ i)]
  simp only [Equiv.symm_apply_apply, ← hσ]
  simp [Fin.sum_univ_three,atPoint,cornersOf,angles,ite_mul]

private theorem inventory_mass {S : Finset Point} {k : Point → ℕ}
    {e : Fin 3 → Fin 3 → ℕ} {c : Point → Fin 3 → ℕ}
    (hx : ∑ i, x i = Real.pi) (hy : ∑ i, y i = Real.pi)
    (hc : ∀ i, ∑ j, (e i j : ℝ) * x j = y i)
    (hi : ∀ p ∈ S, ∑ j, (c p j : ℝ) * x j = (k p : ℝ) * Real.pi)
    (ht : ∀ j, (∑ i, e i j) + ∑ p ∈ S, c p j = n) :
    (∑ p ∈ S, k p) + 1 = n := by
  have H : ((∑ p ∈ S, k p : ℕ) + 1 : ℝ) * Real.pi = (n : ℝ) * Real.pi := by
    calc
      _ = (∑ i, y i) + ∑ p ∈ S, (k p : ℝ) * Real.pi := by
        rw [hy,← Finset.sum_mul,Nat.cast_sum,add_mul,one_mul,add_comm]
      _ = (∑ i, ∑ j, (e i j : ℝ) * x j) + ∑ p ∈ S, ∑ j, (c p j : ℝ) * x j := by
        simp_rw [hc]
        rw [Finset.sum_congr (s₁ := S) rfl hi]
      _ = ∑ j, ((∑ i, e i j : ℕ) + (∑ p ∈ S, c p j : ℕ) : ℝ) * x j := by
        rw [Finset.sum_comm,Finset.sum_comm (s := S),← Finset.sum_add_distrib]
        simp only [Nat.cast_sum,add_mul,Finset.sum_mul]
      _ = _ := by
        simp_rw [← Nat.cast_add,ht]
        rw [← Finset.mul_sum,hx]
  have he := mul_right_cancel₀ Real.pi_ne_zero H
  exact_mod_cast he

theorem inventory (θ : Point → Point → Point → ℝ) {T : Triangle}
    {ts : Fin n → Triangle} (hT : T.Pos) (x : Fin 3 → ℝ)
    (hx : ∑ i, x i = Real.pi) (hy : ∑ i, angles θ T i = Real.pi)
    (hθ : ∀ i, ∃ σ : Equiv.Perm (Fin 3), ∀ j, angles θ (ts i) j = x (σ j))
    (hbal : ∀ p, ∃ k : ℕ, k ≤ 2 ∧ ((T.a=p ∨ T.b=p ∨ T.c=p) → k=0) ∧
      ∑ i, atPoint θ (ts i) p = atPoint θ T p + k * Real.pi) :
    Nonempty (Inventory x (angles θ T) n) := by
  choose σ hσ using hθ
  choose k hk hk₀ hpt using hbal
  let v : Fin n → Fin 3 → Point := fun i j => cornersOf (ts i) ((σ i).symm j)
  have hc : ∀ i, ∑ j, (tally v (cornersOf T i) j : ℝ) * x j = angles θ T i := by
    intro i
    rw [show ∑ j, (tally v (cornersOf T i) j : ℝ) * x j = _ from tally_eval θ ts σ hσ _,
      hpt]
    have h : k (cornersOf T i) = 0 := by
      apply hk₀
      fin_cases i <;> simp [cornersOf]
    rw [h,Nat.cast_zero,zero_mul,add_zero]
    fin_cases i
    · exact atPoint_a θ hT
    · exact atPoint_b θ hT
    · exact atPoint_c θ hT
  have hi : ∀ p ∈ away T v, ∑ j, (tally v p j : ℝ) * x j = (k p : ℝ) * Real.pi := by
    intro p hp
    obtain ⟨ha,hb,hc⟩ := (Finset.mem_filter.mp hp).2
    rw [show ∑ j, (tally v p j : ℝ) * x j = _ from tally_eval θ ts σ hσ _,hpt]
    simp [atPoint,Ne.symm ha,Ne.symm hb,Ne.symm hc]
  exact ⟨⟨away T v,fun i => tally v (cornersOf T i),tally v,k,hc,hi,fun p _ => hk p,
    tally_total hT v,inventory_mass hx hy hc hi (tally_total hT v)⟩⟩

end EP634.Plane.Turn
end
