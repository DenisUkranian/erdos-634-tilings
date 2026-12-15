import EP634.TernaryRead
import EP634.TernaryLength
import EP634.TernaryBuild
import EP634.TernaryScan
import EP634.AllCounts

/-! Restrict the real and arithmetic tests to the ordered choices of children. -/
namespace EP634.Code
open EP634.Plane EP634.Plane.Poly
variable {n : ℕ}

def planTicket (p : Plan n) : Ticket n := Small.pack (unroll (signals p)) n

open Small in
theorem walk_plan (σ : Equiv.Perm (Slot n))
    (h : ∀ S : Finset (Option (Fin n)), none ∈ S →
      (∀ i : Slot n, i.1 ∈ S → (σ i).1 ∈ S) → S = Finset.univ)
    (f : Option (Fin n) → Tri ℝ) (flags : Option (Fin n) → Option Bool)
    (hf : flags none = none) (makeTag : Option Bool → Letter → Tag)
    (trans : Tag → Tri ℝ → Tri ℝ)
    (htrans : ∀ i : Slot n, (σ i).1 ≠ none → ∃ t : Letter,
      t.1 = i.2 ∧ flags (σ i).1 = some t.2.1 ∧
        f (σ i).1 = trans (makeTag (flags i.1) t) (f i.1)) :
    ∃ p : Plan n, ∃ e : Equiv.Perm (Fin n),
      ∀ i, (decode trans (f none) (List.ofFn (expand makeTag (planTicket p))))[i.val]?.getD
        (f none) = f (some (e i)) := by
  let pair := fun j => (f j,flags j)
  have hpair (i : Slot n) (hne : (σ i).1 ≠ none) :
      ∃ a : Branch, pair (σ i).1 = advance makeTag trans (i.2,a) (pair i.1) := by
    obtain ⟨⟨k,a⟩,hh,ht,hg⟩ := htrans i hne
    change k = i.2 at hh
    subst k
    exact ⟨a,Prod.ext hg ht⟩
  obtain ⟨vs,l,w,t,hp⟩ := slots_build σ h pair (advance makeTag trans) hpair
  obtain ⟨e,he⟩ := t.permute hp
  have hlen : vs.length = n := hp.length_eq.trans List.length_ofFn
  obtain ⟨hl,hc,hw⟩ := t.sizes
  rw [hlen,Nat.add_zero] at hl
  rw [hlen] at hc hw
  obtain ⟨p,hs⟩ := signals_surjective l hl hc
  refine ⟨p,e,fun i => ?_⟩
  rw [planTicket,hs,unroll_eq t]
  exact (read_pair makeTag trans (pair none) hf w hw i).trans (congrArg Prod.fst (he i))

theorem travel_plan (T : Triangle) (ts : Fin n → Triangle)
    (z : Fin 3 → ℝ) (F : Fin n → Bool) (hc : ∀ i, Canon (ts i) z (F i))
    (ht : T.Pos) (ho : ∀ i, (ts i).Pos)
    (hd : ∀ i, det (ts i).a (ts i).b (ts i).c = 1)
    (hm : Matched T ts)
    (ha : T.a = (0,0)) (hb : T.b.2 = 0) :
    ∃ w : Plan n, ∃ e : Equiv.Perm (Fin n),
      ∀ i : Fin n, recover (List.ofFn (expand tag (planTicket w))) (data T z) i = trip (ts (e i)) := by
  obtain ⟨σ,hσ⟩ := (matched_iff_perm T ts).mp hm
  let x := data T z
  have next_step (i : Slot n) (hne : (σ i).1 ≠ none) :
      ∃ u : Letter, u.1 = i.2 ∧ state F (σ i).1 = some u.2.1 ∧
        faces T ts (σ i).1 = step x (tag (state F i.1) u) (faces T ts i.1) := by
    obtain ⟨he,hl⟩ := hσ i
    generalize σ i = p at *
    rcases p with ⟨_ | j,r⟩
    · exact (hne rfl).elim
    · exact one_letter T ts z F hc hd i (slot_ne ht ho i) j r he hl
  obtain ⟨w,e,he⟩ := walk_plan σ (no_closed_pack ho σ hσ) (faces T ts) (state F) rfl tag (step x) next_step
  refine ⟨w,e,fun i => ?_⟩
  unfold recover
  rw [start_data T ts z ha hb]
  exact he i

theorem encode_plan (h : Tileable n) :
    ∃ (w : Plan n) (r : Fin 7 → ℝ), Slim.form (n:=n) (raw (List.ofFn (expand tag (planTicket w))) (seven n r)) = 0 := by
  obtain ⟨T,ts,z,F,ha,hb,ht,ho,hc,hm,hs⟩ := canonical h
  have hT : T.Pos := by
    unfold Triangle.Pos
    rw [ht]
    exact_mod_cast h.1
  have hO (j : Fin n) : (ts j).Pos := by unfold Triangle.Pos; rw [ho j]; exact one_pos
  obtain ⟨r,hr⟩ := exists_seven T ts z F h.1 ha hb ht ho hs
  obtain ⟨w,e,he⟩ := travel_plan T ts z F hs hT hO ho hm ha hb
  let x := data T z
  let u := fun i => ts (e i)
  have hraw : raw (n:=n) (List.ofFn (expand tag (planTicket w))) x = Slim.pack T u := by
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


@[noinline, nospecialize] def planPoly (p : Plan n) := fromTicket (planTicket p)

theorem plan_real (n : ℕ) :
    OrdinaryTiling n ↔ 0 < n ∧ ∃ (p : Plan n) (r : Fin 7 → ℝ),
      MvPolynomial.eval₂ (Int.castRingHom ℝ) r (planPoly p) = 0 := by
  constructor
  · intro h
    have ht := (ordinary_iff n).mp h
    obtain ⟨p,r,hr⟩ := encode_plan ht
    refine ⟨ht.1,p,r,?_⟩
    rw [planPoly,fromTicket_eq,eval_sevenPoly]
    exact hr
  · rintro ⟨hn,p,r,hr⟩
    exact (seven_iff n).mpr ⟨hn,planTicket p,r,hr⟩

theorem plan_polynomial (p : Plan n) :
    ∃ i : Index n, planPoly p = testPoly n i := by
  obtain ⟨i,hi⟩ := (ticketAt_bijective n).2 (planTicket p)
  exact ⟨i,by rw [testPoly,hi,planPoly]⟩

end EP634.Code
