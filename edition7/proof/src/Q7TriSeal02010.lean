import Q7TriBill02010
import Q7TriFix02010
import Q7TriLaw02010

namespace EdenSeven.Reprice.Bill02010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02010 EdenSeven.Reprice.V0201

theorem checked : Completed 2 flagL flagR payL payR c0201 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02010
#print axioms EdenSeven.Reprice.Bill02010.checked
