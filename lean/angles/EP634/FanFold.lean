import EP634.ShapeTables
import EP634.Amplify
import EP634.EqualArea

/-! Square amplification preserves the entire labelled tile triple,
including for reflected tiles and T-junctions. -/
noncomputable section
namespace EP634.Fan
open Code Plane Structure

theorem amplify_shapes {n k : ℕ} {x b : Shape} (h : Code.ValidShape n x b)
    (hk : 0 < k) : Code.ValidShape (n*k^2) x (fun i => (k:ℝ) * b i) := by
  obtain ⟨hn,hx,hb,T,ts,F,ha,hy,hd,hu,hcov,hc,ht⟩ := h
  have hT : T.Pos := by unfold Triangle.Pos; rw [hd]; positivity
  have ho (i) : (ts i).Pos := by unfold Triangle.Pos; rw [hu]; norm_num
  let S : Grid.Shapes := Set.range fun i => (ts i).sides
  have pack : Grid.Packet S n (Grid.bd T) :=
    ⟨ts,fun i => ⟨ho i,i,rfl⟩,(covers_iff_matched hT ho).mp hcov⟩
  obtain ⟨t,hs,hm⟩ := Grid.grid_packet pack k
  have he (i) : ∃ j, (ts j).sides = (t i).sides := (hs i).2
  choose f hf using he
  have canon (i) : Canon (t i) (sqSides x) (F (f i)) := (hf i).symm.trans (hc (f i))
  have unit (i) : det (t i).a (t i).b (t i).c = 1 :=
    (equal_det (hs i).1 (ho (f i)) (canon_congruent (canon i) (hc (f i)))).trans (hu (f i))
  let U := Grid.dilate T k
  have hd' : det U.a U.b U.c = ((n*k^2:ℕ):ℝ) := by
    simp only [U,Grid.dilate,Grid.node,det,Nat.cast_zero,Nat.cast_mul,Nat.cast_pow]
    unfold det at hd
    linear_combination (k:ℝ)^2 * hd
  have hU : U.Pos := by unfold Triangle.Pos; rw [hd']; positivity
  refine ⟨by positivity,hx,fun i => mul_pos (by positivity) (hb i),U,t,F ∘ f,
    ?_,?_,hd',unit,(covers_iff_matched hU (fun i => (hs i).1)).mpr hm,canon,?_⟩
  · simp [U,Grid.dilate,Grid.node]
  · simp [U,Grid.dilate,Grid.node,ha,hy]
  · intro i
    have hu' : six U (sqSides x) (Fin.natAdd 3 i) =
        (k:ℝ)^2 * six T (sqSides x) (Fin.natAdd 3 i) := by
      fin_cases i
      · change dist2 U.b U.c = (k:ℝ)^2 * dist2 T.b T.c
        simp [dist2,U,Grid.dilate,Grid.node]; ring
      · change dist2 U.c U.a = (k:ℝ)^2 * dist2 T.c T.a
        simp [dist2,U,Grid.dilate,Grid.node]; ring
      · change dist2 U.a U.b = (k:ℝ)^2 * dist2 T.a T.b
        simp [dist2,U,Grid.dilate,Grid.node]; ring
    rw [hu',mul_pow,ht i]
    ring

end EP634.Fan
end
