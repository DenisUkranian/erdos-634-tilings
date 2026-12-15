import Mathlib.Tactic
import Mathlib.Algebra.MvPolynomial.Monad
import Mathlib.Algebra.MvPolynomial.PDeriv

/-!
# Executable arithmetic on sparse integer polynomials

The structures use Mathlib's polynomial and exponent types. Each operation
supplies the finite support explicitly. The identities below relate the
computations to the usual algebraic operations used in the proof.
-/
namespace EP634.Exec
open MvPolynomial
variable {ι κ : Type} [Fintype ι] [DecidableEq ι]

private def expVec (f : ι → ℕ) : ι →₀ ℕ :=
  Finsupp.mk (Finset.univ.filter fun i => f i ≠ 0) f (by simp)

private def mono (d : ι →₀ ℕ) (z : ℤ) : MvPolynomial ι ℤ :=
  Finsupp.mk (if z = 0 then ∅ else {d}) (fun e => if d = e then z else 0)
    (by
      intro e
      by_cases h : z = 0
      · simp [h]
      · by_cases hd : d = e
        · subst e; simp [h]
        · simp [h, hd, Ne.symm hd])

omit [Fintype ι] in
private theorem mono_eq (d : ι →₀ ℕ) (z : ℤ) : mono d z = monomial d z := by
  ext e
  rw [coeff_monomial]
  rfl

def con (z : ℤ) : MvPolynomial ι ℤ := mono (expVec fun _ => 0) z

@[simp] theorem con_eq (z : ℤ) : (con z : MvPolynomial ι ℤ) = C z := by
  have h : (expVec fun _ : ι => 0) = 0 := by ext; rfl
  rw [con, mono_eq, h, C_apply]

def var (i : ι) : MvPolynomial ι ℤ := mono (expVec fun j => if i = j then 1 else 0) 1

@[simp] theorem var_eq (i : ι) : var i = X i := by
  have h : (expVec fun j => if i = j then 1 else 0) = Finsupp.single i 1 := by
    ext j
    rw [Finsupp.single_apply]
    rfl
  rw [var,mono_eq,h]
  rfl

private def zipWith (f : ℤ → ℤ → ℤ) (h : f 0 0 = 0) (a b : MvPolynomial ι ℤ) :
    MvPolynomial ι ℤ :=
  Finsupp.mk ((a.support ∪ b.support).filter (fun d => f (coeff d a) (coeff d b) ≠ 0))
    (fun d => f (coeff d a) (coeff d b)) (by
      intro d
      rw [Finset.mem_filter]
      refine ⟨And.right, fun hn => ⟨?_,hn⟩⟩
      by_contra hn'
      rw [Finset.mem_union,mem_support_iff,mem_support_iff] at hn'
      push_neg at hn'
      exact hn (by simp only [hn'.1,hn'.2,h]))

def plus (a b : MvPolynomial ι ℤ) := zipWith (· + ·) (by decide) a b
def minus (a b : MvPolynomial ι ℤ) := zipWith (· - ·) (by decide) a b

omit [Fintype ι] in
@[simp] theorem plus_eq (a b : MvPolynomial ι ℤ) : plus a b = a + b := by
  ext d
  rw [coeff_add]
  rfl

omit [Fintype ι] in
@[simp] theorem minus_eq (a b : MvPolynomial ι ℤ) : minus a b = a - b := by
  ext d
  rw [coeff_sub]
  rfl

private instance commPlus : Std.Commutative (plus (ι := ι)) where
  comm a b := by simp only [plus_eq,add_comm]
private instance assocPlus : Std.Associative (plus (ι := ι)) where
  assoc a b c := by simp only [plus_eq,add_assoc]

private def sumOn (s : Finset κ) (a : κ → MvPolynomial ι ℤ) : MvPolynomial ι ℤ :=
  s.fold plus (con 0) a

private theorem sumOn_eq (s : Finset κ) (a : κ → MvPolynomial ι ℤ) :
    sumOn s a = ∑ i ∈ s, a i := by
  classical
  unfold sumOn
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih => rw [Finset.fold_insert hi,plus_eq,ih,Finset.sum_insert hi]

