import Q7TriTree08010

namespace EdenSeven.Reprice.Bill08010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08010 EdenSeven.Reprice.V0801

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill08010
#print axioms EdenSeven.Reprice.Bill08010.safe
#print axioms EdenSeven.Reprice.Bill08010.paid
