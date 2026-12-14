import RouteTiles
import CapAccept

namespace EdenBatch
open WideRoute

def size (k : Nat) := if k = 6566 then 1183 else 2048

def Certified (k : Nat) : Prop :=
  ∃ x : Nat, Belongs 65536 (stripped x) ∧
    EdenCap.accept (size k) (EdenWorld.block k) (groups x) (deliver x) 32 = true

def Covered (lo hi : Nat) : Prop := ∀ j, lo ≤ j → j < hi → Certified j

theorem single {k : Nat} (h : Certified k) : Covered k (k+1) := by
  intro j hj hu
  rwa [show j = k by omega]

theorem merge {a b c : Nat} (l : Covered a b) (r : Covered b c) : Covered a c := by
  intro j hj hu
  by_cases h : j < b
  · exact l j hj h
  · exact r j (by omega) hu
end EdenBatch
#print axioms EdenBatch.merge
