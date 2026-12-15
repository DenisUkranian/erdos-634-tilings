import EP634.SystemWeight
import EP634.SystemDegree
import EP634.Savings

/-!
# A polynomial bound for the number of bits per coordinate

The proof tracks upper bounds by powers of two through every stage of
the stationary-system construction. Width and degree appear as exponents,
so their values are bounded explicitly. Elsewhere a bit count suffices.
-/
namespace EP634.Box
open EP634.Opt MvPolynomial

/-- Given a degree bound d and coefficient 1-norm at most 2^k, the
integer grid for a polynomial in at most seven variables uses at most this
many bits per digit. All exponents in this expression are constant. -/
def bitSeven (d k : ℕ) : ℕ :=
  let W := (9 * (4 * (d+1)) + 1)^8
  let w := 8 * (4 + (2 + (d+1)) + 1)
  let v := (1 + (1 + 2*k) + 1) + 2*(1 + d + 2*k) + 1
  let a := 1 + 9*(w+1) + (9*W)*v + 1
  let e := 4 + w
  let h := 9*(w+1) + a + (7*W)*(e+1)
  let b := 1 + (w + h) + 1
  let u := b + e + 1
  let c := (1 + u) + (4 + 2*(b + (1 + e) + 1)) + 1
  let s := (w + (w+1+h + W*(c+1))) + 1
  let m := 1 + s + 2*k + (2*d)*(u+1) + 1
  1 + u + m + 1

private def SevenFits (x b : ℕ) : Prop := x ≤ 2^b

namespace SevenFits
variable {x y a b : ℕ}

private theorem down (h : SevenFits x a) (hy : y ≤ x) : SevenFits y a := hy.trans h

private theorem self (n : ℕ) : SevenFits n n := (Nat.lt_two_pow_self).le

private theorem two : SevenFits 2 1 := by unfold SevenFits; decide

private theorem mul (hx : SevenFits x a) (hy : SevenFits y b) : SevenFits (x*y) (a+b) := by
  unfold SevenFits
  rw [pow_add]
  exact Nat.mul_le_mul hx hy

private theorem add (hx : SevenFits x a) (hy : SevenFits y b) : SevenFits (x+y) (a+b+1) := by
  unfold SevenFits
  rw [pow_succ,Nat.mul_two]
  exact Nat.add_le_add (le_trans hx (Nat.pow_le_pow_right (by decide) (Nat.le_add_right _ _)))
    (le_trans hy (Nat.pow_le_pow_right (by decide) (Nat.le_add_left _ _)))

private theorem succ (hx : SevenFits x a) : SevenFits (x+1) (a+1) :=
  hx.add (show SevenFits 1 0 from le_rfl)

private theorem one_add (hx : SevenFits x a) : SevenFits (1+x) (a+1) := by
  rw [Nat.add_comm]
  exact hx.succ

private theorem pow (hx : SevenFits x a) (n : ℕ) : SevenFits (x^n) (n*a) := by
  unfold SevenFits
  rw [Nat.mul_comm n a,pow_mul]
  exact Nat.pow_le_pow_left hx _

private theorem pow_le (hx : SevenFits x a) {n N : ℕ} (hn : n ≤ N) : SevenFits (x^n) (N*a) :=
  le_trans (hx.pow n) (Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_right _ hn))

end SevenFits

