import Q7TriTree10230

namespace EdenSeven.Reprice.Bill10230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10230 EdenSeven.Reprice.V1023

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill10230
#print axioms EdenSeven.Reprice.Bill10230.safe
#print axioms EdenSeven.Reprice.Bill10230.paid
