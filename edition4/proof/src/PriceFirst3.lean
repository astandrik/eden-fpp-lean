import PriceBridge
import PriceData3
import PricePlan3

/-! A real comparison from the tightest accepted leaf of the d=3 certificate. -/
namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 0
set_option exponentiation.threshold 2000000

def tight3 : Job := (119,0,1,37778931862957161709568)

theorem tight3_ok : rowCheck 3 (fromRows matrixRows3) tight3 = true := by decide +kernel

theorem tight3_bound : BlockBound 3 matrix3 119 0 75 1 := by
  exact by_rows 3 (by decide) matrixRows3 matrix3_rows matrix3_well tight3 tight3_ok
    75 (by decide) (by decide +kernel)

theorem plan3_sound (ok : sliceCheck 3 matrixRows3 plan3 = true) :
    ∀ j ∈ plan3, ∀ k < 156, j.2.2.2.testBit k = true →
      BlockBound 3 matrix3 j.1 j.2.1 k j.2.2.1 :=
  slice_sound 3 (by decide) matrixRows3 matrix3_rows matrix3_well plan3 ok

end EdenPrice
#print axioms EdenPrice.tight3_ok
#print axioms EdenPrice.tight3_bound
#print axioms EdenPrice.plan3_sound
