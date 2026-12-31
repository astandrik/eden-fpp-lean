import RimContact7

namespace Rim7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 22000000

theorem exposed :
    Signed1329.cBase 20 0 0 0 0 =
    330231127124333554724966968566590792123438037498129884946865821259329692584102504000000000000000000000000000000000000000000000000000000000 := by
  rw [← origin_digit 20 0 0 (by decide) (by decide) (by decide)]
  decide +kernel

#check exposed
#print axioms exposed
end Rim7