theorem radix_bits_seven {ι : Type} [Fintype ι] [DecidableEq ι]
    (q : MvPolynomial ι ℤ) (hdim : Fintype.card ι ≤ 7) {d k : ℕ}
    (hd : q.totalDegree ≤ d) (hw : weight q ≤ 2^k) :
    radix q (rootCap (system q)) ≤ 2 ^ bitSeven d k := by
  let W := (9 * (4 * (d+1)) + 1)^8
  let w := 8 * (4 + (2 + (d+1)) + 1)
  let v := (1 + (1 + 2*k) + 1) + 2*(1 + d + 2*k) + 1
  let a := 1 + 9*(w+1) + (9*W)*v + 1
  let e := 4 + w
  let h := 9*(w+1) + a + (7*W)*(e+1)
  let b := 1 + (w + h) + 1
  let u := b + e + 1
  let c := (1 + u) + (4 + 2*(b + (1 + e) + 1)) + 1
  let s := (w + (w+1+h + W*(c+1))) + 1
  let m := 1 + s + 2*k + (2*d)*(u+1) + 1
  let A := rootCap (system q)
  have h8 : Fintype.card (Option ι) ≤ 8 := by rw [Fintype.card_option]; omega
  have h9c : Fintype.card (Option ι) + 1 ≤ 9 := by omega
  have h2 := SevenFits.two
  have h4 : SevenFits 4 2 := by unfold SevenFits; decide
  have h7 : SevenFits 7 4 := by unfold SevenFits; decide
  have h9 : SevenFits 9 4 := by unfold SevenFits; decide
  have hk : SevenFits (weight q) k := hw
  have hd' := (SevenFits.self d).down hd
  have hwid : width (system q) ≤ W := by
    rw [width]
    apply le_trans (Nat.pow_le_pow_right (Nat.succ_pos _) h8)
    apply Nat.pow_le_pow_left
    apply Nat.succ_le_succ
    apply Nat.mul_le_mul h9c
    exact (system_degree q).trans (Nat.mul_le_mul_left _ (Nat.succ_le_succ hd))
  have hw' : SevenFits (width (system q)) w :=
    ((h9.mul (h4.mul (SevenFits.self (d+1)))).succ.pow 8).down hwid
  have hv : SevenFits (maxWeight (system q)) v :=
    ((h2.add (h2.mul (hk.pow 2))).add (((h2.mul hd').mul (hk.pow 2)).pow 2)).down
      (system_weight q)
  have ha : SevenFits A a := by
    apply SevenFits.down _ (rootCap_le (system q))
    rw [shortCap]
    exact ((h2.mul (hw'.succ.pow_le h9c)).mul
      (hv.pow_le (Nat.mul_le_mul h9c hwid))).succ
  have he : SevenFits (extent q) e := by
    rw [extent,Fintype.card_option]
    exact (h9.down h9c).mul hw'
  have hh : SevenFits (mass (Fintype.card ι) (width (system q)) A (extent q)) h := by
    rw [mass]
    exact ((hw'.succ.pow_le (show Fintype.card ι + 2 ≤ 9 by omega)).mul ha).mul
      (he.succ.pow_le (Nat.mul_le_mul hdim hwid))
  have hb : SevenFits (bound q A) b := h2.add (hw'.mul hh)
  have hu : SevenFits (radius q A) u := hb.add he
  have hc : SevenFits (ceiling q A) c := by
    exact (h2.mul hu).add ((h7.down hdim).mul ((hb.add (h2.mul he)).pow 2))
  have hs : SevenFits (scale q A) s :=
    (hw'.mul ((hw'.succ.mul hh).mul (hc.succ.pow_le hwid))).one_add
  have hm : SevenFits (mesh (scaled q (scale q A)) (radius q A)) m :=
    ((((h2.mul hs).mul (hk.pow 2)).mul (hu.succ.pow_le (Nat.mul_le_mul_left 2 hd))).succ).down
      (mesh_le _ _ _)
  exact ((h2.mul hu).mul hm).succ



private def SevenBound (r x c e : ℕ) := x ≤ c * (r+1)^e

namespace SevenBound
variable {r x y c d e f : ℕ}

private theorem const (r n : ℕ) : SevenBound r n n 0 := by simp [SevenBound]

private theorem lift (hx : SevenBound r x c e) (h : e ≤ f) : SevenBound r x c f :=
  le_trans hx (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (Nat.succ_pos _) h))

private theorem add (hx : SevenBound r x c e) (hy : SevenBound r y d f) :
    SevenBound r (x+y) (c+d) (max e f) := by
  unfold SevenBound
  rw [Nat.add_mul]
  exact Nat.add_le_add (hx.lift (le_max_left _ _)) (hy.lift (le_max_right _ _))

private theorem mul (hx : SevenBound r x c e) (hy : SevenBound r y d f) :
    SevenBound r (x*y) (c*d) (e+f) := by
  unfold SevenBound
  rw [pow_add, mul_mul_mul_comm]
  exact Nat.mul_le_mul hx hy

private theorem pow (hx : SevenBound r x c e) (n : ℕ) :
    SevenBound r (x^n) (c^n) (e*n) := by
  unfold SevenBound
  rw [pow_mul, ← mul_pow]
  exact Nat.pow_le_pow_left hx _

end SevenBound

theorem bitSeven_growth (d k : ℕ) :
    bitSeven d k ≤ bitSeven 1 1 * (d+k+1)^17 := by
  have hd : SevenBound (d+k) d 1 1 := by simp [SevenBound]; omega
  have hk : SevenBound (d+k) k 1 1 := by simp [SevenBound]; omega
  have cn := SevenBound.const (d+k)
  have hW := (((cn 9).mul ((cn 4).mul (hd.add (cn 1)))).add (cn 1)).pow 8
  have hW := hW.lift (f := 8) (by decide)
  have hw := (cn 8).mul (((cn 4).add ((cn 2).add (hd.add (cn 1)))).add (cn 1))
  have hw := hw.lift (f := 1) (by decide)
  have hv := ((((cn 1).add ((cn 1).add ((cn 2).mul hk))).add (cn 1)).add
    ((cn 2).mul (((cn 1).add hd).add ((cn 2).mul hk)))).add (cn 1)
  have hv := hv.lift (f := 1) (by decide)
  have ha := (((cn 1).add ((cn 9).mul (hw.add (cn 1)))).add
    (((cn 9).mul hW).mul hv)).add (cn 1)
  have ha := ha.lift (f := 9) (by decide)
  have he := (cn 4).add hw
  have he := he.lift (f := 1) (by decide)
  have hh := (((cn 9).mul (hw.add (cn 1))).add ha).add
    (((cn 7).mul hW).mul (he.add (cn 1)))
  have hh := hh.lift (f := 9) (by decide)
  have hb := ((cn 1).add (hw.add hh)).add (cn 1)
  have hb := hb.lift (f := 9) (by decide)
  have hu := (hb.add he).add (cn 1)
  have hu := hu.lift (f := 9) (by decide)
  have hc := (((cn 1).add hu).add ((cn 4).add ((cn 2).mul
    ((hb.add ((cn 1).add he)).add (cn 1))))).add (cn 1)
  have hc := hc.lift (f := 9) (by decide)
  have hs := (hw.add (((hw.add (cn 1)).add hh).add (hW.mul (hc.add (cn 1))))).add (cn 1)
  have hs := hs.lift (f := 17) (by decide)
  have hm := ((((cn 1).add hs).add ((cn 2).mul hk)).add
    (((cn 2).mul hd).mul (hu.add (cn 1)))).add (cn 1)
  have hm := hm.lift (f := 17) (by decide)
  have h := (((cn 1).add hu).add hm).add (cn 1)
  exact h.lift (f := 17) (by decide)

end EP634.Box
