import TiltOps
import CapPrice

namespace EdenMoment
open EdenWorld

def Led (a b : Nat) := ∀ j, a ≤ j → j < b → leaders 65536 (page j) = true

theorem Led.single {k : Nat} (h : leaders 65536 (page k) = true) : Led k (k+1) := by
  intro i hi hj
  rwa [show i=k by omega]

theorem Led.merge {a b c : Nat} (l : Led a b) (r : Led b c) : Led a c := by
  intro j hj hu
  by_cases h : j < b
  · exact l j hj h
  · exact r j (by omega) hu

set_option exponentiation.threshold 1400000
set_option maxHeartbeats 60000000
theorem seedMean : EdenCap.price (word 13448350) 0 = 1367870430 := by decide +kernel
theorem seedMeanLe : EdenCap.price (word 13448350) 0 ≤ 1500000000 :=
  seedMean.le.trans (by decide)
theorem seedFlat : WideGeo.flat (word 13448350) = true := by decide +kernel
end EdenMoment
#print axioms EdenMoment.seedMean
#print axioms EdenMoment.seedMeanLe
#print axioms EdenMoment.seedFlat
