import PriceData4
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=4 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment4 :
    alignedCheck01 4 16 matrixRows4 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread4 : InSpread01 4 16 matrix4 center16 delta16 :=
  inSpread_of_aligned01 4 16 (by decide) matrixRows4 centerRows16 deltaRows16
    matrix4_rows alignment4

end EdenPrice
#print axioms EdenPrice.alignment4
#print axioms EdenPrice.inSpread4
