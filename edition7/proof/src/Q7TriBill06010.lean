import Q7TriTree06010

namespace EdenSeven.Reprice.Bill06010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06010 EdenSeven.Reprice.V0601

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill06010
#print axioms EdenSeven.Reprice.Bill06010.safe
#print axioms EdenSeven.Reprice.Bill06010.paid
