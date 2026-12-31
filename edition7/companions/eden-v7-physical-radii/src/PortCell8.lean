import MoreRows7

namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table8 :
    rowEq (primitive (priceAt 0 4 4 38086 38086))
      (mul 2 contact8) = true := by decide +kernel

theorem value8 (x : Change) :
    priceAt 0 4 4 38086 38086 x = 2 * evaluate contact8 x :=
  response table8 x

#print axioms table8
#print axioms value8
end Port7
