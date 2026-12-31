import Q7TriTree09220

namespace EdenSeven.Reprice.Bill09220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09220 EdenSeven.Reprice.V0922

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill09220
#print axioms EdenSeven.Reprice.Bill09220.safe
#print axioms EdenSeven.Reprice.Bill09220.paid
