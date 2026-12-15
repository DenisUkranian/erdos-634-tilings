import EP634.EuclideanHull
import EP634.RigidHull

/-! An intrinsic formulation with sets in the Euclidean plane.
No choice of orientation, coordinates of witnesses, side labels, or edge incidence
is part of this statement. Positivity of n follows from coverage. -/
noncomputable section
namespace EP634
open Plane

def FilledTriangle (S : Set EPlane) : Prop :=
  (interior S).Nonempty ∧ ∃ a b c : EPlane, S = convexHull ℝ {a,b,c}

def OrdinaryTiling (n : ℕ) : Prop :=
  ∃ (T : Set EPlane) (P : Fin n → Set EPlane),
    FilledTriangle T ∧ (∀ i, FilledTriangle (P i)) ∧
    (∀ i j, ∃ e : EPlane ≃ᵢ EPlane, e '' P i = P j) ∧
    T = ⋃ i, P i ∧
    Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j)))

theorem filled_iff (S : Set EPlane) :
    FilledTriangle S ↔ ∃ t : Triangle, t.Pos ∧ S = convexHull ℝ t.vertices := by
  constructor
  · rintro ⟨hi,a,b,c,rfl⟩
    obtain ⟨a,rfl⟩ := bijective_euclid.2 a
    obtain ⟨b,rfl⟩ := bijective_euclid.2 b
    obtain ⟨c,rfl⟩ := bijective_euclid.2 c
    have h : det a b c ≠ 0 := (euclid_nonempty_iff ⟨a,b,c⟩).mp hi
    rcases lt_or_gt_of_ne h with hn|hp
    · have hrev : det a c b = - det a b c := by unfold det; ring
      refine ⟨⟨a,c,b⟩,show 0 < det a c b by rw [hrev]; exact neg_pos.mpr hn,?_⟩
      unfold Triangle.vertices
      congr 1
      ext
      simp [or_comm]
    · exact ⟨⟨a,b,c⟩,hp,rfl⟩
  · rintro ⟨t,hp,rfl⟩
    exact ⟨(euclid_nonempty_iff t).mpr (ne_of_gt hp),euclid t.a,euclid t.b,euclid t.c,rfl⟩

theorem ordinary_iff (n : ℕ) : OrdinaryTiling n ↔ Tileable n := by
  constructor
  · rintro ⟨S,P,hs,hp,hr,hu,hd⟩
    obtain ⟨x,hx⟩ := hs.1
    have hx' : x ∈ S := interior_subset hx
    rw [hu, Set.mem_iUnion] at hx'
    obtain ⟨i,_⟩ := hx'
    obtain ⟨T,ht,rfl⟩ := (filled_iff S).mp hs
    choose t ho he using fun j => (filled_iff (P j)).mp (hp j)
    have hP : P = fun j => convexHull ℝ (t j).vertices := funext he
    subst P
    exact ⟨Nat.zero_lt_of_lt i.isLt,T,t,ht,ho,
      fun j k => (congruent_iff_hullRigid (ho j) (ho k)).mpr (hr j k),
      (covers_iff_euclid ht ho).mpr ⟨hu,hd⟩⟩
  · rintro ⟨_,T,t,ht,ho,hc,h⟩
    exact ⟨convexHull ℝ T.vertices,fun j => convexHull ℝ (t j).vertices,
      (filled_iff _).mpr ⟨T,ht,rfl⟩, fun j => (filled_iff _).mpr ⟨t j,ho j,rfl⟩,
      fun j k => (congruent_iff_hullRigid (ho j) (ho k)).mp (hc j k),
      (covers_iff_euclid ht ho).mp h⟩

end EP634
end
