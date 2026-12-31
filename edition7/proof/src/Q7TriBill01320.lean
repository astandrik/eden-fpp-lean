import Q7TriTree01320

namespace EdenSeven.Reprice.Bill01320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01320 EdenSeven.Reprice.V0132

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill01320
#print axioms EdenSeven.Reprice.Bill01320.safe
#print axioms EdenSeven.Reprice.Bill01320.paid
