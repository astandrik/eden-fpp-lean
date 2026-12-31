import Q7TriTree11330

namespace EdenSeven.Reprice.Bill11330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11330 EdenSeven.Reprice.V1133

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill11330
#print axioms EdenSeven.Reprice.Bill11330.safe
#print axioms EdenSeven.Reprice.Bill11330.paid
