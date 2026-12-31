import Q7TriTree06120

namespace EdenSeven.Reprice.Bill06120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06120 EdenSeven.Reprice.V0612

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill06120
#print axioms EdenSeven.Reprice.Bill06120.safe
#print axioms EdenSeven.Reprice.Bill06120.paid
