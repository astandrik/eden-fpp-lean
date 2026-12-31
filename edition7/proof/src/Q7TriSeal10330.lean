import Q7TriBill10330
import Q7TriFix10330
import Q7TriLaw10330

namespace EdenSeven.Reprice.Bill10330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10330 EdenSeven.Reprice.V1033

theorem checked : Completed 10 flagL flagR payL payR c1033 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10330
#print axioms EdenSeven.Reprice.Bill10330.checked
