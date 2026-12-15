import EP634.TwoBounds
import EP634.TwoOpen

/-! A polynomial of bounded absolute degree for each chart, independent of the traversal. -/
noncomputable section
namespace EP634.Two
open Heron MvPolynomial

def locus (n : ℕ) (M : Four.Mat) (σ : Equiv.Perm (Fin 3)) : P2 :=
  Four.heron (Four.action M (vertex σ X)) - (n:P2)^2 * Four.heron (vertex σ X)

private theorem ev_heron {k : ℕ} (b : Fin k → ℝ) (v : Fin 3 → MvPolynomial (Fin k) ℤ) :
    ev b (Four.heron v) = H (fun i => ev b (v i)) := by
  simp only [Four.heron,H,map_mul,map_add,map_sub,map_neg]

theorem ev_heron_act {k : ℕ} (b : Fin k → ℝ) (v : Fin 3 → MvPolynomial (Fin k) ℤ)
    (M : Four.Mat) :
    ev b (Four.heron (Four.action M v)) = H (act M (fun i => ev b (v i))) := by
  rw [ev_heron]
  simp only [Four.action,act,map_sum,map_mul,map_intCast]
  rfl

theorem ev_locus (n : ℕ) (M : Four.Mat) (σ : Equiv.Perm (Fin 3)) (b : Fin 2 → ℝ) :
    ev b (locus n M σ) = defect n M (vertex σ b) := by
  rw [locus,map_sub,map_mul,map_pow,map_natCast,ev_heron_act,ev_heron]
  simp only [defect, ev_vertex]

private theorem degree_heron {v : Fin 3 → P2} (h : ∀ i, (v i).totalDegree ≤ 6) :
    (Four.heron v).totalDegree ≤ 24 := by
  have add {u w : P2} (hu : u.totalDegree ≤ 6) (hw : w.totalDegree ≤ 6) :
      (u+w).totalDegree ≤ 6 := (totalDegree_add _ _).trans (max_le hu hw)
  have sub {u w : P2} (hu : u.totalDegree ≤ 6) (hw : w.totalDegree ≤ 6) :
      (u-w).totalDegree ≤ 6 := (totalDegree_sub _ _).trans (max_le hu hw)
  have mul {u w : P2} {a b : ℕ} (hu : u.totalDegree ≤ a) (hw : w.totalDegree ≤ b) :
      (u*w).totalDegree ≤ a+b := (totalDegree_mul _ _).trans (Nat.add_le_add hu hw)
  have hn : (-v 0).totalDegree ≤ 6 := by rw [totalDegree_neg]; exact h 0
  exact mul (mul (mul (add (add (h 0) (h 1)) (h 2))
    (add (add hn (h 1)) (h 2))) (add (sub (h 0) (h 1)) (h 2))) (sub (add (h 0) (h 1)) (h 2))

theorem locus_degree (n : ℕ) (M : Four.Mat) (σ : Equiv.Perm (Fin 3)) :
    (locus n M σ).totalDegree ≤ 24 := by
  have hv (i) := (vertex_size σ i).1
  have hc : (n:P2).totalDegree ≤ 0 := by
    simpa using (totalDegree_C (σ:=Fin 2) (n:ℤ)).le
  refine (totalDegree_sub _ _).trans (max_le (degree_heron ?_) ?_)
  · intro i
    refine totalDegree_finsetSum_le (fun j _ => ?_)
    apply (totalDegree_mul _ _).trans
    have hj : (M i j : P2).totalDegree = 0 := by
      simpa using (totalDegree_C (σ:=Fin 2) (M i j))
    rw [hj,zero_add]
    exact hv j
  · exact (totalDegree_mul _ _).trans (Nat.add_le_add
      ((totalDegree_pow _ _).trans (Nat.mul_le_mul_left _ hc)) (degree_heron hv))

theorem locus_ne (n : ℕ) (M : Four.Mat) (σ : Equiv.Perm (Fin 3)) (hn : 0 < n)
    (hs : ¬∃ k : ℕ, n = k^2) :
    ∃ b : Fin 2 → ℝ, ev b (locus n M σ) ≠ 0 := by
  by_contra! h
  apply hs
  apply identity_square M hn
  intro x
  apply sub_eq_zero.mp
  exact chart_detects n M σ (fun b => (ev_locus n M σ b).symm.trans (h b)) x

end EP634.Two
end
