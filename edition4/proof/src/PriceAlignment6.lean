import PriceData6
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=6 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment6 :
    alignedCheck01 6 16 matrixRows6 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread6 : InSpread01 6 16 matrix6 center16 delta16 :=
  inSpread_of_aligned01 6 16 (by decide) matrixRows6 centerRows16 deltaRows16
    matrix6_rows alignment6

end EdenPrice
#print axioms EdenPrice.alignment6
#print axioms EdenPrice.inSpread6
