import EP634.Elimination
import EP634.Executable

namespace EP634.Exec
open EP634.Opt
variable {ι : Type} [Fintype ι] [DecidableEq ι]

def liftE (p : MvPolynomial ι ℤ) : MvPolynomial (Option ι) ℤ :=
  subst (fun i => var (some i)) p

def centreE (p : MvPolynomial ι ℤ) (i : ι) : MvPolynomial (Option ι) ℤ :=
  plus (var (some i)) (times (var none) (liftE (partialD i p)))

def graphE (p : MvPolynomial ι ℤ) : Option (Option ι) → MvPolynomial (Option ι) ℤ
  | none => plus (times (var none) (times (con 2) (liftE p)))
      (sumE fun i => powE (minus (var (some i)) (centreE p i)) 2)
  | some none => var none
  | some (some i) => centreE p i

theorem graphE_eq (p : MvPolynomial ι ℤ) : graphE p = graph p := by
  funext j
  rcases j with _ | (_ | i) <;>
    simp only [graphE,graph,centreE,centre,liftE,liftX,plus_eq,times_eq,minus_eq,con_eq,var_eq,
      sumE_eq,powE_eq,partialD_eq,subst_eq]
end EP634.Exec
