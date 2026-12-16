import PriceData16
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=16 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment16 :
    alignedCheck01 16 16 matrixRows16 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread16 : InSpread01 16 16 matrix16 center16 delta16 :=
  inSpread_of_aligned01 16 16 (by decide) matrixRows16 centerRows16 deltaRows16
    matrix16_rows alignment16

end EdenPrice
#print axioms EdenPrice.alignment16
#print axioms EdenPrice.inSpread16
