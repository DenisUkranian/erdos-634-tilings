import EP634.Tree
import EP634.RealSeven
import EP634.SevenEval
import EP634.Budget

namespace EP634.Code
open EP634.Plane EP634.Plane.Poly
variable {n : ℕ}

theorem encode_small (h : Tileable n) :
    ∃ (w : Ticket n) (r : Fin 7 → ℝ), Slim.form (n:=n) (raw (List.ofFn (expand tag w)) (seven n r)) = 0 := by
  obtain ⟨T,ts,z,F,ha,hb,ht,ho,hc,hm,hs⟩ := canonical h
  have hT : T.Pos := by
    unfold Triangle.Pos
    rw [ht]
    exact_mod_cast h.1
  have hO (j : Fin n) : (ts j).Pos := by unfold Triangle.Pos; rw [ho j]; exact one_pos
  obtain ⟨r,hr⟩ := exists_seven T ts z F h.1 ha hb ht ho hs
  obtain ⟨w,e,he⟩ := travel_small T ts z F hs hT hO ho hm ha hb
  let x := data T z
  let u := fun i => ts (e i)
  have hraw : raw (n:=n) (List.ofFn (expand tag w)) x = Slim.pack T u := by
    funext key
    rcases key with j | ⟨i,j⟩
    · rfl
    · simp only [raw_tile,x,he]
      rfl
  have h1 : target (Slim.unpack (Slim.pack T u)) = T := by
    change Triangle.mk (0,0) (T.b.1,0) (T.c.1,T.c.2) = T
    rw [← ha, ← hb]
  have h2 : tile (Slim.unpack (Slim.pack T u)) = u := rfl
  refine ⟨w,r,?_⟩
  rw [hr,hraw,Slim.form_iff h.1,h1,h2]
  refine ⟨ht, fun i => ho (e i), fun i j => hc (e i) (e j), ?_⟩
  intro H
  exact (Fintype.sum_equiv e (fun j => boundary H (u j))
    (fun j => boundary H (ts j)) (fun _ => rfl)).trans (hm H)


@[noinline, nospecialize] def fromTicket (w : Ticket n) : MvPolynomial (Fin 7) ℤ :=
  sevenDirect (expand tag w)

theorem fromTicket_eq (w : Ticket n) : fromTicket w = sevenPoly (expand tag w) :=
  sevenDirect_eq _

theorem seven_iff (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ ∃ (w : Ticket n) (x : Fin 7 → ℝ),
      MvPolynomial.eval₂ (Int.castRingHom ℝ) x (fromTicket w) = 0 := by
  rw [ordinary_iff]
  simp only [fromTicket_eq,eval_sevenPoly]
  constructor
  · exact fun h => ⟨h.1, encode_small h⟩
  · rintro ⟨hn,w,x,hx⟩
    apply (Slim.tileable_iff_slim n).mpr
    exact ⟨hn,raw (List.ofFn (expand tag w)) (seven n x), (Slim.eval_slim _).trans hx⟩

end EP634.Code
