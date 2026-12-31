import Q7TriTree06210

namespace EdenSeven.Reprice.Bill06210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06210 EdenSeven.Reprice.V0621

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill06210
#print axioms EdenSeven.Reprice.Bill06210.safe
#print axioms EdenSeven.Reprice.Bill06210.paid
