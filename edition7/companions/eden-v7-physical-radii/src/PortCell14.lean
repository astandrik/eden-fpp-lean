import MoreRows7

namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table14 :
    rowEq (primitive (priceAt 20 7 7 42401 41574))
      (mul 100000000000000000 contact14) = true := by decide +kernel

theorem value14 (x : Change) :
    priceAt 20 7 7 42401 41574 x = 100000000000000000 * evaluate contact14 x :=
  response table14 x

#print axioms table14
#print axioms value14
end Port7
