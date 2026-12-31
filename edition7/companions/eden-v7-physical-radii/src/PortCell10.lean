import MoreRows7

namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table10 :
    rowEq (primitive (priceAt 0 8 8 38059 38173))
      (mul 1 contact10) = true := by decide +kernel

theorem value10 (x : Change) :
    priceAt 0 8 8 38059 38173 x = 1 * evaluate contact10 x :=
  response table10 x

#print axioms table10
#print axioms value10
end Port7
