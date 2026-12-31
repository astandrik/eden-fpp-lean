import Q7TriTree09010

namespace EdenSeven.Reprice.Bill09010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09010 EdenSeven.Reprice.V0901

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill09010
#print axioms EdenSeven.Reprice.Bill09010.safe
#print axioms EdenSeven.Reprice.Bill09010.paid
