import EP634.Normalize
import EP634.Projection
import EP634.Slim

/-! Normalization removes n+4 real variables, including every orientation witness. -/
noncomputable section
namespace EP634.Slim
open EP634.Plane EP634.Plane.Poly
variable {n : ℕ}

def area2 (t : Triangle) : ℝ := det t.a t.b t.c

theorem form_iff (hn : 0 < n) (x : Key n → ℝ) :
    form x = 0 ↔
      area2 (target (unpack x)) = (n : ℝ) ∧
      (∀ i, area2 (tile (unpack x) i) = 1) ∧
      (∀ i j, (tile (unpack x) i).Congruent (tile (unpack x) j)) ∧
      Matched (target (unpack x)) (tile (unpack x)) := by
  let y := unpack x
  have ht : area2 (target y) = x (.inl 0) * x (.inl 2) := by
    change (x (.inl 0) - 0) * (x (.inl 2) - 0) - (0-0)*(x (.inl 1)-0) = _
    ring
  have ho : (orient (y none))^2 = 1 := by
    change (_ * (0 : ℝ)^2 - 1)^2 = 1
    ring
  have hi (i : Fin n) : orient (y (some i)) = area2 (tile y i) - 1 := by
    change area2 (tile y i) * (1 : ℝ)^2 - 1 = _
    ring
  have hp (i : Fin n) := sq_nonneg (area2 (tile y i) - 1)
  have hq (i j : Fin n) := sq_nonneg (shape (sidesR (y (some i))) (sidesR (y (some j))))
  have hr (s : Nodes n) (z : Values n) := sq_nonneg (mismatch y s z)
  have hs (i : Fin n) := sum_nonneg_real (hq i)
  have hz (s : Nodes n) := sum_nonneg_real (hr s)
  change cubicR y - 1 + _ = 0 ↔ _
  rw [← ht,cubicR,Fintype.sum_option,ho,add_assoc,add_sub_cancel_left,add_comm,
      add_eq_zero_iff_of_nonneg (sq_nonneg _) (add_nonneg
        (sum_nonneg_real (fun i : Fin n => sq_nonneg (orient (y (some i)))))
        (add_nonneg (sum_nonneg_real hs) (sum_nonneg_real hz)))]
  simp only [hi]
  rw [add_eq_zero_iff_of_nonneg (sum_nonneg_real hp)
        (add_nonneg (sum_nonneg_real hs) (sum_nonneg_real hz)),
      add_eq_zero_iff_of_nonneg (sum_nonneg_real hs) (sum_nonneg_real hz),
      sum_zero_real hp, sum_zero_real hs, sum_zero_real hz]
  simp only [sum_zero_real (hq _),sum_zero_real (hr _),sq_eq_zero_iff,sub_eq_zero,shape_eq_zero]
  refine and_congr_right fun ht' => and_congr_right fun hi' => and_congr Iff.rfl ?_
  have hT : (target y).Pos := show 0 < area2 (target y) from ht'.symm ▸
    (show (0:ℝ) < n by exact_mod_cast hn)
  have hI (i : Fin n) : (tile y i).Pos := show 0 < area2 (tile y i) from
    (hi' i).symm ▸ zero_lt_one
  exact mismatch_iff y hT hI

def pack (T : Triangle) (ts : Fin n → Triangle) : Key n → ℝ
  | .inl j => ![T.b.1,T.c.1,T.c.2] j
  | .inr (i,j) => ![(ts i).a.1,(ts i).a.2,(ts i).b.1,(ts i).b.2,(ts i).c.1,(ts i).c.2] j

theorem tileable_iff_slim (n : ℕ) : Tileable n ↔ 0 < n ∧
    ∃ x : Key n → ℝ, MvPolynomial.eval₂ (Int.castRingHom ℝ) x (slimPoly n) = 0 := by
  simp only [eval_slim]
  constructor
  · intro h
    obtain ⟨T,ts,ha,hb,ht,ho,hc,hm⟩ := normal_form h
    refine ⟨h.1,pack T ts,(form_iff h.1 _).mpr ?_⟩
    have h1 : target (unpack (pack T ts)) = T := by
      change Triangle.mk (0,0) (T.b.1,0) (T.c.1,T.c.2) = T
      rw [← ha, ← hb]
    have h2 : tile (unpack (pack T ts)) = ts := rfl
    rw [h1,h2]
    exact ⟨ht,ho,hc,hm⟩
  · rintro ⟨hn,x,hx⟩
    obtain ⟨ht,ho,hc,hm⟩ := (form_iff hn x).mp hx
    apply (tileable_iff_matched n).mpr
    refine ⟨hn,target (unpack x),tile (unpack x),?_,?_,hc,hm⟩
    · change 0 < area2 _
      rw [ht]
      exact_mod_cast hn
    · intro i
      change 0 < area2 _
      rw [ho i]
      exact zero_lt_one

end EP634.Slim
end
