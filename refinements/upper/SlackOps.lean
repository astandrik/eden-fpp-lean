import BatchAPI

/-! Supplemental price-only gate. The original source, groups, route and all
prices are reused unaltered. Advancement is counted with its physical multiplicity. -/
namespace Tight
open WideRoute EdenWorld EdenBatch

def bonus (n g : Nat) :=
  EdenPay.weighted n g (WideGeo.mux n g 83 (Wide.splat (8*n) 1) 0)

def advances (n : Nat) (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | j+1 => advances n g j + bonus n (g j)

def extra (n src : Nat) (g d : Nat → Nat) : Bool :=
  let v := EdenPay.total n src g d 32
  let lo := Wide.splat (8*n) (2^40-1)
  let a := advances n g 32
  Wide.leAll (8*n) (4*((v >>> 40) &&& lo) + Wide.splat (8*n) 4000000043 + a)
    (4*(v &&& lo))

noncomputable def test (k x : Nat) := extra (size k) (block k) (groups x) (deliver x)

def Prior (k x : Nat) : Prop :=
  Belongs 65536 (stripped x) ∧ EdenCap.accept (size k) (block k) (groups x) (deliver x) 32 = true

def Verified (k : Nat) := ∃ x : Nat, Prior k x ∧ test k x = true

def Complete (lo hi : Nat) := ∀ j, lo ≤ j → j < hi → Verified j

theorem single {k : Nat} (h : Verified k) : Complete k (k+1) := by
  intro i hi hj
  rwa [show i = k by omega]

theorem merge {a b c : Nat} (left : Complete a b) (right : Complete b c) :
    Complete a c := by
  intro i hi hj
  rcases Nat.lt_or_ge i b with h|h
  · exact left i hi h
  · exact right i h hj

end Tight
#print axioms Tight.merge
