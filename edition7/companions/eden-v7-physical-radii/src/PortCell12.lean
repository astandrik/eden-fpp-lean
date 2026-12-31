import MoreRows7

namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table12 :
    rowEq (primitive (priceAt 11 10 7 37031 38909))
      (mul 1 contact12) = true := by decide +kernel

theorem value12 (x : Change) :
    priceAt 11 10 7 37031 38909 x = 1 * evaluate contact12 x :=
  response table12 x

#print axioms table12
#print axioms value12
end Port7
