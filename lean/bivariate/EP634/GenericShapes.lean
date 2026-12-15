import EP634.ShapeTables
import EP634.SquareShapes

/-!
# Counts for a prescribed generic tile

One integer relation of degree at most four in two side ratios is necessary
for every nonstandard pair. The bound on its coefficient sum uses the global
budget for the boundary, not a separate bound for each entry.
-/
noncomputable section
namespace EP634.Structure
open Heron Code MvPolynomial Box

def ratios (x : Shape) : Fin 2 → ℝ := ![x 1 / x 0, x 2 / x 0]

def quarticFree (x : Shape) : Prop :=
  ∀ p : MvPolynomial (Fin 2) ℤ, p.totalDegree ≤ 4 → aeval (ratios x) p = 0 → p = 0

namespace Relations

abbrev P := MvPolynomial (Fin 2) ℤ

def triple : Fin 3 → P := ![1,X 0,X 1]

def relation (n : ℕ) (M : Four.Mat) : P :=
  Four.heron (Four.action M triple) - (n:P)^2 * Four.heron triple

theorem relation_eval (n : ℕ) (M : Four.Mat) (z : Fin 2 → ℝ) :
    aeval z (relation n M) = defect n M ![1,z 0,z 1] := by
  have e : (fun i => aeval z (triple i)) = ![1,z 0,z 1] := by
    ext i
    fin_cases i <;> simp [triple]
  have a : (fun i => aeval z (Four.action M triple i)) = act M ![1,z 0,z 1] := by
    funext i
    simp only [Four.action,map_sum,map_mul,map_intCast,act]
    exact Finset.sum_congr rfl fun j _ => congrArg _ (congrFun e j)
  have h (x : Fin 3 → P) : aeval z (Four.heron x) = H (fun i => aeval z (x i)) := by
    simp only [Four.heron,H,map_mul,map_neg,map_add,map_sub]
  rw [relation,map_sub,map_mul,map_pow,map_natCast,h,h,e,a,defect]

theorem relation_nonzero {n : ℕ} {M : Four.Mat} (hM : M ∈ curves n) :
    relation n M ≠ 0 := by
  have h := proper_nonzero n (matrices n) M hM
  obtain ⟨t,s,_,_,_,_,hd⟩ := choose_direction n M h
  let z : Fin 2 → ℝ := ![-(t:ℝ),-(s:ℝ)]
  have e : ![-1,(t:ℝ),(s:ℝ)] =
      (fun i => (-1:ℝ) * ![1,z 0,z 1] i) := by
    ext i
    fin_cases i <;> simp [z]
  intro hz
  exact hd (by rw [e,defect_homogeneous,← relation_eval,hz,map_zero,mul_zero])

