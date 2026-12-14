import SingleLevel
import NumG5
import NumF5
import NumR5
import NumU5

namespace LatticeNums
open EdenBaseFast
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem bg5 : Bounded (count 5) g5 :=
  bounded_of_test (by decide +kernel)

theorem bf5 : Bounded (count 5) f5 :=
  bounded_of_test (by decide +kernel)

theorem bR5 : Bounded (count 5) R5 :=
  bounded_of_test (by decide +kernel)

theorem bu5 : Bounded (count 5) u5 :=
  bounded_of_test (by decide +kernel)

theorem fl5 : ∀ i < count 5, EdenLowWire.bottom 5 ≤ single g5 5 i :=
  lower_of_test bg5 (by decide) (by decide +kernel)

theorem mx5 : ∀ i < count 5, single g5 5 i ≤ EdenLowWire.topPrice 5 :=
  upper_of_test bg5 (by decide) (by decide +kernel)

theorem tp5 :
    tip 13728492 (single g5) (single f5) (single R5) 5 = EdenLowWire.tipLimit 5 := by
  decide +kernel

theorem cl5 : single R5 5 (EdenBaseFast.last 5) = -6216 := by
  decide +kernel

end LatticeNums
