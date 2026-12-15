import EP634.SquarePermute
import EP634.TernaryEquation
import EP634.TwoShape
import EP634.TwoBounds

/-! A family of bivariate integer polynomials without side conditions. -/
namespace EP634.Structure
open MvPolynomial Box
variable {n : ℕ}

@[noinline, nospecialize] def equation (n : ℕ) (M : Four.Mat)
    (i : Ordered.Index n) :=
  Two.q2 (Equiv.refl _) (ternary n M i)

theorem two_iff (n : ℕ) : OrdinaryTiling n ↔
    0 < n ∧ ∃ M ∈ matrices n, ∃ (i : Ordered.Index n) (y : Fin 2 → ℝ),
      eval₂ (Int.castRingHom ℝ) y (equation n M i) = 0 := by
  constructor
  · intro h
    obtain ⟨x,b,hx⟩ := (Code.ordinary_shapes _).mp h
    obtain ⟨σ,y,d,hd,he⟩ := Two.cover x hx.2.1 (constraint hx).1
    let x' : Shape := fun j => d * Two.vertex (Equiv.refl _) y j
    have he' : x' ∘ σ = x := he
    have h' : Code.ValidShape n x' b := Relabel.relabel σ (he' ▸ hx : Code.ValidShape n (x' ∘ σ) b)
    obtain ⟨_,_,M,hM,rfl,_⟩ := constraint h'
    obtain ⟨i,hi⟩ := valid_to_three h'
    exact ⟨hx.1,M,hM,i,y,(Two.q2_iff (Equiv.refl _) (ternary n M i) y).mpr ⟨d,hd,hi⟩⟩
  · rintro ⟨hn,M,_,i,y,h⟩
    obtain ⟨d,_,hd⟩ := (Two.q2_iff (Equiv.refl _) (ternary n M i) y).mp h
    exact three_sound hn hd

theorem eq_bounds {M : Four.Mat} (h : M ∈ matrices n)
    (i : Ordered.Index n) :
    (equation n M i).totalDegree ≤ Two.degBound n ∧
    weight (equation n M i) ≤ 2^Two.coeffBits n :=
  Two.bounds (Equiv.refl _) (magnitude h) (Ordered.bounds i).1 (Ordered.bounds i).2.1

theorem eq_sharp {M : Four.Mat} (h : M ∈ matrices n)
    (i : Ordered.Index n) {k : ℕ} (hk : n ≤ 2^k) :
    (equation n M i).totalDegree ≤ Two.degBound n ∧
    weight (equation n M i) ≤ 2^((11476149+777624*k)*(n+1)^2) :=
  Two.bounds_sharp (Equiv.refl _) (magnitude h) (Ordered.bounds i).1 (Ordered.bounds i).2.1 hk

theorem terms {M : Four.Mat} (h : M ∈ matrices n) (i : Ordered.Index n) :
    (equation n M i).support.card ≤ (2 + Two.degBound n).choose 2 := by
  have hs := simplex_count (equation n M i).support (Two.degBound n) (by
    intro d hd
    have hh := le_totalDegree hd
    rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at hh
    exact hh.trans (eq_bounds h i).1)
  rw [Fintype.card_fin] at hs
  exact hs

theorem number (n : ℕ) :
    (matrices n).card * Code.count n ≤ 4 * (n+11).choose 9 * 81^n := by
  exact (Nat.mul_le_mul (card_bound n) (Ordered.count_bound n)).trans
    (le_of_eq (by ring))

end EP634.Structure
