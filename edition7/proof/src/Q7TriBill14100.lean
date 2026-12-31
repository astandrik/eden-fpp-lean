import Q7TriTree14100

namespace EdenSeven.Reprice.Bill14100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14100 EdenSeven.Reprice.V1410

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill14100
#print axioms EdenSeven.Reprice.Bill14100.safe
#print axioms EdenSeven.Reprice.Bill14100.paid
