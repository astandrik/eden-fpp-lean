import Q7TriTree10130

namespace EdenSeven.Reprice.Bill10130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10130 EdenSeven.Reprice.V1013

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill10130
#print axioms EdenSeven.Reprice.Bill10130.safe
#print axioms EdenSeven.Reprice.Bill10130.paid
