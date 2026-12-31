import Q7TriTree13030

namespace EdenSeven.Reprice.Bill13030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13030 EdenSeven.Reprice.V1303

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill13030
#print axioms EdenSeven.Reprice.Bill13030.safe
#print axioms EdenSeven.Reprice.Bill13030.paid
