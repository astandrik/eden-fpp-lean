import BandShared
import SpreadCertified01

/-! Existential rounded matrix is defined in the proof, not supplied as data. -/
namespace EdenForty.Packed.Band
open EdenPrice EdenPrice.Lanes
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 60000

theorem passed (d : ℕ) (lo : 4 ≤ d) (hd : d ≤ 16)
    (complete : ∀ i < 3*(133+d), Row d i)
    (pricing : spreadCheck 16 centerRows16 deltaRows16 spreadPlan = true) :
    Passed01 d := by
  obtain ⟨bound,fit⟩ := contract d lo hd prepared complete
  exact ⟨coeff d, bound, certified_of_spread_numbers d hd (coeff d) fit pricing⟩

end EdenForty.Packed.Band
#check EdenForty.Packed.Band.passed
#print axioms EdenForty.Packed.Band.passed
