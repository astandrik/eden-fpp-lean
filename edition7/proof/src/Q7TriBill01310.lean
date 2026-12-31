import Q7TriTree01310

namespace EdenSeven.Reprice.Bill01310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01310 EdenSeven.Reprice.V0131

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill01310
#print axioms EdenSeven.Reprice.Bill01310.safe
#print axioms EdenSeven.Reprice.Bill01310.paid
