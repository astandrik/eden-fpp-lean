import Q7TriTree02300

namespace EdenSeven.Reprice.Bill02300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02300 EdenSeven.Reprice.V0230

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill02300
#print axioms EdenSeven.Reprice.Bill02300.safe
#print axioms EdenSeven.Reprice.Bill02300.paid
