import MoreRows7

namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table9 :
    rowEq (primitive (priceAt 0 8 8 36335 37162))
      (mul 1 contact9) = true := by decide +kernel

theorem value9 (x : Change) :
    priceAt 0 8 8 36335 37162 x = 1 * evaluate contact9 x :=
  response table9 x

#print axioms table9
#print axioms value9
end Port7
