import Q7TriTree09320

namespace EdenSeven.Reprice.Bill09320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09320 EdenSeven.Reprice.V0932

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill09320
#print axioms EdenSeven.Reprice.Bill09320.safe
#print axioms EdenSeven.Reprice.Bill09320.paid
