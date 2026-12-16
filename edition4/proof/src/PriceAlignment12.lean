import PriceData12
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=12 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment12 :
    alignedCheck01 12 16 matrixRows12 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread12 : InSpread01 12 16 matrix12 center16 delta16 :=
  inSpread_of_aligned01 12 16 (by decide) matrixRows12 centerRows16 deltaRows16
    matrix12_rows alignment12

end EdenPrice
#print axioms EdenPrice.alignment12
#print axioms EdenPrice.inSpread12
