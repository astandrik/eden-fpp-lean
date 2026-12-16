import PriceData5
import PriceSpread16
import SpreadRows01

/-! Rigorous enclosure of the d=5 aligned table by the common d=4..16 interval. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem alignment5 :
    alignedCheck01 5 16 matrixRows5 centerRows16 deltaRows16 = true := by decide +kernel

theorem inSpread5 : InSpread01 5 16 matrix5 center16 delta16 :=
  inSpread_of_aligned01 5 16 (by decide) matrixRows5 centerRows16 deltaRows16
    matrix5_rows alignment5

end EdenPrice
#print axioms EdenPrice.alignment5
#print axioms EdenPrice.inSpread5
