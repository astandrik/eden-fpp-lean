import Q7TriTree16030

namespace EdenSeven.Reprice.Bill16030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R16030 EdenSeven.Reprice.V1603

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill16030
#print axioms EdenSeven.Reprice.Bill16030.safe
#print axioms EdenSeven.Reprice.Bill16030.paid
