import EP634.FanRowCount
import EP634.FanCandidates

/-! A single row has at most one entry larger than the square root of 3n.
This reduces the number of univariate equations to quadratic order. -/
noncomputable section
open scoped Classical
namespace EP634.Fan.RootList
open Code Structure Heron Polynomial

private theorem small_of_le {n a : ℕ} {u L g h : ℝ} (hp : 0 < h)
    (hu : 0 < u) (hm : (a:ℝ)*u ≤ L) (he : h*L^2 = n*g) (hg : g ≤ 3*h*u^2) :
    a ≤ Nat.sqrt (3*n) := by
  have hl : h*((a:ℝ)*u)^2 ≤ h*L^2 :=
    mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hm _) hp.le
  rw [he] at hl
  have hq : (a:ℝ)^2 * (h*u^2) ≤ 3*n*(h*u^2) := by
    calc
      _ = h*((a:ℝ)*u)^2 := by ring
      _ ≤ (n:ℝ)*g := hl
      _ ≤ (n:ℝ)*(3*h*u^2) := mul_le_mul_of_nonneg_left hg (by positivity)
      _ = _ := by ring
  have hz := (mul_le_mul_right (by positivity : 0 < h*u^2)).mp hq
  exact Nat.le_sqrt'.mpr (by exact_mod_cast hz)

def shortSeeds (n : ℕ) : Finset Seed :=
  Finset.univ.biUnion fun i : Kind × ↥(smallRows n) =>
    ((gate n i.1 (fun j => (i.2.val j).val)).aroots ℝ).toFinset.image (seed i.1)

theorem small_seed {n : ℕ} {s : Seed} (hs : s ∈ seeds n) (hpos : ∀ i, 0 < s.2 i)
    (bound : ∀ {k : Kind} {t : ℝ}, (∀ i, 0 < model (family k) t i) →
      ∀ i j, i ≠ j → (gh k t).1 ≤ 3 * (gh k t).2 *
        (max (model (family k) t i) (model (family k) t j))^2 ∧ 0 < (gh k t).2) :
    s ∈ shortSeeds n := by
  obtain ⟨⟨k,m⟩,_,hz⟩ := Finset.mem_biUnion.mp hs
  obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp hz
  let X := model (family k) t
  have hp (i : Fin 3) : 0 < X i := by
    have hi := hpos i
    change 0 < Real.sqrt (Real.sqrt (16 / H X)) * X i at hi
    exact pos_of_mul_pos_right hi (Real.sqrt_nonneg _)
  have he : aeval t (gate n k (fun j => (m.val j).val)) = (0:ℝ) :=
    (mem_aroots.mp (Multiset.mem_toFinset.mp ht)).2
  rw [gate_eval] at he
  let L := ∑ j, ((m.val j).val : ℝ)*X j
  have hl (i : Fin 3) : ((m.val i).val : ℝ)*X i ≤ L :=
    Finset.single_le_sum (f:=fun j => ((m.val j).val : ℝ)*X j)
      (fun j _ => mul_nonneg (by positivity) (hp j).le) (Finset.mem_univ i)
  have hm : m.val ∈ smallRows n := by
    refine Finset.mem_filter.mpr ⟨m.property,?_⟩
    intro i j hij
    obtain ⟨hg,hh⟩ := bound (k:=k) (t:=t) hp i j hij
    change (gh k t).1 ≤ 3*(gh k t).2*(max (X i) (X j))^2 at hg
    rcases le_total (X i) (X j) with hc|hc
    · rw [max_eq_right hc] at hg
      exact .inr (small_of_le hh (hp j) (hl j) (sub_eq_zero.mp he) hg)
    · rw [max_eq_left hc] at hg
      exact .inl (small_of_le hh (hp i) (hl i) (sub_eq_zero.mp he) hg)
  exact Finset.mem_biUnion.mpr ⟨(k,⟨m.val,hm⟩),Finset.mem_univ _,Finset.mem_image.mpr ⟨t,ht,rfl⟩⟩

theorem small_pairs {n : ℕ}
    (bound : ∀ {k : Kind} {t : ℝ}, (∀ i, 0 < model (family k) t i) →
      ∀ i j, i ≠ j → (gh k t).1 ≤ 3 * (gh k t).2 *
        (max (model (family k) t i) (model (family k) t j))^2 ∧ 0 < (gh k t).2) :
    sixPairs n ⊆ ((shortSeeds n ×ˢ Finset.univ) ×ˢ Finset.univ).image (make n) := by
  rintro ⟨x,b⟩ h
  have hp := (six_valid h).2.1
  obtain ⟨⟨⟨s,e⟩,f⟩,hw,he⟩ := Finset.mem_image.mp (Finset.mem_filter.mp h).1
  have hs (j : Fin 3) : 0 < s.2 j := by
    have ht : s.2 ∘ e.symm = x := congrArg Prod.fst he
    have hj := hp (e j)
    rw [← ht,Function.comp_apply,e.symm_apply_apply] at hj
    exact hj
  have hm := small_seed (Finset.mem_product.mp (Finset.mem_product.mp hw).1).1 hs bound
  exact Finset.mem_image.mpr ⟨((s,e),f),Finset.mem_product.mpr
    ⟨Finset.mem_product.mpr ⟨hm,Finset.mem_univ _⟩,Finset.mem_univ _⟩,he⟩

end EP634.Fan.RootList
end
