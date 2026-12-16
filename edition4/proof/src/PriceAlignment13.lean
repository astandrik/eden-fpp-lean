import PriceData13
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=13 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment13 :
    alignedCheck01 13 16 matrixRows13 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread13 : InSpread01 13 16 matrix13 center16 delta16 :=
  inSpread_of_aligned01 13 16 (by decide) matrixRows13 centerRows16 deltaRows16
    matrix13_rows alignment13

end EdenPrice
#print axioms EdenPrice.alignment13
#print axioms EdenPrice.inSpread13
