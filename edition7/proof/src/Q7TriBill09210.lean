import Q7TriTree09210

namespace EdenSeven.Reprice.Bill09210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09210 EdenSeven.Reprice.V0921

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill09210
#print axioms EdenSeven.Reprice.Bill09210.safe
#print axioms EdenSeven.Reprice.Bill09210.paid
