import Q7TriTree07210

namespace EdenSeven.Reprice.Bill07210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07210 EdenSeven.Reprice.V0721

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill07210
#print axioms EdenSeven.Reprice.Bill07210.safe
#print axioms EdenSeven.Reprice.Bill07210.paid
