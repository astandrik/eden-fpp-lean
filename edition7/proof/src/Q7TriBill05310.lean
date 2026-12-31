import Q7TriTree05310

namespace EdenSeven.Reprice.Bill05310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05310 EdenSeven.Reprice.V0531

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill05310
#print axioms EdenSeven.Reprice.Bill05310.safe
#print axioms EdenSeven.Reprice.Bill05310.paid
