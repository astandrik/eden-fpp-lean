import Q7TriTree07100

namespace EdenSeven.Reprice.Bill07100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07100 EdenSeven.Reprice.V0710

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill07100
#print axioms EdenSeven.Reprice.Bill07100.safe
#print axioms EdenSeven.Reprice.Bill07100.paid
