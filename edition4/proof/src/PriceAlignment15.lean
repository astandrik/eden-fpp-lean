import PriceData15
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=15 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment15 :
    alignedCheck01 15 16 matrixRows15 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread15 : InSpread01 15 16 matrix15 center16 delta16 :=
  inSpread_of_aligned01 15 16 (by decide) matrixRows15 centerRows16 deltaRows16
    matrix15_rows alignment15

end EdenPrice
#print axioms EdenPrice.alignment15
#print axioms EdenPrice.inSpread15
