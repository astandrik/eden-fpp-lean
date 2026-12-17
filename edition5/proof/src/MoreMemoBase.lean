import MoreLayer

/- Finite caches for the upper contact proof. Values outside the verified
   interval are computed by the original function. -/
namespace Memo897
open Arithmetic897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

abbrev Sig := Int → Int
abbrev Data := Nat → Int

def cert (lo : Int) (n : Nat) (a : Data) (f : Sig) : Bool :=
  (List.range n).all fun k => a k == f (lo + (k : Int))

def backed (lo : Int) (n : Nat) (a : Data) (f : Sig) : Sig :=
  fun i => if lo ≤ i ∧ i < lo + (n : Int) then a (i-lo).toNat else f i

theorem backed_eq (lo : Int) (n : Nat) (a : Data) (f : Sig)
    (ok : cert lo n a f = true) : backed lo n a f = f := by
  funext i
  unfold backed
  split
  next h =>
    unfold cert at ok
    have hk : (i-lo).toNat < n := by omega
    have ha : a (i-lo).toNat = f (lo + ((i-lo).toNat : Int)) :=
      eq_of_beq (List.all_eq_true.mp ok _ (List.mem_range.mpr hk))
    rw [show lo + ((i-lo).toNat : Int) = i by omega] at ha
    exact ha
  · rfl

def family (lo : Int) (n : Nat) (cache : Nat → Data) (f : Nat → Sig) (u : Nat) : Sig :=
  if u < 8 then backed lo n (cache u) (f u) else f u

theorem family_eq (lo : Int) (n : Nat) (cache : Nat → Data) (f : Nat → Sig)
    (ok : ∀ u : Nat, u < 8 → cert lo n (cache u) (f u) = true) :
    family lo n cache f = f := by
  funext u
  unfold family
  split
  next h => exact backed_eq _ _ _ _ (ok u h)
  · rfl

#print axioms backed_eq
#print axioms family_eq
end Memo897
