import Q7TriTree12000

namespace EdenSeven.Reprice.Bill12000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12000 EdenSeven.Reprice.V1200

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill12000
#print axioms EdenSeven.Reprice.Bill12000.safe
#print axioms EdenSeven.Reprice.Bill12000.paid
