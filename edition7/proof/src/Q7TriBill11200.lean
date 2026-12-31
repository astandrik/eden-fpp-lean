import Q7TriTree11200

namespace EdenSeven.Reprice.Bill11200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11200 EdenSeven.Reprice.V1120

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill11200
#print axioms EdenSeven.Reprice.Bill11200.safe
#print axioms EdenSeven.Reprice.Bill11200.paid
