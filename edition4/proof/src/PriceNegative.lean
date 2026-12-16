import PriceFirst3
import PriceFirstSpread

/-! The strongest tested leaves on both plans are sensitive to missing refinements.
    Rejection is about the proposed sufficient box bound, not an actual violating contact. -/
namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1000000

theorem reject_widened3 :
    rowCheck 3 (fromRows matrixRows3) (119,0,0,37778931862957161709568) = false :=
  by decide +kernel

theorem reject_widened_spread :
    rowSpread 16 (fromRows centerRows16) (fromRows deltaRows16)
      (100,0,0,4835703278458516698824704) = false :=
  by decide +kernel

theorem reject_oversized_digit :
    small 133 59 (2^59) = false := by decide +kernel

end EdenPrice
#print axioms EdenPrice.reject_widened3
#print axioms EdenPrice.reject_widened_spread
#print axioms EdenPrice.reject_oversized_digit