theorem relation_zero {n : ℕ} {M : Four.Mat} {x : Shape} (hx : 0 < x 0)
    (hz : defect n M x = 0) : aeval (ratios x) (relation n M) = 0 := by
  have e : ![1,ratios x 0,ratios x 1] = (fun i => (x 0)⁻¹ * x i) := by
    ext i
    fin_cases i <;> simp [ratios,hx.ne',div_eq_inv_mul]
  rw [relation_eval,e,defect_homogeneous,hz,mul_zero]

private def fit (p : P) (d w : ℕ) := p.totalDegree ≤ d ∧ weight p ≤ w

namespace fit
variable {p q : P} {d k w v : ℕ}

private theorem neg (h : fit p d w) : fit (-p) d w := by
  unfold fit
  rw [totalDegree_neg,weight_neg]
  exact h

private theorem add (h : fit p d w) (g : fit q d v) : fit (p+q) d (w+v) :=
  ⟨(totalDegree_add p q).trans (max_le h.1 g.1),
    (weight_add p q).trans (Nat.add_le_add h.2 g.2)⟩

private theorem sub (h : fit p d w) (g : fit q d v) : fit (p-q) d (w+v) := by
  rw [sub_eq_add_neg]
  exact h.add g.neg

private theorem mul (h : fit p d w) (g : fit q k v) : fit (p*q) (d+k) (w*v) :=
  ⟨(totalDegree_mul p q).trans (Nat.add_le_add h.1 g.1),
    (weight_mul p q).trans (Nat.mul_le_mul h.2 g.2)⟩

private theorem nat (a : ℕ) : fit (a:P) 0 a := by
  exact ⟨by simpa using (totalDegree_C (σ:=Fin 2) (a:ℤ)).le,(weight_natCast a).le⟩

private theorem coords (i : Fin 3) : fit (triple i) 1 1 := by
  have ho : fit 1 1 1 := by
    simpa [fit] using (show fit (1:P) 0 1 from by simpa using nat 1)
  fin_cases i
  · exact ho
  · exact ⟨(totalDegree_X _).le,(weight_X _).le⟩
  · exact ⟨(totalDegree_X _).le,(weight_X _).le⟩

private theorem Hbound {x : Fin 3 → P} {w : Fin 3 → ℕ} (h : ∀ i, fit (x i) 1 (w i)) :
    fit (Four.heron x) 4 ((∑ i, w i)^4) := by
  have a := ((h 0).add (h 1)).add (h 2)
  have b := ((h 0).neg.add (h 1)).add (h 2)
  have c := ((h 0).sub (h 1)).add (h 2)
  have d := ((h 0).add (h 1)).sub (h 2)
  rw [Fin.sum_univ_three,pow_succ,pow_succ,pow_two]
  exact ((a.mul b).mul c).mul d

private theorem mapped {n : ℕ} (A : Table n) (i : Fin 3) :
    fit (Four.action (liftTable A) triple i) 1 (∑ j, (A i j).val) := by
  have h (j : Fin 3) : fit (((liftTable A i j):P) * triple j) 1 (A i j).val := by
    simpa only [liftTable,Int.cast_natCast,Nat.mul_one] using
      (nat (A i j).val).mul (coords j)
  rw [Four.action,Fin.sum_univ_three,Fin.sum_univ_three]
  exact ((h 0).add (h 1)).add (h 2)

end fit

theorem relation_bounds {n : ℕ} {M : Four.Mat} (hM : M ∈ matrices n) :
    (relation n M).totalDegree ≤ 4 ∧ weight (relation n M) ≤ (n+2)^4 + 81*n^2 := by
  obtain ⟨A,hA,rfl⟩ := Finset.mem_image.mp hM
  have ht : ∑ i, ∑ j, (A i j).val ≤ n+2 := (Finset.mem_filter.mp hA).2.2.2.2
  have h1 := fit.Hbound (fit.mapped A)
  have h2 : fit (Four.heron triple) 4 81 := by
    simpa using fit.Hbound (w := fun _ => 1) fit.coords
  have h3 := h1.sub (((fit.nat n).mul (fit.nat n)).mul h2)
  rw [relation,pow_two (n:P)]
  refine ⟨h3.1,h3.2.trans (Nat.add_le_add (Nat.pow_le_pow_left ht 4) ?_)⟩
  rw [pow_two,Nat.mul_comm 81]

end Relations

open Relations
variable {n : ℕ} {x b : Shape}

theorem nonstandard_relation (h : ValidShape n x b) (hn : ¬ standard n x b) :
    ∃ p : MvPolynomial (Fin 2) ℤ, p ≠ 0 ∧ p.totalDegree ≤ 4 ∧
      weight p ≤ (n+2)^4 + 81*n^2 ∧ aeval (ratios x) p = 0 := by
  obtain ⟨M,hM,_,hz⟩ := (dichotomy h).resolve_left hn
  obtain ⟨hd,hw⟩ := relation_bounds (proper_subset _ _ hM)
  exact ⟨relation n M,relation_nonzero hM,hd,hw,relation_zero (h.2.1 0) hz⟩

theorem generic_standard (hf : quarticFree x) (h : ValidShape n x b) :
    standard n x b := by
  by_contra hn
  obtain ⟨p,hp,hd,_,hz⟩ := nonstandard_relation h hn
  exact hp (hf p hd hz)

theorem generic_counts (hx : ∀ i, 0 < x i) (hH : H x = 16) (hf : quarticFree x) (n : ℕ) :
    (∃ b, ValidShape n x b) ↔ 0 < n ∧ ∃ k : ℕ, n = k^2 := by
  constructor
  · rintro ⟨b,hb⟩
    obtain ⟨k,_,hk,_⟩ := generic_standard hf hb
    exact ⟨hb.1,k,hk⟩
  · rintro ⟨hn,k,rfl⟩
    have hk : 0 < k := Nat.pos_of_ne_zero (fun hz => by simp [hz] at hn)
    exact ⟨_,square_shapes hk hx hH⟩

theorem independent_counts (hx : ∀ i, 0 < x i) (hH : H x = 16)
    (hi : Function.Injective (aeval (ratios x) : MvPolynomial (Fin 2) ℤ →ₐ[ℤ] ℝ)) (n : ℕ) :
    (∃ b, ValidShape n x b) ↔ 0 < n ∧ ∃ k : ℕ, n = k^2 :=
  generic_counts hx hH (fun _ _ h => hi (h.trans (map_zero _).symm)) n

end EP634.Structure
end
