import EP634.FanFoldTwo
import EP634.SquareShapes

/-! Positive squares allow all normalized tiles and in particular an
infinite one-parameter family of both tiles and targets. -/
namespace EP634.Fan
open Structure Code Real

theorem square_infinite {k : ℕ} (hk : 0 < k) :
    {x : Structure.Shape | ∃ b, Code.ValidShape (k^2) x b}.Infinite := by
  refine (twice_infinite hk).mono ?_
  rintro x ⟨b,h⟩
  exact ⟨_,square_shapes hk h.2.1 (constraint h).1⟩

theorem square_targets_infinite {k : ℕ} (hk : 0 < k) :
    {b : Structure.Shape | ∃ x, Code.ValidShape (k^2) x b}.Infinite := by
  have hi : Function.Injective (fun x : Shape => fun i => (k:ℝ) * x i) := by
    intro t u h
    funext i
    exact mul_left_cancel₀ (show (k:ℝ) ≠ 0 by positivity) (congrFun h i)
  refine ((square_infinite hk).image hi.injOn).mono ?_
  rintro _ ⟨x,⟨b,h⟩,rfl⟩
  exact ⟨_,square_shapes hk h.2.1 (constraint h).1⟩

end EP634.Fan
