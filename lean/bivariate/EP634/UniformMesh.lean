import EP634.Mesh
import EP634.Minimum

/-!
# One grid for all nearby centres
-/
noncomputable section
namespace EP634.Opt
open MvPolynomial
variable {ι : Type} [Fintype ι] [DecidableEq ι]

def around (p : MvPolynomial ι ℤ) (u x : ι → ℝ) : ℝ :=
  eval₂ (Int.castRingHom ℝ) (fun i => x i + u i) p

variable {p : MvPolynomial ι ℤ} {u : ι → ℝ} {B D : ℕ}

theorem uniform_mesh_complete (hB : 2 ≤ B) (hu : ∀ i, |u i| ≤ D)
    (h : ∃ x, energy (around p u) 1 x ≤ (B : ℝ)) (hn : ∀ x, 0 ≤ around p u x) :
    gridTest p (B+D) = true := by
  obtain ⟨x,hx⟩ := h
  apply gridTest_complete (by omega)
  refine ⟨fun i => x i + u i, ?_, ?_⟩
  · intro i
    have hsq : (x i)^2 ≤ ∑ j, (x j)^2 :=
      Finset.single_le_sum (f := fun j => (x j)^2) (fun j _ => sq_nonneg (x j))
        (Finset.mem_univ i)
    have ht : (x i)^2 ≤ (B : ℝ) :=
      (hsq.trans (le_add_of_nonneg_left (mul_nonneg zero_le_one (hn x)))).trans hx
    have hB' : (2 : ℝ) ≤ B := by exact_mod_cast hB
    have hb : |x i| ≤ B := by
      rw [abs_le]
      constructor
      · nlinarith only [ht, hB', sq_nonneg (x i + 1)]
      · nlinarith only [ht, hB', sq_nonneg (x i - 1)]
    rw [Nat.cast_add]
    exact (abs_add_le _ _).trans (add_le_add hb (hu i))
  · have hval := (scaled_le_energy (around p u) 1 x).trans hx
    rw [one_mul] at hval
    rw [Nat.cast_add]
    exact hval.trans (le_add_of_nonneg_right (Nat.cast_nonneg _))

theorem uniform_mesh_sound (hu : ∀ i, |u i| ≤ D) (h : gridTest p (B+D) = true) :
    ∃ x, energy (around p u) 1 x < ((2*(B+D) + Fintype.card ι * (B+2*D)^2 : ℕ) : ℝ) := by
  obtain ⟨x,hx,hp⟩ := gridTest_sound_bounded h
  refine ⟨fun i => x i - u i, ?_⟩
  simp only [energy,around,sub_add_cancel,one_mul,Nat.cast_add,Nat.cast_mul,
    Nat.cast_pow,Nat.cast_ofNat]
  rw [Nat.cast_add] at hp
  apply add_lt_add_of_lt_of_le hp
  have hs (i : ι) (_ : i ∈ Finset.univ) :
      (x i - u i)^2 ≤ ((B:ℝ)+2*D)^2 := by
    rw [← sq_abs]
    apply pow_le_pow_left₀ (abs_nonneg _)
    have hi := hx i
    rw [Nat.cast_add] at hi
    linarith [abs_sub (x i) (u i),hu i]
  simpa using Finset.sum_le_sum hs

end EP634.Opt
end
