import ExtraGates7

namespace Port7.Extend
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem window17 : windowTest 1 38673 = true ∧
    windowTest 0 35953 = true := by decide +kernel

theorem table17 :
    rowEq (primitive (priceAt 1 8 8 38673 35953)) (mul 1 contact17) = true := by
  decide +kernel

theorem use17 (x : Change) (h : Tests x) :
    0 ≤ evaluate contact17 x :=
  necessary x h (by decide : 1 < 21) (by decide : 8 < 11)
    (by decide : 8 < 11) (by decide) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) ExtraGates7.pass17
    window17.1 window17.2 (by decide +kernel) (response table17 x)

#print axioms window17
#print axioms table17
#print axioms use17
end Port7.Extend
