import Q7TriTree07120

namespace EdenSeven.Reprice.Bill07120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07120 EdenSeven.Reprice.V0712

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill07120
#print axioms EdenSeven.Reprice.Bill07120.safe
#print axioms EdenSeven.Reprice.Bill07120.paid
