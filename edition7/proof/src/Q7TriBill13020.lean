import Q7TriTree13020

namespace EdenSeven.Reprice.Bill13020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13020 EdenSeven.Reprice.V1302

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill13020
#print axioms EdenSeven.Reprice.Bill13020.safe
#print axioms EdenSeven.Reprice.Bill13020.paid
