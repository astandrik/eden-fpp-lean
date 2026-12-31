import Q7TriTree11220

namespace EdenSeven.Reprice.Bill11220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11220 EdenSeven.Reprice.V1122

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill11220
#print axioms EdenSeven.Reprice.Bill11220.safe
#print axioms EdenSeven.Reprice.Bill11220.paid
