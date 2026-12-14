import SingleLevel
import NumG3
import NumF3
import NumR3
import NumU3

namespace LatticeNums
open EdenBaseFast
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem bg3 : Bounded (count 3) g3 :=
  bounded_of_test (by decide +kernel)

theorem bf3 : Bounded (count 3) f3 :=
  bounded_of_test (by decide +kernel)

theorem bR3 : Bounded (count 3) R3 :=
  bounded_of_test (by decide +kernel)

theorem bu3 : Bounded (count 3) u3 :=
  bounded_of_test (by decide +kernel)

theorem fl3 : ∀ i < count 3, EdenLowWire.bottom 3 ≤ single g3 3 i :=
  lower_of_test bg3 (by decide) (by decide +kernel)

theorem mx3 : ∀ i < count 3, single g3 3 i ≤ EdenLowWire.topPrice 3 :=
  upper_of_test bg3 (by decide) (by decide +kernel)

theorem tp3 :
    tip 13728492 (single g3) (single f3) (single R3) 3 = EdenLowWire.tipLimit 3 := by
  decide +kernel

theorem cl3 : single R3 3 (EdenBaseFast.last 3) = -224351 := by
  decide +kernel

end LatticeNums
