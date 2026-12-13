import Erdos634Formal.ScaleWindows
import Erdos634Formal.QuadraticArithmetic

/-!
# Erdős 634: conditional assembly of the quadratic classification

This file formalizes the deduction that is *purely logical* once the
following independent mathematical statements are actually proved:

1. An arithmetic coefficient function C detects exactly the real
   geometric triangle counts.
2. Every geometric count has a primitive square-class base from B.
3. Each base has a complete tail above the given threshold H.

The three inputs are explicit hypotheses of every main theorem here.
They are NOT axioms, and this file does NOT prove any of them.
-/

namespace Erdos634
namespace ClassificationBridge

/-- The positivity flag corresponding to the coefficient C_(d r²). -/
def enabled (C : ℕ → ℕ) (d r : ℕ) : Bool :=
  decide (0 < C (d * r ^ 2))

/-- The residue form, with multiples of H in the first branch. -/
def NormalForm (Base : ℕ → Prop) (C H : ℕ → ℕ) (N : ℕ) : Prop :=
  ∃ d : ℕ, Base d ∧
    ((∃ k : ℕ, N = d * (H d * (k + 1)) ^ 2) ∨
     (∃ r k : ℕ, 0 < r ∧ r < H d ∧
       N = d * (ScaleWindows.generator (H d) (enabled C d) r +
         H d * k) ^ 2))

/-- For a fixed base, the coefficient test and eventual construction
make membership equivalent to the generic finite-window condition. -/
theorem count_iff_window
    (Count : ℕ → Prop) (Base : ℕ → Prop) (C H : ℕ → ℕ)
    (hcoeff : ∀ N, Count N ↔ 0 < C N)
    (htail : ∀ d m, Base d → H d ≤ m → Count (d * m ^ 2))
    (d m : ℕ) (hd : Base d) (hm : 0 < m) :
    Count (d * m ^ 2) ↔
      ScaleWindows.WindowSpectrum (H d) (enabled C d) m := by
  constructor
  · intro hCount
    by_cases hsmall : m < H d
    · right
      right
      have hc : 0 < C (d * m ^ 2) := (hcoeff _).mp hCount
      exact ⟨hm, by simp [enabled, hc]⟩
    · right
      left
      omega
  · intro h
    rcases h with hzero | hlarge | ⟨_, hflag⟩
    · omega
    · exact htail d m hd hlarge
    · have hc : 0 < C (d * m ^ 2) := by
        simpa [enabled] using hflag
      exact (hcoeff _).mpr hc

/-- The complete quadratic normal form follows with NO new existential
geometry search, conditional precisely on the three stated inputs. -/
theorem classification_from_three_inputs
    (Count : ℕ → Prop) (Base : ℕ → Prop) (C H : ℕ → ℕ)
    (hcoeff : ∀ N, Count N ↔ 0 < C N)
    (hbase : ∀ N, Count N →
      ∃ d m : ℕ, Base d ∧ 0 < m ∧ N = d * m ^ 2)
    (hthreshold : ∀ d, Base d → 0 < H d)
    (htail : ∀ d m, Base d → H d ≤ m → Count (d * m ^ 2))
    (N : ℕ) :
    Count N ↔ NormalForm Base C H N := by
  constructor
  · intro hN
    obtain ⟨d, m, hd, hm, hNdm⟩ := hbase N hN
    have hCount : Count (d * m ^ 2) := by
      simpa [hNdm] using hN
    have hWindow :=
      (count_iff_window Count Base C H hcoeff htail d m hd hm).mp hCount
    have hProg :=
      (ScaleWindows.positive_iff_progression
        (H d) (enabled C d) (hthreshold d hd) m hm).mp hWindow
    rcases hProg with ⟨k, hk⟩ | ⟨r, k, hr, hrH, hk⟩
    · refine ⟨d, hd, Or.inl ⟨k, ?_⟩⟩
      rw [hNdm, hk]
    · refine ⟨d, hd, Or.inr ⟨r, k, hr, hrH, ?_⟩⟩
      rw [hNdm, hk]
  · rintro ⟨d, hd, h⟩
    rcases h with ⟨k, hk⟩ | ⟨r, k, hr, hrH, hk⟩
    · have hle : H d ≤ H d * (k + 1) := by
        have h0 : 0 ≤ H d * k := Nat.zero_le _
        nlinarith
      have hCount := htail d (H d * (k + 1)) hd hle
      simpa [hk] using hCount
    · let m : ℕ :=
        ScaleWindows.generator (H d) (enabled C d) r + H d * k
      have hm : 0 < m := by
        have hp := ScaleWindows.generator_pos (H d) (enabled C d) r hr
        dsimp [m]
        omega
      have hWindow : ScaleWindows.WindowSpectrum (H d) (enabled C d) m :=
        (ScaleWindows.positive_iff_progression
          (H d) (enabled C d) (hthreshold d hd) m hm).mpr
          (Or.inr ⟨r, k, hr, hrH, rfl⟩)
      have hCount :=
        (count_iff_window Count Base C H hcoeff htail d m hd hm).mpr hWindow
      simpa [m, hk] using hCount


