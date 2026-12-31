import Q7TriTree06330

namespace EdenSeven.Reprice.Bill06330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06330 EdenSeven.Reprice.V0633

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill06330
#print axioms EdenSeven.Reprice.Bill06330.safe
#print axioms EdenSeven.Reprice.Bill06330.paid
