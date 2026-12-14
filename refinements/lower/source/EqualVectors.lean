import EqualOps

/-! Compact, strictly typed aggregation of equal-band proofs. -/
namespace EdenStencil
open EdenBaseFast LatticeNums

def eqVecCap (k a t x : Nat) : Nat :=
  if k = 5 then Wide.splat (stride k 0) (2^46-42) else groupedB k a 0 t x

def equalVec (r : Nat → Nat → Nat → Nat → Nat → Nat) (k a t g u x : Nat) : Bool :=
  equalStep k t (r k a t g u) (r k t a g u) (eqVecCap k a t x)

theorem none_below (P : Nat → Prop) : ∀ a < 0, P a := by
  intro a ha
  omega

theorem add_below {P : Nat → Prop} {n : Nat} (h : ∀ a < n, P a) (last : P n) :
    ∀ a < n+1, P a := by
  intro a ha
  by_cases e : a = n
  · exact e.symm ▸ last
  exact h a (by omega)

end EdenStencil
#print axioms EdenStencil.add_below
