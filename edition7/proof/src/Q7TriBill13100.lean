import Q7TriTree13100

namespace EdenSeven.Reprice.Bill13100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13100 EdenSeven.Reprice.V1310

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill13100
#print axioms EdenSeven.Reprice.Bill13100.safe
#print axioms EdenSeven.Reprice.Bill13100.paid
