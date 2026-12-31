import Q7TriTree10010

namespace EdenSeven.Reprice.Bill10010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10010 EdenSeven.Reprice.V1001

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill10010
#print axioms EdenSeven.Reprice.Bill10010.safe
#print axioms EdenSeven.Reprice.Bill10010.paid