def sumE [Fintype κ] (a : κ → MvPolynomial ι ℤ) := sumOn Finset.univ a

@[simp] theorem sumE_eq [Fintype κ] (a : κ → MvPolynomial ι ℤ) :
    sumE a = ∑ i, a i := sumOn_eq _ _

def times (a b : MvPolynomial ι ℤ) : MvPolynomial ι ℤ :=
  sumOn a.support fun d => sumOn b.support fun e =>
    mono (expVec fun i => d i + e i) (coeff d a * coeff e b)

@[simp] theorem times_eq (a b : MvPolynomial ι ℤ) : times a b = a * b := by
  have hm (d e : ι →₀ ℕ) : (expVec fun i => d i + e i) = d + e := by ext; rfl
  conv_rhs => rw [as_sum a,as_sum b,Finset.sum_mul]
  simp only [times,sumOn_eq,hm,mono_eq,Finset.mul_sum,monomial_mul]

private instance commTimes : Std.Commutative (times (ι := ι)) where
  comm a b := by simp only [times_eq,mul_comm]
private instance assocTimes : Std.Associative (times (ι := ι)) where
  assoc a b c := by simp only [times_eq,mul_assoc]

private def prodOn (s : Finset κ) (a : κ → MvPolynomial ι ℤ) : MvPolynomial ι ℤ :=
  s.fold times (con 1) a

private theorem prodOn_eq (s : Finset κ) (a : κ → MvPolynomial ι ℤ) :
    prodOn s a = ∏ i ∈ s, a i := by
  classical
  unfold prodOn
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih => rw [Finset.fold_insert hi,times_eq,ih,Finset.prod_insert hi]

def prodE [Fintype κ] (a : κ → MvPolynomial ι ℤ) := prodOn Finset.univ a

@[simp] theorem prodE_eq [Fintype κ] (a : κ → MvPolynomial ι ℤ) :
    prodE a = ∏ i, a i := prodOn_eq _ _

def powE (a : MvPolynomial ι ℤ) : ℕ → MvPolynomial ι ℤ
  | 0 => con 1
  | n+1 => times (powE a n) a

@[simp] theorem powE_eq (a : MvPolynomial ι ℤ) (d : ℕ) : powE a d = a ^ d := by
  induction d with
  | zero => simp [powE]
  | succ k ih => rw [powE,times_eq,ih,pow_succ]

def subst [Fintype κ] [DecidableEq κ] (g : ι → MvPolynomial κ ℤ)
    (p : MvPolynomial ι ℤ) : MvPolynomial κ ℤ :=
  sumOn p.support fun d => times (con (coeff d p)) (prodOn d.support fun i => powE (g i) (d i))

omit [Fintype ι] [DecidableEq ι] in
@[simp] theorem subst_eq [Fintype κ] [DecidableEq κ] (g : ι → MvPolynomial κ ℤ)
    (p : MvPolynomial ι ℤ) : subst g p = MvPolynomial.bind₁ g p := by
  conv_rhs => rw [as_sum p,map_sum]
  simp only [subst,sumOn_eq,times_eq,con_eq,prodOn_eq,powE_eq,bind₁_monomial]

def partialD (i : ι) (p : MvPolynomial ι ℤ) : MvPolynomial ι ℤ :=
  sumOn p.support fun d =>
    mono (expVec fun j => d j - if i = j then 1 else 0) (coeff d p * (d i : ℤ))

@[simp] theorem partialD_eq (i : ι) (p : MvPolynomial ι ℤ) :
    partialD i p = pderiv i p := by
  have hm (d : ι →₀ ℕ) :
      (expVec fun j => d j - if i = j then 1 else 0) = d - Finsupp.single i 1 := by
    ext j
    rw [Finsupp.tsub_apply,Finsupp.single_apply]
    rfl
  conv_rhs => rw [as_sum p,map_sum]
  simp only [partialD,sumOn_eq,mono_eq,hm,pderiv_monomial]

end EP634.Exec
