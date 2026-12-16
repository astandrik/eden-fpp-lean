import PriceData7
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=7 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment7 :
    alignedCheck01 7 16 matrixRows7 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread7 : InSpread01 7 16 matrix7 center16 delta16 :=
  inSpread_of_aligned01 7 16 (by decide) matrixRows7 centerRows16 deltaRows16
    matrix7_rows alignment7

end EdenPrice
#print axioms EdenPrice.alignment7
#print axioms EdenPrice.inSpread7
