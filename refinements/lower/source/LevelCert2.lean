import SingleLevel
import NumG2
import NumF2
import NumR2
import NumU2

namespace LatticeNums
open EdenBaseFast
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem bg2 : Bounded (count 2) g2 :=
  bounded_of_test (by decide +kernel)

theorem bf2 : Bounded (count 2) f2 :=
  bounded_of_test (by decide +kernel)

theorem bR2 : Bounded (count 2) R2 :=
  bounded_of_test (by decide +kernel)

theorem bu2 : Bounded (count 2) u2 :=
  bounded_of_test (by decide +kernel)

theorem fl2 : ∀ i < count 2, EdenLowWire.bottom 2 ≤ single g2 2 i :=
  lower_of_test bg2 (by decide) (by decide +kernel)

theorem mx2 : ∀ i < count 2, single g2 2 i ≤ EdenLowWire.topPrice 2 :=
  upper_of_test bg2 (by decide) (by decide +kernel)

theorem tp2 :
    tip 13728492 (single g2) (single f2) (single R2) 2 = EdenLowWire.tipLimit 2 := by
  decide +kernel

theorem cl2 : single R2 2 (EdenBaseFast.last 2) = 3235655 := by
  decide +kernel

end LatticeNums
