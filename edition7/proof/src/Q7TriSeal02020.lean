import Q7TriBill02020
import Q7TriFix02020
import Q7TriLaw02020

namespace EdenSeven.Reprice.Bill02020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02020 EdenSeven.Reprice.V0202

theorem checked : Completed 2 flagL flagR payL payR c0202 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02020
#print axioms EdenSeven.Reprice.Bill02020.checked
