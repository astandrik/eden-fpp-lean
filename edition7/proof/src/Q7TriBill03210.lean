import Q7TriTree03210

namespace EdenSeven.Reprice.Bill03210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03210 EdenSeven.Reprice.V0321

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill03210
#print axioms EdenSeven.Reprice.Bill03210.safe
#print axioms EdenSeven.Reprice.Bill03210.paid
