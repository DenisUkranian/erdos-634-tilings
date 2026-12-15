import EP634.Amplify

namespace EP634.Plane

theorem tileable_one : Tileable 1 := by
  let T : Triangle := ⟨(0,0),(1,0),(0,1)⟩
  have ht : T.Pos := by norm_num [T,Triangle.Pos,det]
  refine (tileable_iff_matched 1).mpr ⟨by decide,T,fun _ => T,ht,fun _ => ht,?_,?_⟩
  · intro i j
    exact Or.inl rfl
  · intro H
    simp

theorem tileable_square {k : ℕ} (hk : 0 < k) : Tileable (k^2) := by
  simpa using amplify tileable_one hk

end EP634.Plane
