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

end ClassificationBridge
end Erdos634
