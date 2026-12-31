import Q7TriTree13320

namespace EdenSeven.Reprice.Bill13320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13320 EdenSeven.Reprice.V1332

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill13320
#print axioms EdenSeven.Reprice.Bill13320.safe
#print axioms EdenSeven.Reprice.Bill13320.paid
