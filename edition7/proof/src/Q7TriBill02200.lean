import Q7TriTree02200

namespace EdenSeven.Reprice.Bill02200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02200 EdenSeven.Reprice.V0220

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill02200
#print axioms EdenSeven.Reprice.Bill02200.safe
#print axioms EdenSeven.Reprice.Bill02200.paid
