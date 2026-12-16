import PriceData11
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=11 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment11 :
    alignedCheck01 11 16 matrixRows11 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread11 : InSpread01 11 16 matrix11 center16 delta16 :=
  inSpread_of_aligned01 11 16 (by decide) matrixRows11 centerRows16 deltaRows16
    matrix11_rows alignment11

end EdenPrice
#print axioms EdenPrice.alignment11
#print axioms EdenPrice.inSpread11
