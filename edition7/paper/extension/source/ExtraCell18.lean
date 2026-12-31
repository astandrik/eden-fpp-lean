import ExtraGates7

namespace Port7.Extend
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem window18 : windowTest 0 37807 = true ∧
    windowTest 0 37162 = true := by decide +kernel

theorem table18 :
    rowEq (primitive (priceAt 0 8 8 37807 37162)) (mul 1 Port7.Finite.line14) = true := by
  decide +kernel

theorem use18 (x : Change) (h : Tests x) :
    0 ≤ evaluate Port7.Finite.line14 x :=
  necessary x h (by decide : 0 < 21) (by decide : 8 < 11)
    (by decide : 8 < 11) (by decide) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) ExtraGates7.pass18
    window18.1 window18.2 (by decide +kernel) (response table18 x)

#print axioms window18
#print axioms table18
#print axioms use18
end Port7.Extend
