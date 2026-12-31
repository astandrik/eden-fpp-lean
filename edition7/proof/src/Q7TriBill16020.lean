import Q7TriTree16020

namespace EdenSeven.Reprice.Bill16020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R16020 EdenSeven.Reprice.V1602

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill16020
#print axioms EdenSeven.Reprice.Bill16020.safe
#print axioms EdenSeven.Reprice.Bill16020.paid
