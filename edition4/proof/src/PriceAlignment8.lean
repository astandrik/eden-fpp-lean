import PriceData8
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=8 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment8 :
    alignedCheck01 8 16 matrixRows8 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread8 : InSpread01 8 16 matrix8 center16 delta16 :=
  inSpread_of_aligned01 8 16 (by decide) matrixRows8 centerRows16 deltaRows16
    matrix8_rows alignment8

end EdenPrice
#print axioms EdenPrice.alignment8
#print axioms EdenPrice.inSpread8
