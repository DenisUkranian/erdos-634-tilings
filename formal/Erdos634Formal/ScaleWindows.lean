import Mathlib

/-!
# Erdős 634: exact residue-window generator normal form

Theorems here concern *arbitrary* Boolean membership values below a
positive threshold H, together with unconditional membership at H and
above. No unproved geometric closure assumption is built into the definition.
-/

namespace Erdos634
namespace ScaleWindows

/-- A finite prefix plus a complete tail; zero is adjoined. -/
def WindowSpectrum (H : ℕ) (flag : ℕ → Bool) (t : ℕ) : Prop :=
  t = 0 ∨ H ≤ t ∨ (0 < t ∧ flag t = true)

/-- The canonical least possible representative in a nonzero residue. -/
def generator (H : ℕ) (flag : ℕ → Bool) (r : ℕ) : ℕ :=
  r + H * (if flag r then 0 else 1)

theorem generator_eq_or_add (H : ℕ) (flag : ℕ → Bool) (r : ℕ) :
    generator H flag r = r ∨ generator H flag r = r + H := by
  cases h : flag r with
  | false => right; simp [generator, h]
  | true => left; simp [generator, h]

theorem generator_lt_twice (H : ℕ) (flag : ℕ → Bool) (r : ℕ)
    (h : r < H) :
    generator H flag r < 2 * H := by
  cases hflag : flag r with
  | false => simp [generator, hflag]; omega
  | true => simp [generator, hflag]; omega

theorem generator_pos (H : ℕ) (flag : ℕ → Bool) (r : ℕ)
    (h : 0 < r) : 0 < generator H flag r := by
  cases hflag : flag r with
  | false => simp [generator, hflag]; omega
  | true => simp [generator, hflag]; omega

/-- An exact disjoint-residue parametrization of every finite-prefix,
complete-tail set. The second family contains representatives of residues
1 through H-1; the first contains the multiples of H. -/
theorem positive_iff_progression
    (H : ℕ) (flag : ℕ → Bool) (hH : 0 < H)
    (t : ℕ) (ht : 0 < t) :
    WindowSpectrum H flag t ↔
      (∃ k : ℕ, t = H * (k + 1)) ∨
      (∃ r k : ℕ, 0 < r ∧ r < H ∧
        t = generator H flag r + H * k) := by
  constructor
  · intro h
    by_cases hsmall : t < H
    · have hflag : flag t = true := by
        rcases h with hzero | htail | ⟨_, hf⟩
        · omega
        · omega
        · exact hf
      right
      refine ⟨t, 0, ht, hsmall, ?_⟩
      simp [generator, hflag]
    · have htail : H ≤ t := by omega
      let r : ℕ := t % H
      have hr : r < H := by
        exact Nat.mod_lt t hH
      have hdecomp : t = r + H * (t / H) := by
        dsimp [r]
        exact (Nat.mod_add_div t H).symm
      cases hquot : t / H with
      | zero =>
          rw [hquot] at hdecomp
          simp at hdecomp
          omega
      | succ k =>
          rw [hquot] at hdecomp
          by_cases hr0 : r = 0
          · left
            refine ⟨k, ?_⟩
            simpa [hr0] using hdecomp
          · have hrpos : 0 < r := by omega
            cases hflag : flag r with
            | false =>
                right
                refine ⟨r, k, hrpos, hr, ?_⟩
                simpa [generator, hflag, Nat.mul_succ,
                  add_assoc, add_comm, add_left_comm] using hdecomp
            | true =>
                right
                refine ⟨r, k + 1, hrpos, hr, ?_⟩
                simpa [generator, hflag] using hdecomp
  · intro h
    rcases h with ⟨k, hk⟩ | ⟨r, k, hr, hrH, hk⟩
    · right
      left
      rw [hk]
      have hnonneg : 0 ≤ H * k := Nat.zero_le _
      simp only [mul_add, mul_one]
      omega
    · cases hflag : flag r with
      | false =>
          right
          left
          rw [hk]
          simp [generator, hflag]
          omega
      | true =>
          cases k with
          | zero =>
              right
              right
              rw [hk]
              simpa [generator, hflag] using
                (show 0 < r ∧ flag r = true from ⟨hr, hflag⟩)
          | succ k =>
              right
              left
              rw [hk]
              simp [generator, hflag, Nat.mul_succ]
              omega

/-- The only extra condition needed to make a finite-prefix tail into
an additive semigroup is closure among those prefix sums still below H. -/
theorem window_add_closed
    (H : ℕ) (flag : ℕ → Bool)
    (hprefix : ∀ a b : ℕ, 0 < a → 0 < b →
      a + b < H → flag a = true → flag b = true →
      flag (a + b) = true)
    (a b : ℕ)
    (ha : WindowSpectrum H flag a)
    (hb : WindowSpectrum H flag b) :
    WindowSpectrum H flag (a + b) := by
  rcases ha with ha0 | haH | ⟨hapos, haflag⟩
  · subst a
    simpa using hb
  · right
    left
    omega
  · rcases hb with hb0 | hbH | ⟨hbpos, hbflag⟩
    · subst b
      simpa [WindowSpectrum] using
        (show WindowSpectrum H flag a from
          Or.inr (Or.inr ⟨hapos, haflag⟩))
    · right
      left
      omega
    · by_cases hlt : a + b < H
      · right
        right
        exact ⟨by omega, hprefix a b hapos hbpos hlt haflag hbflag⟩
      · right
        left
        omega

end ScaleWindows
end Erdos634
