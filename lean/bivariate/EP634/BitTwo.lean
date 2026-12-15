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
integer grid for a polynomial in at most two variables uses at most this
many bits per digit. All exponents in this expression are constant. -/
def bitTwo (d k : ℕ) : ℕ :=
  let W := (4 * (4 * (d+1)) + 1)^3
  let w := 3 * (4 + (2 + (d+1)) + 1)
  let v := (1 + (1 + 2*k) + 1) + 2*(1 + d + 2*k) + 1
  let a := 1 + 4*(w+1) + (4*W)*v + 1
  let e := 4 + w
  let h := 4*(w+1) + a + (2*W)*(e+1)
  let b := 1 + (w + h) + 1
  let u := b + e + 1
  let c := (1 + u) + (4 + 2*(b + (1 + e) + 1)) + 1
  let s := (w + (w+1+h + W*(c+1))) + 1
  let m := 1 + s + 2*k + (2*d)*(u+1) + 1
  1 + u + m + 1

private def TwoFits (x b : ℕ) : Prop := x ≤ 2^b

namespace TwoFits
variable {x y a b : ℕ}

private theorem down (h : TwoFits x a) (hy : y ≤ x) : TwoFits y a := hy.trans h

private theorem self (n : ℕ) : TwoFits n n := (Nat.lt_two_pow_self).le

private theorem two : TwoFits 2 1 := by unfold TwoFits; decide

private theorem mul (hx : TwoFits x a) (hy : TwoFits y b) : TwoFits (x*y) (a+b) := by
  unfold TwoFits
  rw [pow_add]
  exact Nat.mul_le_mul hx hy

private theorem add (hx : TwoFits x a) (hy : TwoFits y b) : TwoFits (x+y) (a+b+1) := by
  unfold TwoFits
  rw [pow_succ,Nat.mul_two]
  exact Nat.add_le_add (le_trans hx (Nat.pow_le_pow_right (by decide) (Nat.le_add_right _ _)))
    (le_trans hy (Nat.pow_le_pow_right (by decide) (Nat.le_add_left _ _)))

private theorem succ (hx : TwoFits x a) : TwoFits (x+1) (a+1) :=
  hx.add (show TwoFits 1 0 from le_rfl)

private theorem one_add (hx : TwoFits x a) : TwoFits (1+x) (a+1) := by
  rw [Nat.add_comm]
  exact hx.succ

private theorem pow (hx : TwoFits x a) (n : ℕ) : TwoFits (x^n) (n*a) := by
  unfold TwoFits
  rw [Nat.mul_comm n a,pow_mul]
  exact Nat.pow_le_pow_left hx _

private theorem pow_le (hx : TwoFits x a) {n N : ℕ} (hn : n ≤ N) : TwoFits (x^n) (N*a) :=
  le_trans (hx.pow n) (Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_right _ hn))

end TwoFits

