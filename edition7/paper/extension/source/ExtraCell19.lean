import ExtraGates7

namespace Port7.Extend
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem window19 : windowTest 1 39378 = true ∧
    windowTest 0 35314 = true := by decide +kernel

theorem table19 :
    rowEq (primitive (priceAt 1 1 2 39378 35314)) (mul 1000000000000 Port7.Finite.line20) = true := by
  decide +kernel

theorem use19 (x : Change) (h : Tests x) :
    0 ≤ evaluate Port7.Finite.line20 x :=
  necessary x h (by decide : 1 < 21) (by decide : 1 < 11)
    (by decide : 2 < 11) (by decide) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) ExtraGates7.pass19
    window19.1 window19.2 (by decide +kernel) (response table19 x)

#print axioms window19
#print axioms table19
#print axioms use19
end Port7.Extend
