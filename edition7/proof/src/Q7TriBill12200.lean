import Q7TriTree12200

namespace EdenSeven.Reprice.Bill12200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12200 EdenSeven.Reprice.V1220

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill12200
#print axioms EdenSeven.Reprice.Bill12200.safe
#print axioms EdenSeven.Reprice.Bill12200.paid