/-- The exact one-index formula in the Classification manuscript,
with 1 ≤ r ≤ H(d), digit C_(d*r²), and k ≥ 0. -/
def SourceFormula (Base : ℕ → Prop) (C H : ℕ → ℕ) (N : ℕ) : Prop :=
  ∃ d r k : ℕ, Base d ∧ 0 < r ∧ r ≤ H d ∧
    N = d * (QuadraticArithmetic.g (H d) r (C (d * r ^ 2)) +
      H d * k) ^ 2

/-- At each residue the coefficient-floor switch is exactly the
generic finite-window generator. -/
theorem generator_eq_g_at
    (C H : ℕ → ℕ) (d r : ℕ) :
    ScaleWindows.generator (H d) (enabled C d) r =
      QuadraticArithmetic.g (H d) r (C (d * r ^ 2)) := by
  unfold ScaleWindows.generator QuadraticArithmetic.g enabled
  cases h : C (d * r ^ 2) with
  | zero => simp [h]
  | succ c => simp [h]

/-- Equivalence of the residue normal form and the literal source formula.
The special residue r=H is valid because the geometric tail input implies
that its coefficient is positive. -/
theorem normalForm_iff_source
    (Count : ℕ → Prop) (Base : ℕ → Prop) (C H : ℕ → ℕ)
    (hcoeff : ∀ N, Count N ↔ 0 < C N)
    (hthreshold : ∀ d, Base d → 0 < H d)
    (htail : ∀ d m, Base d → H d ≤ m → Count (d * m ^ 2))
    (N : ℕ) :
    NormalForm Base C H N ↔ SourceFormula Base C H N := by
  constructor
  · rintro ⟨d, hd, cases⟩
    rcases cases with ⟨k, hk⟩ | ⟨r, k, hr, hrlt, hk⟩
    · have hC : 0 < C (d * (H d) ^ 2) :=
        (hcoeff _).mp (htail d (H d) hd (le_refl _))
      have hg : QuadraticArithmetic.g (H d) (H d)
          (C (d * (H d) ^ 2)) = H d := by
        rw [QuadraticArithmetic.g_if_zero]
        have hne : C (d * (H d) ^ 2) ≠ 0 := by omega
        simp [hne]
      refine ⟨d, H d, k, hd, hthreshold d hd, le_refl _, ?_⟩
      calc
        N = d * (H d * (k + 1)) ^ 2 := hk
        _ = d * (H d + H d * k) ^ 2 := by ring
        _ = d * (QuadraticArithmetic.g (H d) (H d)
              (C (d * (H d) ^ 2)) + H d * k) ^ 2 := by rw [hg]
    · refine ⟨d, r, k, hd, hr, Nat.le_of_lt hrlt, ?_⟩
      calc
        N = d * (ScaleWindows.generator (H d) (enabled C d) r +
              H d * k) ^ 2 := hk
        _ = d * (QuadraticArithmetic.g (H d) r (C (d * r ^ 2)) +
              H d * k) ^ 2 := by rw [generator_eq_g_at]
  · rintro ⟨d, r, k, hd, hr, hrle, hk⟩
    by_cases hrlt : r < H d
    · refine ⟨d, hd, Or.inr ⟨r, k, hr, hrlt, ?_⟩⟩
      calc
        N = d * (QuadraticArithmetic.g (H d) r (C (d * r ^ 2)) +
              H d * k) ^ 2 := hk
        _ = d * (ScaleWindows.generator (H d) (enabled C d) r +
              H d * k) ^ 2 := by rw [generator_eq_g_at]
    · have hrEq : r = H d := by omega
      have hC : 0 < C (d * (H d) ^ 2) :=
        (hcoeff _).mp (htail d (H d) hd (le_refl _))
      have hg : QuadraticArithmetic.g (H d) (H d)
          (C (d * (H d) ^ 2)) = H d := by
        rw [QuadraticArithmetic.g_if_zero]
        have hne : C (d * (H d) ^ 2) ≠ 0 := by omega
        simp [hne]
      rw [hrEq, hg] at hk
      refine ⟨d, hd, Or.inl ⟨k, ?_⟩⟩
      calc
        N = d * (H d + H d * k) ^ 2 := hk
        _ = d * (H d * (k + 1)) ^ 2 := by ring

/-- Exact formula of the manuscript, conditional on coefficient correctness,
square-class coverage, and complete geometric tails. -/
theorem source_classification_from_three_inputs
    (Count : ℕ → Prop) (Base : ℕ → Prop) (C H : ℕ → ℕ)
    (hcoeff : ∀ N, Count N ↔ 0 < C N)
    (hbase : ∀ N, Count N →
      ∃ d m : ℕ, Base d ∧ 0 < m ∧ N = d * m ^ 2)
    (hthreshold : ∀ d, Base d → 0 < H d)
    (htail : ∀ d m, Base d → H d ≤ m → Count (d * m ^ 2))
    (N : ℕ) :
    Count N ↔ SourceFormula Base C H N :=
  (classification_from_three_inputs Count Base C H
    hcoeff hbase hthreshold htail N).trans
    (normalForm_iff_source Count Base C H hcoeff hthreshold htail N)

end ClassificationBridge
end Erdos634
