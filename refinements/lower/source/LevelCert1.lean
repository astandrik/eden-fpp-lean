import SingleLevel
import NumG1
import NumF1
import NumR1
import NumU1

namespace LatticeNums
open EdenBaseFast
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem bg1 : Bounded (count 1) g1 :=
  bounded_of_test (by decide +kernel)

theorem bf1 : Bounded (count 1) f1 :=
  bounded_of_test (by decide +kernel)

theorem bR1 : Bounded (count 1) R1 :=
  bounded_of_test (by decide +kernel)

theorem bu1 : Bounded (count 1) u1 :=
  bounded_of_test (by decide +kernel)

theorem fl1 : ∀ i < count 1, EdenLowWire.bottom 1 ≤ single g1 1 i :=
  lower_of_test bg1 (by decide) (by decide +kernel)

theorem mx1 : ∀ i < count 1, single g1 1 i ≤ EdenLowWire.topPrice 1 :=
  upper_of_test bg1 (by decide) (by decide +kernel)

theorem tp1 :
    tip 13728492 (single g1) (single f1) (single R1) 1 = EdenLowWire.tipLimit 1 := by
  decide +kernel

theorem cl1 : single R1 1 (EdenBaseFast.last 1) = 33893059 := by
  decide +kernel

end LatticeNums
