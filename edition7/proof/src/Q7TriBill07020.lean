import Q7TriTree07020

namespace EdenSeven.Reprice.Bill07020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07020 EdenSeven.Reprice.V0702

theorem safe : guard newforest = true := by decide +kernel
theorem paid : far (reduced flagR (removed fixes)) payR newforest = true := by decide +kernel

end EdenSeven.Reprice.Bill07020
#print axioms EdenSeven.Reprice.Bill07020.safe
#print axioms EdenSeven.Reprice.Bill07020.paid
