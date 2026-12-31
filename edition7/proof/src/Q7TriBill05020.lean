import Q7TriTree05020

namespace EdenSeven.Reprice.Bill05020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05020 EdenSeven.Reprice.V0502

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill05020
#print axioms EdenSeven.Reprice.Bill05020.safe
#print axioms EdenSeven.Reprice.Bill05020.paid
