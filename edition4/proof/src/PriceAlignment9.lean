import PriceData9
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=9 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment9 :
    alignedCheck01 9 16 matrixRows9 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread9 : InSpread01 9 16 matrix9 center16 delta16 :=
  inSpread_of_aligned01 9 16 (by decide) matrixRows9 centerRows16 deltaRows16
    matrix9_rows alignment9

end EdenPrice
#print axioms EdenPrice.alignment9
#print axioms EdenPrice.inSpread9
