import Mathlib

/-!
# Erdős 634: soundness of the four angle dictionaries

These are *sufficiency* implications: the displayed integer linear
relations on multiplicities force an angle sum h*pi.
The converse needs the irrationality argument from the manuscript and
has not been formalized here.
-/

namespace Erdos634
namespace AngleDictionaries

/-- First-table (except double-angle): gamma = 2 alpha + beta,
3 alpha + 2 beta = pi. -/
theorem first_table_sound
    (p q r h alpha beta gamma pi : ℝ)
    (hgamma : gamma = 2 * alpha + beta)
    (hpi : 3 * alpha + 2 * beta = pi)
    (hp : p + 2 * r = 3 * h)
    (hq : q + r = 2 * h) :
    p * alpha + q * beta + r * gamma = h * pi := by
  calc
    p * alpha + q * beta + r * gamma
        = (p + 2 * r) * alpha + (q + r) * beta := by
            rw [hgamma]
            ring
    _ = (3 * h) * alpha + (2 * h) * beta := by rw [hp, hq]
    _ = h * pi := by rw [← hpi]; ring

/-- Double-angle: gamma = 2 alpha, 3 alpha + beta = pi. -/
theorem double_angle_sound
    (p q r h alpha beta gamma pi : ℝ)
    (hgamma : gamma = 2 * alpha)
    (hpi : 3 * alpha + beta = pi)
    (hp : p + 2 * r = 3 * h)
    (hq : q = h) :
    p * alpha + q * beta + r * gamma = h * pi := by
  calc
    p * alpha + q * beta + r * gamma
        = (p + 2 * r) * alpha + q * beta := by
            rw [hgamma]
            ring
    _ = (3 * h) * alpha + h * beta := by rw [hp, hq]
    _ = h * pi := by rw [← hpi]; ring

/-- E60: gamma = pi/3, hence alpha + beta = 2pi/3. -/
theorem e60_sound
    (p q r h alpha beta gamma pi : ℝ)
    (hsum : alpha + beta + gamma = pi)
    (hgamma : 3 * gamma = pi)
    (hp : p = q)
    (hr : 2 * p + r = 3 * h) :
    p * alpha + q * beta + r * gamma = h * pi := by
  have hab : 3 * (alpha + beta) = 2 * pi := by linarith
  have hscaled : 3 * (p * alpha + q * beta + r * gamma) =
      (2 * p + r) * pi := by
    calc
      3 * (p * alpha + q * beta + r * gamma)
          = p * (3 * (alpha + beta)) + r * (3 * gamma) := by
              rw [← hp]
              ring
      _ = (2 * p + r) * pi := by rw [hab, hgamma]; ring
  rw [hr] at hscaled
  linarith

/-- Plus-norm: gamma = 2pi/3, hence alpha + beta = pi/3. -/
theorem plus_norm_sound
    (p q r h alpha beta gamma pi : ℝ)
    (hsum : alpha + beta + gamma = pi)
    (hgamma : 3 * gamma = 2 * pi)
    (hp : p = q)
    (hr : p + 2 * r = 3 * h) :
    p * alpha + q * beta + r * gamma = h * pi := by
  have hab : 3 * (alpha + beta) = pi := by linarith
  have hscaled : 3 * (p * alpha + q * beta + r * gamma) =
      (p + 2 * r) * pi := by
    calc
      3 * (p * alpha + q * beta + r * gamma)
          = p * (3 * (alpha + beta)) + r * (3 * gamma) := by
              rw [← hp]
              ring
      _ = (p + 2 * r) * pi := by rw [hab, hgamma]; ring
  rw [hr] at hscaled
  linarith

end AngleDictionaries
end Erdos634
