import Erdos634Formal.CriterionArithmetic

/-!
# Erdős 634, Criterion §3.4--§3.5: overlap of two word tests

The P test and Q test accept finite sets of base-96 words of the SAME
fixed length L=6(N+1). The arithmetic exponents from the P words and the
complemented Q words add to 96^L-1 exactly when the words are identical.

This file proves the abstract finite-support equivalence and the exact
number of coincident pairs. It does NOT prove that the geometric P/Q
tests recognize actual tilings, or that their claimed dynamic programming
recurrences compute the intended support sets.
-/

namespace Erdos634
namespace CriterionSupport

open CriterionArithmetic

/-- The collision exponent is the unique all-(b-1) digit value. -/
abbrev ExponentsCoincide (b m : ℕ) (p q : List ℕ) : Prop :=
  evalWord b p + evalWord b (complementWord b q) + 1 = b ^ m

/-- Assumptions on a set of accepted positional words. -/
def BoundedWords (b m : ℕ) (A : Finset (List ℕ)) : Prop :=
  ∀ w ∈ A, w.length = m ∧ ∀ d ∈ w, d < b

/-- The two independent finite acceptance tests have a common word iff
their positional exponents collide. -/
theorem exponents_coincide_iff_same
    (b m : ℕ) (hb : 0 < b)
    (p q : List ℕ) (hp : p.length = m) (hq : q.length = m)
    (hpd : ∀ d ∈ p, d < b) (hqd : ∀ d ∈ q, d < b) :
    ExponentsCoincide b m p q ↔ p = q := by
  unfold ExponentsCoincide
  rw [← hp]
  exact complementary_exponents_match b hb p q (hp.trans hq.symm) hpd hqd

/-- This is the exact support statement behind the manuscript's
coefficient extraction. It works for arbitrary finite sets of words. -/
theorem overlap_iff_common_accepted_word
    (b m : ℕ) (hb : 0 < b)
    (P Q : Finset (List ℕ))
    (hP : BoundedWords b m P) (hQ : BoundedWords b m Q) :
    (∃ p ∈ P, ∃ q ∈ Q, ExponentsCoincide b m p q) ↔
      ∃ w, w ∈ P ∧ w ∈ Q := by
  constructor
  · rintro ⟨p, hp, q, hq, hcollision⟩
    have hpd := hP p hp
    have hqd := hQ q hq
    have hpq := (exponents_coincide_iff_same b m hb
      p q hpd.1 hqd.1 hpd.2 hqd.2).mp hcollision
    exact ⟨p, hp, hpq ▸ hq⟩
  · rintro ⟨w, hp, hq⟩
    have hw := hP w hp
    refine ⟨w, hp, w, hq, ?_⟩
    exact (exponents_coincide_iff_same b m hb
      w w hw.1 hw.1 hw.2 hw.2).mpr rfl

/-- Each ordered pair is counted once, with no duplicate weights. -/
def collisionCount (b m : ℕ) (P Q : Finset (List ℕ)) : ℕ :=
  ∑ p ∈ P, ∑ q ∈ Q,
    if ExponentsCoincide b m p q then 1 else 0

/-- The coefficient of the target exponent in the *literal paired word
sum* is exactly the number of words satisfying both P and Q tests. -/
theorem collision_count_eq_inter_card
    (b m : ℕ) (hb : 0 < b)
    (P Q : Finset (List ℕ))
    (hP : BoundedWords b m P) (hQ : BoundedWords b m Q) :
    collisionCount b m P Q = (P ∩ Q).card := by
  classical
  unfold collisionCount
  calc
    (∑ p ∈ P, ∑ q ∈ Q,
        if ExponentsCoincide b m p q then 1 else 0)
      = (∑ p ∈ P, ∑ q ∈ Q, if p = q then 1 else 0) := by
          apply Finset.sum_congr rfl
          intro p hp
          apply Finset.sum_congr rfl
          intro q hq
          have hpd := hP p hp
          have hqd := hQ q hq
          simp only [exponents_coincide_iff_same b m hb
            p q hpd.1 hqd.1 hpd.2 hqd.2]
    _ = (∑ p ∈ P, if p ∈ Q then 1 else 0) := by
          apply Finset.sum_congr rfl
          intro p hp
          simp
    _ = (P ∩ Q).card := by
          simp [Finset.card_inter]

/-- Nonzero coefficient iff an actual word is accepted by both finite
tests. This is not yet the implication from word to geometric tiling. -/
theorem positive_collision_iff_common_accepted_word
    (b m : ℕ) (hb : 0 < b)
    (P Q : Finset (List ℕ))
    (hP : BoundedWords b m P) (hQ : BoundedWords b m Q) :
    0 < collisionCount b m P Q ↔
      ∃ w, w ∈ P ∧ w ∈ Q := by
  rw [collision_count_eq_inter_card b m hb P Q hP hQ]
  constructor
  · intro h
    obtain ⟨w, hw⟩ : (P ∩ Q).Nonempty := Finset.card_pos.mp h
    exact ⟨w, (Finset.mem_inter.mp hw).1, (Finset.mem_inter.mp hw).2⟩
  · rintro ⟨w, hp, hq⟩
    apply Finset.card_pos.mpr
    exact ⟨w, Finset.mem_inter.mpr ⟨hp, hq⟩⟩

end CriterionSupport
end Erdos634
