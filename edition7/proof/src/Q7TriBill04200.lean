import Q7TriTree04200

namespace EdenSeven.Reprice.Bill04200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04200 EdenSeven.Reprice.V0420

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill04200
#print axioms EdenSeven.Reprice.Bill04200.safe
#print axioms EdenSeven.Reprice.Bill04200.paid
