import BorderRows7

namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table15 :
    rowEq (primitive (priceAt 0 9 9 49008 46373))
      (mul 1000000000000000000000000 contact15) = true := by decide +kernel

theorem value15 (x : Change) :
    priceAt 0 9 9 49008 46373 x = 1000000000000000000000000 * evaluate contact15 x :=
  response table15 x

#print axioms table15
#print axioms value15
end Port7
