import Q7TriTree09020

namespace EdenSeven.Reprice.Bill09020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09020 EdenSeven.Reprice.V0902

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill09020
#print axioms EdenSeven.Reprice.Bill09020.safe
#print axioms EdenSeven.Reprice.Bill09020.paid
