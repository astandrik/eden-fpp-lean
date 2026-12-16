import PriceData14
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=14 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment14 :
    alignedCheck01 14 16 matrixRows14 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread14 : InSpread01 14 16 matrix14 center16 delta16 :=
  inSpread_of_aligned01 14 16 (by decide) matrixRows14 centerRows16 deltaRows16
    matrix14_rows alignment14

end EdenPrice
#print axioms EdenPrice.alignment14
#print axioms EdenPrice.inSpread14
