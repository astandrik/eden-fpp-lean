import MoreRows7

namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table7 :
    rowEq (primitive (priceAt 0 0 0 38828 36287))
      (mul 1 contact7) = true := by decide +kernel

theorem value7 (x : Change) :
    priceAt 0 0 0 38828 36287 x = 1 * evaluate contact7 x :=
  response table7 x

#print axioms table7
#print axioms value7
end Port7
