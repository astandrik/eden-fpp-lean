import Q7TriTree11310

namespace EdenSeven.Reprice.Bill11310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11310 EdenSeven.Reprice.V1131

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill11310
#print axioms EdenSeven.Reprice.Bill11310.safe
#print axioms EdenSeven.Reprice.Bill11310.paid
