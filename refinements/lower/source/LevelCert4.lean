import SingleLevel
import NumG4
import NumF4
import NumR4
import NumU4

namespace LatticeNums
open EdenBaseFast
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem bg4 : Bounded (count 4) g4 :=
  bounded_of_test (by decide +kernel)

theorem bf4 : Bounded (count 4) f4 :=
  bounded_of_test (by decide +kernel)

theorem bR4 : Bounded (count 4) R4 :=
  bounded_of_test (by decide +kernel)

theorem bu4 : Bounded (count 4) u4 :=
  bounded_of_test (by decide +kernel)

theorem fl4 : ∀ i < count 4, EdenLowWire.bottom 4 ≤ single g4 4 i :=
  lower_of_test bg4 (by decide) (by decide +kernel)

theorem mx4 : ∀ i < count 4, single g4 4 i ≤ EdenLowWire.topPrice 4 :=
  upper_of_test bg4 (by decide) (by decide +kernel)

theorem tp4 :
    tip 13728492 (single g4) (single f4) (single R4) 4 = EdenLowWire.tipLimit 4 := by
  decide +kernel

theorem cl4 : single R4 4 (EdenBaseFast.last 4) = -71083 := by
  decide +kernel

end LatticeNums
