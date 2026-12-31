import Q7TriTree15320

namespace EdenSeven.Reprice.Bill15320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15320 EdenSeven.Reprice.V1532

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill15320
#print axioms EdenSeven.Reprice.Bill15320.safe
#print axioms EdenSeven.Reprice.Bill15320.paid
