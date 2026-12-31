import Q7TriTree02130

namespace EdenSeven.Reprice.Bill02130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02130 EdenSeven.Reprice.V0213

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill02130
#print axioms EdenSeven.Reprice.Bill02130.safe
#print axioms EdenSeven.Reprice.Bill02130.paid
