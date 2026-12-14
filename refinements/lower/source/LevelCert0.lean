import SingleLevel
import NumG0
import NumF0
import NumU0

namespace LatticeNums
open EdenBaseFast
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem bg0 : Bounded (count 0) g0 :=
  bounded_of_test (by decide +kernel)

theorem bf0 : Bounded (count 0) f0 :=
  bounded_of_test (by decide +kernel)

theorem bu0 : Bounded (count 0) u0 :=
  bounded_of_test (by decide +kernel)

theorem fl0 : ∀ i < count 0, EdenLowWire.bottom 0 ≤ single g0 0 i :=
  lower_of_test bg0 (by decide) (by decide +kernel)

theorem mx0 : ∀ i < count 0, single g0 0 i ≤ EdenLowWire.topPrice 0 :=
  upper_of_test bg0 (by decide) (by decide +kernel)

theorem tp0 :
    tip 13728492 (single g0) (single f0) (single (Wide.splat (count 0) (2^46))) 0 = EdenLowWire.tipLimit 0 := by
  decide +kernel

end LatticeNums
