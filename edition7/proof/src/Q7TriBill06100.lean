import Q7TriTree06100

namespace EdenSeven.Reprice.Bill06100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06100 EdenSeven.Reprice.V0610

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill06100
#print axioms EdenSeven.Reprice.Bill06100.safe
#print axioms EdenSeven.Reprice.Bill06100.paid
