import Q7TriTree01220

namespace EdenSeven.Reprice.Bill01220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01220 EdenSeven.Reprice.V0122

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill01220
#print axioms EdenSeven.Reprice.Bill01220.safe
#print axioms EdenSeven.Reprice.Bill01220.paid
