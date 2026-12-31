import Q7TriTree00130

namespace EdenSeven.Reprice.Bill00130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00130 EdenSeven.Reprice.V0013

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill00130
#print axioms EdenSeven.Reprice.Bill00130.safe
#print axioms EdenSeven.Reprice.Bill00130.paid
