import PriceData10
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=10 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment10 :
    alignedCheck01 10 16 matrixRows10 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread10 : InSpread01 10 16 matrix10 center16 delta16 :=
  inSpread_of_aligned01 10 16 (by decide) matrixRows10 centerRows16 deltaRows16
    matrix10_rows alignment10

end EdenPrice
#print axioms EdenPrice.alignment10
#print axioms EdenPrice.inSpread10
