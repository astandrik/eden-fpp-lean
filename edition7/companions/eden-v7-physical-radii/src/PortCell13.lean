import MoreRows7

namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table13 :
    rowEq (primitive (priceAt 19 1 1 42851 38151))
      (mul 100000000000000000000000000000 contact13) = true := by decide +kernel

theorem value13 (x : Change) :
    priceAt 19 1 1 42851 38151 x = 100000000000000000000000000000 * evaluate contact13 x :=
  response table13 x

#print axioms table13
#print axioms value13
end Port7
