import EP634.Cubic
import EP634.Project
import EP634.FactorMap
import EP634.Interpolate
import EP634.Equivalence

/-!
Equality of two sampled characteristic polynomials replaces the existential
choice of a matching. Lengths are strictly positive before cancellation.
-/
noncomputable section
namespace EP634.Plane.Poly

variable {n : ℕ}
private theorem eval_projFactor (a b p : Point) (hab : a ≠ b) (s z : ℕ) :
    projFactor a b p s z =
      dist2 a b * ((z : ℝ) - (key a b p).eval (s : ℝ)) := by
  have hn : dist2 a b ≠ 0 := (dist2_pos_ne hab).ne'
  change dist2 a b * ((z : ℝ) - p.1 - p.2 * (s : ℝ)) -
    ((b.1-a.1)^2 * (s : ℝ)^2 + (b.1-a.1)*(b.2-a.2) * (s : ℝ)^3) = _
  simp only [key, Polynomial.eval_add,Polynomial.eval_mul,Polynomial.eval_pow,
    Polynomial.eval_X,Polynomial.eval_C]
  field_simp
  ring

theorem mismatch_iff (x : Coords n) (ht : (target x).Pos) (ho : ∀ i, (tile x i).Pos) :
    (∀ s z, mismatch x s z = 0) ↔ Matched (target x) (tile x) := by
  let a := src (target x) (tile x)
  let b := dst (target x) (tile x)
  have hn (i : Slot n) : a i ≠ b i := slot_ne ht ho i
  let f := fun i => key (a i) (b i) (a i)
  let g := fun i => key (a i) (b i) (b i)
  have hp : (∏ i, dist2 (a i) (b i)) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun i _ => (dist2_pos_ne (hn i)).ne'
  have hs (s : Nodes n) (z : Values n) :
      mismatch x s z = 0 ↔
      (∏ i, ((z.val : ℝ) - (f i).eval (s.val : ℝ))) =
        ∏ i, ((z.val : ℝ) - (g i).eval (s.val : ℝ)) := by
    simp only [mismatch,src_eq,dst_eq,sub_eq_zero]
    change ((∏ i, projFactor (a i) (b i) (a i) s.val z.val) =
      ∏ i, projFactor (a i) (b i) (b i) s.val z.val) ↔ _
    simp only [eval_projFactor _ _ _ (hn _),Finset.prod_mul_distrib,mul_right_inj' hp]
    rfl
  simp_rw [hs]
  rw [Proj.interpolate f g (fun i => key_degree _ _ _) (fun i => key_degree _ _ _),
    Proj.products_iff,matched_iff_perm]
  exact exists_congr (fun e => forall_congr' (fun i => key_eq_iff (hn i) (hn (e i))))

end EP634.Plane.Poly
end
