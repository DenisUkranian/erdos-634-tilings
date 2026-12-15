import EP634.Local
import EP634.Closure
import EP634.Sufficient
import EP634.Finite

/-!
Exact closed coverage is equivalent to endpoint matching. Congruence
is required of the tiles, with reflections permitted.
-/
noncomputable section
namespace EP634.Plane

theorem covers_iff_matched {n : ℕ} {T : Triangle} {tiles : Fin n → Triangle}
    (ht : T.Pos) (ho : ∀ i, (tiles i).Pos) : Covers T tiles ↔ Matched T tiles :=
  ⟨matched_of_covers ht ho, covers_of_matched ht ho⟩

theorem covers_iff_perm {n : ℕ} {T : Triangle} {tiles : Fin n → Triangle}
    (ht : T.Pos) (ho : ∀ i, (tiles i).Pos) :
    Covers T tiles ↔ ∃ σ : Equiv.Perm (Slot n), ∀ i,
      src T tiles i = dst T tiles (σ i) ∧
      line (src T tiles i) (dst T tiles i) =
        line (src T tiles (σ i)) (dst T tiles (σ i)) :=
  (covers_iff_matched ht ho).trans (matched_iff_perm T tiles)

theorem tileable_iff_matched (n : ℕ) : Tileable n ↔ 0 < n ∧
    ∃ (T : Triangle) (tiles : Fin n → Triangle), T.Pos ∧
      (∀ i, (tiles i).Pos) ∧ (∀ i j, (tiles i).Congruent (tiles j)) ∧ Matched T tiles := by
  unfold Tileable
  constructor
  · rintro ⟨hn,T,t,ht,ho,hc,h⟩
    exact ⟨hn,T,t,ht,ho,hc,(covers_iff_matched ht ho).mp h⟩
  · rintro ⟨hn,T,t,ht,ho,hc,h⟩
    exact ⟨hn,T,t,ht,ho,hc,(covers_iff_matched ht ho).mpr h⟩

end EP634.Plane
end
