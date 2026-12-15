import EP634.Poly

/-!
Cubic-size arithmetic circuit. Each sample uses only one product per bank.
The lengths clearing the denominators are shared by the two banks.
-/
noncomputable section
namespace EP634.Plane.Poly
variable {n : ℕ} {R S : Type} [CommRing R] [CommRing S]

def projFactor (a b p : R × R) (s z : ℕ) : R :=
  d2R a b * ((z : R) - p.1 - p.2 * (s : R)) -
    ((b.1-a.1)^2 * (s : R)^2 + (b.1-a.1)*(b.2-a.2) * (s : R)^3)

abbrev Nodes (n : ℕ) := Fin (3 * Fintype.card (Slot n) + 1)
abbrev Values (n : ℕ) := Fin (Fintype.card (Slot n) + 1)

def mismatch (x : CoordsR n R) (s : Nodes n) (z : Values n) : R :=
  (∏ i : Slot n, projFactor (srcR x i) (dstR x i) (srcR x i) s.val z.val) -
  (∏ i : Slot n, projFactor (srcR x i) (dstR x i) (dstR x i) s.val z.val)

def cubicR (x : CoordsR n R) : R :=
  (∑ i, (orient (x i))^2) +
    ((∑ i : Fin n, ∑ j : Fin n, (shape (sidesR (x (some i))) (sidesR (x (some j))))^2) +
     ∑ s : Nodes n, ∑ z : Values n, (mismatch x s z)^2)

theorem map_cubicR (f : R →+* S) (x : CoordsR n R) :
    f (cubicR x) = cubicR (fun i j => f (x i j)) := by
  simp only [cubicR,orient,shape,err,sidesR,mismatch,projFactor,d2R,detR,srcR,dstR,
    map_add,map_sub,map_mul,map_pow,map_one,map_sum,map_prod,map_natCast]

end EP634.Plane.Poly
end
