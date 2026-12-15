import EP634.Amplify
import EP634.ThreeSix

/-!
# The least set of generators under multiplication by positive squares

A number is primitive if it is tileable and cannot be obtained from a
smaller tileable number by square amplification. Every generating set
has to contain all these numbers. The theorem concerns uniqueness of the
least set and allows multiple representations for a single count.
-/

namespace EP634.Plane

theorem tileable_one : Tileable 1 := by
  let T : Triangle := ⟨(0,0),(1,0),(0,1)⟩
  have ht : T.Pos := by norm_num [T,Triangle.Pos,det]
  refine (tileable_iff_matched 1).mpr ⟨by decide,T,fun _ => T,ht,fun _ => ht,?_,?_⟩
  · intro i j
    exact Or.inl rfl
  · intro H
    simp

theorem tileable_square {k : ℕ} (hk : 0 < k) : Tileable (k^2) := by
  simpa using amplify tileable_one hk

def Primitive (d : ℕ) : Prop :=
  Tileable d ∧ ∀ e k : ℕ, Tileable e → 1 < k → d ≠ e*k^2

def primitiveSet : Set ℕ := {d | Primitive d}

def Generates (A : Set ℕ) : Prop :=
  ∀ n, Tileable n ↔ ∃ d ∈ A, ∃ k : ℕ, 0 < k ∧ n = d*k^2

theorem primitive_of_squarefree {n : ℕ} (ht : Tileable n) (hs : Squarefree n) :
    Primitive n := by
  refine ⟨ht,?_⟩
  intro e k _ hk he
  have hd : k*k ∣ n := by rw [he,sq]; exact dvd_mul_left _ _
  have := Nat.isUnit_iff.mp (hs k hd)
  omega

theorem primitive_one : Primitive 1 :=
  primitive_of_squarefree tileable_one (by simp)

private theorem factor_bounds {e k : ℕ} (he : Tileable e) (hk : 1 < k) :
    e < e*k^2 ∧ k ≤ e*k^2 := by
  have h1 : 0 < e := he.1
  have h2 : 1 < k^2 := by nlinarith
  have h3 : k ≤ k^2 := by nlinarith
  constructor
  · simpa using Nat.mul_lt_mul_of_pos_left h2 h1
  · exact h3.trans (Nat.le_mul_of_pos_left _ h1)

private theorem descend (n : ℕ) (hn : Tileable n) :
    ∃ d ∈ primitiveSet, ∃ k : ℕ, 0 < k ∧ n = d*k^2 := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h : ∀ e k : ℕ, Tileable e → 1 < k → n ≠ e*k^2
    · exact ⟨n,⟨hn,h⟩,1,by decide,by simp⟩
    push_neg at h
    obtain ⟨e,k,he,hk,rfl⟩ := h
    obtain ⟨d,hd,j,hj,heq⟩ := ih e (factor_bounds he hk).1 he
    exact ⟨d,hd,j*k,Nat.mul_pos hj (by omega),by rw [heq,mul_pow,mul_assoc]⟩

theorem primitive_generates : Generates primitiveSet := by
  intro n
  refine ⟨descend n,?_⟩
  rintro ⟨d,hd,k,hk,rfl⟩
  exact amplify hd.1 hk

theorem primitive_least {A : Set ℕ} (h : Generates A) : primitiveSet ⊆ A := by
  intro d hd
  obtain ⟨e,he,k,hk,hde⟩ := (h d).mp hd.1
  have ht : Tileable e := (h e).mpr ⟨e,he,1,by decide,by simp⟩
  rcases eq_or_lt_of_le (Nat.succ_le_of_lt hk) with heq|hgt
  · have hk1 : k = 1 := heq.symm
    rw [hk1,one_pow,mul_one] at hde
    exact hde.symm ▸ he
  · exact (hd.2 e k ht hgt hde).elim

theorem primitive_unique {A : Set ℕ} :
    (Generates A ∧ ∀ B : Set ℕ, Generates B → B ⊆ A → A ⊆ B) ↔ A = primitiveSet := by
  constructor
  · rintro ⟨h,hm⟩
    exact Set.Subset.antisymm (hm _ primitive_generates (primitive_least h)) (primitive_least h)
  · rintro rfl
    exact ⟨primitive_generates,fun _ h _ => primitive_least h⟩

/-- Only the possible square divisors of d need to be examined. -/
def testPrimitive (test : ℕ → Bool) (d : ℕ) : Bool :=
  test d && decide (∀ k ≤ d, 1 < k → k^2 ∣ d → test (d / k^2) = false)

theorem testPrimitive_iff (test : ℕ → Bool) (h : ∀ n, test n = true ↔ Tileable n) (d : ℕ) :
    testPrimitive test d = true ↔ Primitive d := by
  rw [testPrimitive,Bool.and_eq_true,decide_eq_true_eq,h]
  constructor
  · rintro ⟨hd,hm⟩
    refine ⟨hd,?_⟩
    intro e k he hk heq
    subst d
    have hx := hm k (factor_bounds he hk).2 hk (dvd_mul_left _ _)
    rw [Nat.mul_div_cancel _ (by positivity), (h e).mpr he] at hx
    contradiction
  · rintro ⟨hd,hm⟩
    refine ⟨hd,?_⟩
    intro k _ hk hkd
    apply Bool.eq_false_iff.mpr
    intro hp
    exact hm _ k ((h _).mp hp) hk (Nat.div_mul_cancel hkd).symm


theorem tileable_three_square {k : ℕ} (hk : 0 < k) : Tileable (3*k^2) :=
  amplify tileable_three hk

theorem tileable_six_square {k : ℕ} (hk : 0 < k) : Tileable (6*k^2) :=
  amplify tileable_six hk

theorem primitive_three : Primitive 3 := by
  refine ⟨tileable_three, ?_⟩
  intro e k he hk hn
  have h : k^2 ≤ e*k^2 := Nat.le_mul_of_pos_left _ he.1
  rw [← hn] at h
  nlinarith

theorem primitive_six : Primitive 6 := by
  refine ⟨tileable_six, ?_⟩
  intro e k he hk hn
  have h : k^2 ≤ e*k^2 := Nat.le_mul_of_pos_left _ he.1
  rw [← hn] at h
  have hk' : k = 2 := by
    by_contra hh
    have : 3 ≤ k := by omega
    nlinarith
  rw [hk'] at hn
  norm_num at hn
  omega

end EP634.Plane
