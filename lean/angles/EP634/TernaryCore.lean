import EP634.TernaryCount
import EP634.SmallWalk

/-! Scan three potential children per node, in slot order. -/
namespace EP634.Code
open EP634.Plane
variable {n : ℕ} {β : Type}

inductive Slots (σ : Equiv.Perm (Slot n)) (f : Option (Fin n) → β) (trans : Letter → β → β) :
    Option (Fin n) → ℕ → List (Option (Fin n)) → List (Option Branch) → List (Option Letter) → Prop
  | done (x) : Slots σ f trans x 3 [] [] []
  | skip {x k vs l w} (hk : k < 3) (tail : Slots σ f trans x (k+1) vs l w) :
      Slots σ f trans x k vs (none :: l) w
  | take {x y k ch rest s t u v} {a : Branch} (hk : k < 3)
      (hy : (σ (x,⟨k,hk⟩)).1 = y)
      (he : f y = trans (⟨k,hk⟩,a) (f x))
      (sub : Slots σ f trans y 0 ch s u) (tail : Slots σ f trans x (k+1) rest t v) :
      Slots σ f trans x k (y :: (ch ++ rest)) (some a :: (s ++ t))
        (some (⟨k,hk⟩,a) :: (u ++ none :: v))

end EP634.Code
