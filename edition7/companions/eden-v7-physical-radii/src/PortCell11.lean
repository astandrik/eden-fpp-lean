import MoreRows7

namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table11 :
    rowEq (primitive (priceAt 6 2 7 37063 40632))
      (mul 1 contact11) = true := by decide +kernel

theorem value11 (x : Change) :
    priceAt 6 2 7 37063 40632 x = 1 * evaluate contact11 x :=
  response table11 x

#print axioms table11
#print axioms value11
end Port7
