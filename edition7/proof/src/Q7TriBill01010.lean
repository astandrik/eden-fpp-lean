import Q7TriTree01010

namespace EdenSeven.Reprice.Bill01010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01010 EdenSeven.Reprice.V0101

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill01010
#print axioms EdenSeven.Reprice.Bill01010.safe
#print axioms EdenSeven.Reprice.Bill01010.paid
