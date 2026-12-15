import EP634.TernaryCount
import EP634.SmallWalk

/-!
# Reading a ternary traversal plan

Read the slots in increasing order. At an occupied slot emit the next
branch, otherwise emit a blank. Every list with the specified length
and number of discoveries can be represented in this way.
-/

namespace EP634.Code

namespace Signals

private def fill : List Bool → List Branch → List (Option Branch)
  | [], _ => []
  | false :: ms, ts => none :: fill ms ts
  | true :: ms, [] => none :: fill ms []
  | true :: ms, t :: ts => some t :: fill ms ts

private theorem fill_length (ms : List Bool) (ts : List Branch) :
    (fill ms ts).length = ms.length := by
  induction ms generalizing ts with
  | nil => rfl
  | cons m ms ih => cases m <;> cases ts <;> simp [fill,ih]

private theorem fill_back (l : List (Option Branch)) :
    fill (l.map Option.isSome) (l.filterMap id) = l := by
  induction l with
  | nil => rfl
  | cons x l ih => cases x <;> simp [fill,ih]

private theorem vectorize_eq {α : Type} {l : List α} (d : α) {k : ℕ} (h : l.length = k) :
    List.ofFn (Small.vectorize l d k) = l := by
  apply List.ext_getElem (by rw [List.length_ofFn,h])
  intro i _ hi
  simp [Small.vectorize,List.getElem?_eq_getElem hi]

private theorem positions {m : ℕ} (mask : Fin m → Bool) :
    ∃ S : Finset (Fin m), S.card = (List.ofFn mask).countP id ∧
      (fun i => decide (i ∈ S)) = mask := by
  refine ⟨((List.finRange m).filter mask).toFinset,?_,?_⟩
  · rw [List.toFinset_card_of_nodup ((List.nodup_finRange _).filter _),
      List.ofFn_eq_map,List.countP_map,List.countP_eq_length_filter]
    rfl
  · funext i
    simp [List.mem_finRange]

private theorem read_back (ms : List Bool) (ts : List Branch) (h : ms.countP id = ts.length) :
    (fill ms ts).map Option.isSome = ms ∧ (fill ms ts).filterMap id = ts := by
  induction ms generalizing ts with
  | nil =>
    have ht : ts = [] := List.length_eq_zero_iff.mp h.symm
    simp [ht,fill]
  | cons m ms ih =>
    cases m with
    | false =>
      simp [List.countP_cons] at h
      simp [fill,(ih ts h).1,(ih ts h).2]
    | true =>
      cases ts with
      | nil => simp [List.countP_cons] at h
      | cons t ts =>
        simp [List.countP_cons] at h
        simp [fill,(ih ts h).1,(ih ts h).2]

private theorem occupied {m : ℕ} (S : Finset (Fin m)) :
    (List.ofFn fun i => decide (i ∈ S)).countP id = S.card := by
  obtain ⟨T,ht,hm⟩ := positions (fun i => decide (i ∈ S))
  have he : T = S := by
    ext i
    simpa using congrFun hm i
  exact ht.symm.trans (congrArg Finset.card he)

end Signals

open Signals in
def signals {n : ℕ} (q : Plan n) : List (Option Branch) :=
  fill (List.ofFn fun i => decide (i ∈ q.1.val)) (List.ofFn q.2)

theorem signals_length {n : ℕ} (q : Plan n) : (signals q).length = 3*(n+1) := by
  rw [signals,Signals.fill_length,List.length_ofFn]

theorem signals_parts {n : ℕ} (q : Plan n) :
    (signals q).map Option.isSome = List.ofFn (fun i => decide (i ∈ q.1.val)) ∧
    (signals q).filterMap id = List.ofFn q.2 := by
  apply Signals.read_back
  rw [Signals.occupied,List.length_ofFn,q.1.property]

theorem signals_count {n : ℕ} (q : Plan n) : ((signals q).filterMap id).length = n := by
  rw [(signals_parts q).2,List.length_ofFn]

theorem signals_injective (n : ℕ) : Function.Injective (signals (n:=n)) := by
  intro p q hpq
  obtain ⟨hm,ht⟩ := signals_parts p
  rw [hpq,(signals_parts q).1] at hm
  rw [hpq,(signals_parts q).2] at ht
  refine Prod.ext (Subtype.ext ?_) (List.ofFn_injective ht.symm)
  ext i
  simpa using congrFun (List.ofFn_injective hm.symm) i

open Signals in
theorem signals_surjective {n : ℕ} (l : List (Option Branch)) (hl : l.length = 3*(n+1))
    (hc : (l.filterMap id).length = n) : ∃ q : Plan n, signals q = l := by
  let mask := Small.vectorize (l.map Option.isSome) false (3*(n+1))
  have hm : List.ofFn mask = l.map Option.isSome := vectorize_eq _ (by rw [List.length_map,hl])
  obtain ⟨S,hs,he⟩ := positions mask
  have hcard : S.card = n := by
    rw [hs,hm,List.countP_map,← hc,List.length_filterMap_eq_countP]
    rfl
  refine ⟨(⟨S,hcard⟩,Small.vectorize (l.filterMap id) default n),?_⟩
  simp only [signals,he,hm,vectorize_eq _ hc,fill_back]

end EP634.Code
