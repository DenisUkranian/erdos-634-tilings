import EP634.TwoGrid

/-! Encode a table, a plan, and two grid coordinates by one natural number. -/
namespace EP634.Structure

def limit (n : ℕ) :=
  ((n+1)^3)^3 * (Code.count n * (radixBound n)^2)

def unpackTable (n : ℕ) : Fin (((n+1)^3)^3) ≃ Table n :=
  finFunctionFinEquiv.symm.trans (Equiv.arrowCongr (Equiv.refl _) finFunctionFinEquiv.symm)

def unpack (n : ℕ) : Fin (limit n) ≃ Table n × Ordered.Index n × Digits n :=
  finProdFinEquiv.symm.trans (Equiv.prodCongr (unpackTable n)
    (finProdFinEquiv.symm.trans (Equiv.prodCongr (Equiv.refl _)
      finFunctionFinEquiv.symm)))

@[noinline, nospecialize] def verify (n j : ℕ) : Bool :=
  if h : j < limit n then
    let a := unpack n ⟨j,h⟩
    decide (eligible n a.1) && accepts n (liftTable a.1) a.2.1 a.2.2
  else false

theorem certificate (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ ∃ j < limit n, verify n j = true := by
  rw [grid_iff]
  refine and_congr Iff.rfl ⟨?_,?_⟩
  · rintro ⟨M,hM,i,d,hd⟩
    obtain ⟨A,hA,rfl⟩ := Finset.mem_image.mp hM
    have he : eligible n A := (Finset.mem_filter.mp hA).2
    obtain ⟨k,hk⟩ := (unpack n).surjective (A,i,d)
    refine ⟨k.val,k.isLt,?_⟩
    simp only [verify,dif_pos k.isLt,hk,Bool.and_eq_true,decide_eq_true_eq]
    exact ⟨he,hd⟩
  · rintro ⟨k,hk,hv⟩
    simp only [verify,dif_pos hk,Bool.and_eq_true,decide_eq_true_eq] at hv
    let a := unpack n ⟨k,hk⟩
    have hM : liftTable a.1 ∈ matrices n :=
      Finset.mem_image.mpr ⟨a.1,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hv.1⟩,rfl⟩
    exact ⟨_,hM,a.2.1,a.2.2,hv.2⟩

def width (n : ℕ) := 17*n+2*bits n
def constant := 17 + 2*Box.bitTwo 9500000 11500000

theorem limit_le (n : ℕ) : limit n ≤ 2^width n := by
  have ht : ((n+1)^3)^3 ≤ 2^(9*n) := by
    rw [← pow_mul,Nat.mul_comm 9,pow_mul 2 n 9]
    exact Nat.pow_le_pow_left (show n+1 ≤ 2^n from Nat.lt_two_pow_self) 9
  have hc : Code.count n ≤ 2^(8*n) := by
    rw [pow_mul]
    exact (Ordered.count_old n).trans (Nat.pow_le_pow_left (by decide) n)
  rw [width,show 17*n+2*bits n = 9*n+(8*n+bits n*2) by omega,
    pow_add,pow_add,pow_mul 2 (bits n)]
  exact Nat.mul_le_mul ht (Nat.mul_le_mul hc le_rfl)

theorem width_le (n : ℕ) : width n ≤ constant*(n+1)^15 := by
  have hn : n+1 ≤ (n+1)^15 := Nat.le_self_pow (by decide) _
  rw [width,constant,Nat.add_mul,Nat.mul_assoc 2]
  exact Nat.add_le_add (by omega) (Nat.mul_le_mul_left 2 (bits_le n))

end EP634.Structure