theorem radix_bits_two {ι : Type} [Fintype ι] [DecidableEq ι]
    (q : MvPolynomial ι ℤ) (hdim : Fintype.card ι ≤ 2) {d k : ℕ}
    (hd : q.totalDegree ≤ d) (hw : weight q ≤ 2^k) :
    radix q (shortCap (system q)) ≤ 2 ^ bitTwo d k := by
  let W := (4 * (4 * (d+1)) + 1)^3
  let w := 3 * (4 + (2 + (d+1)) + 1)
  let v := (1 + (1 + 2*k) + 1) + 2*(1 + d + 2*k) + 1
  let a := 1 + 4*(w+1) + (4*W)*v + 1
  let e := 4 + w
  let h := 4*(w+1) + a + (2*W)*(e+1)
  let b := 1 + (w + h) + 1
  let u := b + e + 1
  let c := (1 + u) + (4 + 2*(b + (1 + e) + 1)) + 1
  let s := (w + (w+1+h + W*(c+1))) + 1
  let m := 1 + s + 2*k + (2*d)*(u+1) + 1
  let A := shortCap (system q)
  have h8 : Fintype.card (Option ι) ≤ 3 := by rw [Fintype.card_option]; omega
  have h9c : Fintype.card (Option ι) + 1 ≤ 4 := by omega
  have h2 := TwoFits.two
  have h4 : TwoFits 4 2 := by unfold TwoFits; decide
  have h7 : TwoFits 2 4 := by unfold TwoFits; decide
  have h9 : TwoFits 4 4 := by unfold TwoFits; decide
  have hk : TwoFits (weight q) k := hw
  have hd' := (TwoFits.self d).down hd
  have hwid : width (system q) ≤ W := by
    rw [width]
    apply le_trans (Nat.pow_le_pow_right (Nat.succ_pos _) h8)
    apply Nat.pow_le_pow_left
    apply Nat.succ_le_succ
    apply Nat.mul_le_mul h9c
    exact (system_degree q).trans (Nat.mul_le_mul_left _ (Nat.succ_le_succ hd))
  have hw' : TwoFits (width (system q)) w :=
    ((h9.mul (h4.mul (TwoFits.self (d+1)))).succ.pow 3).down hwid
  have hv : TwoFits (maxWeight (system q)) v :=
    ((h2.add (h2.mul (hk.pow 2))).add (((h2.mul hd').mul (hk.pow 2)).pow 2)).down
      (system_weight q)
  have ha : TwoFits A a := by
    change TwoFits (shortCap (system q)) a
    rw [shortCap]
    exact ((h2.mul (hw'.succ.pow_le h9c)).mul
      (hv.pow_le (Nat.mul_le_mul h9c hwid))).succ
  have he : TwoFits (extent q) e := by
    rw [extent,Fintype.card_option]
    exact (h9.down h9c).mul hw'
  have hh : TwoFits (mass (Fintype.card ι) (width (system q)) A (extent q)) h := by
    rw [mass]
    exact ((hw'.succ.pow_le (show Fintype.card ι + 2 ≤ 4 by omega)).mul ha).mul
      (he.succ.pow_le (Nat.mul_le_mul hdim hwid))
  have hb : TwoFits (bound q A) b := h2.add (hw'.mul hh)
  have hu : TwoFits (radius q A) u := hb.add he
  have hc : TwoFits (ceiling q A) c := by
    exact (h2.mul hu).add ((h7.down hdim).mul ((hb.add (h2.mul he)).pow 2))
  have hs : TwoFits (scale q A) s :=
    (hw'.mul ((hw'.succ.mul hh).mul (hc.succ.pow_le hwid))).one_add
  have hm : TwoFits (mesh (scaled q (scale q A)) (radius q A)) m :=
    ((((h2.mul hs).mul (hk.pow 2)).mul (hu.succ.pow_le (Nat.mul_le_mul_left 2 hd))).succ).down
      (mesh_le _ _ _)
  exact ((h2.mul hu).mul hm).succ



private def TwoBound (r x c e : ℕ) := x ≤ c * (r+1)^e

namespace TwoBound
variable {r x y c d e f : ℕ}

private theorem const (r n : ℕ) : TwoBound r n n 0 := by simp [TwoBound]

private theorem lift (hx : TwoBound r x c e) (h : e ≤ f) : TwoBound r x c f :=
  le_trans hx (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (Nat.succ_pos _) h))

private theorem add (hx : TwoBound r x c e) (hy : TwoBound r y d f) :
    TwoBound r (x+y) (c+d) (max e f) := by
  unfold TwoBound
  rw [Nat.add_mul]
  exact Nat.add_le_add (hx.lift (le_max_left _ _)) (hy.lift (le_max_right _ _))

private theorem mul (hx : TwoBound r x c e) (hy : TwoBound r y d f) :
    TwoBound r (x*y) (c*d) (e+f) := by
  unfold TwoBound
  rw [pow_add, mul_mul_mul_comm]
  exact Nat.mul_le_mul hx hy

private theorem pow (hx : TwoBound r x c e) (n : ℕ) :
    TwoBound r (x^n) (c^n) (e*n) := by
  unfold TwoBound
  rw [pow_mul, ← mul_pow]
  exact Nat.pow_le_pow_left hx _

end TwoBound

theorem bitTwo_growth {n d k D K : ℕ} (hd₀ : d ≤ D * (n+1)^2) (hk₀ : k ≤ K * (n+1)^3) :
    bitTwo d k ≤ bitTwo D K * (n+1)^15 := by
  have hd : TwoBound n d D 2 := hd₀
  have hk : TwoBound n k K 3 := hk₀
  have cn := TwoBound.const n
  have hW := (((cn 4).mul ((cn 4).mul (hd.add (cn 1)))).add (cn 1)).pow 3
  have hW := hW.lift (f := 6) (by decide)
  have hw := (cn 3).mul (((cn 4).add ((cn 2).add (hd.add (cn 1)))).add (cn 1))
  have hw := hw.lift (f := 2) (by decide)
  have hv := ((((cn 1).add ((cn 1).add ((cn 2).mul hk))).add (cn 1)).add
    ((cn 2).mul (((cn 1).add hd).add ((cn 2).mul hk)))).add (cn 1)
  have hv := hv.lift (f := 3) (by decide)
  have ha := (((cn 1).add ((cn 4).mul (hw.add (cn 1)))).add
    (((cn 4).mul hW).mul hv)).add (cn 1)
  have ha := ha.lift (f := 9) (by decide)
  have he := (cn 4).add hw
  have he := he.lift (f := 2) (by decide)
  have hh := (((cn 4).mul (hw.add (cn 1))).add ha).add
    (((cn 2).mul hW).mul (he.add (cn 1)))
  have hh := hh.lift (f := 9) (by decide)
  have hb := ((cn 1).add (hw.add hh)).add (cn 1)
  have hb := hb.lift (f := 9) (by decide)
  have hu := (hb.add he).add (cn 1)
  have hu := hu.lift (f := 9) (by decide)
  have hc := (((cn 1).add hu).add ((cn 4).add ((cn 2).mul
    ((hb.add ((cn 1).add he)).add (cn 1))))).add (cn 1)
  have hc := hc.lift (f := 9) (by decide)
  have hs := (hw.add (((hw.add (cn 1)).add hh).add (hW.mul (hc.add (cn 1))))).add (cn 1)
  have hs := hs.lift (f := 15) (by decide)
  have hm := ((((cn 1).add hs).add ((cn 2).mul hk)).add
    (((cn 2).mul hd).mul (hu.add (cn 1)))).add (cn 1)
  have hm := hm.lift (f := 15) (by decide)
  have h := (((cn 1).add hu).add hm).add (cn 1)
  exact h.lift (f := 15) (by decide)

end EP634.Box
