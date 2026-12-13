import Mathlib

/-!
# Erdős 634 Criterion §3.1: the port permutation identities

Each dart has a start port and an end port. Given permutations
tau (the polygon successor) and sigma (the matched joins), we
define the polygon rotation R, the involutive matching M and
the face successor D = R ∘ M.

The two key identities D(s_i)=s_(tau(sigma(i))) and
D(t_i)=t_(sigma⁻¹(i)) are proved for *arbitrary* permutations,
not just the 18-port example. These equations are the
combinatorial part of the port reduction; the derivation from
an actual planar tiling is still a separate theorem.
-/

namespace Erdos634
namespace PortPermutations

universe u

inductive Port (α : Type u) where
  | start : α → Port α
  | finish : α → Port α
  deriving DecidableEq

variable {α : Type u}

/-- Rotation around the three-sided polygons. -/
def rotation (tau : Equiv.Perm α) : Port α → Port α
  | .start i => .finish i
  | .finish i => .start (tau i)

/-- Inverse of the polygon rotation. -/
def rotationInverse (tau : Equiv.Perm α) : Port α → Port α
  | .start i => .finish (tau.symm i)
  | .finish i => .start i

theorem rotation_left_inverse (tau : Equiv.Perm α) (p : Port α) :
    rotationInverse tau (rotation tau p) = p := by
  cases p <;> simp [rotation, rotationInverse]

theorem rotation_right_inverse (tau : Equiv.Perm α) (p : Port α) :
    rotation tau (rotationInverse tau p) = p := by
  cases p <;> simp [rotation, rotationInverse]

def rotationPerm (tau : Equiv.Perm α) : Equiv.Perm (Port α) where
  toFun := rotation tau
  invFun := rotationInverse tau
  left_inv := rotation_left_inverse tau
  right_inv := rotation_right_inverse tau

/-- Pair the start of i with the end of sigma i, and conversely. -/
def portMatching (sigma : Equiv.Perm α) : Port α → Port α
  | .start i => .finish (sigma i)
  | .finish i => .start (sigma.symm i)

/-- The matching is automatically an involution. -/
theorem matching_involution (sigma : Equiv.Perm α) (p : Port α) :
    portMatching sigma (portMatching sigma p) = p := by
  cases p <;> simp [portMatching]

/-- No start/end port can be matched with itself. -/
theorem matching_fixed_point_free (sigma : Equiv.Perm α) (p : Port α) :
    portMatching sigma p ≠ p := by
  cases p <;> simp [portMatching]

def matchingPerm (sigma : Equiv.Perm α) : Equiv.Perm (Port α) where
  toFun := portMatching sigma
  invFun := portMatching sigma
  left_inv := matching_involution sigma
  right_inv := matching_involution sigma

/-- D = R ∘ M is the successor on side and corner faces. -/
def faceStep (tau sigma : Equiv.Perm α) (p : Port α) : Port α :=
  rotation tau (portMatching sigma p)

/-- Start ports follow the corner permutation tau ∘ sigma. -/
theorem faceStep_start (tau sigma : Equiv.Perm α) (i : α) :
    faceStep tau sigma (.start i) = .start (tau (sigma i)) := rfl

/-- End ports follow sigma inverse, giving side cycles in reverse. -/
theorem faceStep_finish (tau sigma : Equiv.Perm α) (i : α) :
    faceStep tau sigma (.finish i) = .finish (sigma.symm i) := rfl

/-- The face successor is a permutation on all start and end ports. -/
def facePerm (tau sigma : Equiv.Perm α) : Equiv.Perm (Port α) :=
  (matchingPerm sigma).trans (rotationPerm tau)

theorem facePerm_eq_faceStep (tau sigma : Equiv.Perm α) (p : Port α) :
    facePerm tau sigma p = faceStep tau sigma p := rfl

end PortPermutations
end Erdos634
