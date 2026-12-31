import Q7TriTree14320

namespace EdenSeven.Reprice.Bill14320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14320 EdenSeven.Reprice.V1432

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill14320
#print axioms EdenSeven.Reprice.Bill14320.safe
#print axioms EdenSeven.Reprice.Bill14320.paid
