import PriceSpread
import PriceSpread16

/-! Tightest comparison in the common d=4…16 plan, zero-based index 3093. -/
namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1000000

def firstSpread : Job := (100,18,67,4835703278458516698824704)

theorem firstSpread_ok :
    spreadCheck 16 centerRows16 deltaRows16 [firstSpread] = true := by decide +kernel

theorem firstSpread_bound : SpreadBlock 16 center16 delta16 100 18 82 67 := by
  exact spread_sound 16 (by decide) centerRows16 deltaRows16 center16_rows delta16_rows
    center16_well delta16_well [firstSpread] firstSpread_ok firstSpread (by simp)
    82 (by decide) (by decide +kernel)

end EdenPrice
#print axioms EdenPrice.firstSpread_ok
#print axioms EdenPrice.firstSpread_bound
