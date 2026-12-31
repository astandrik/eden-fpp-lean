import Q7TriBill05010
import Q7TriFix05010
import Q7TriLaw05010

namespace EdenSeven.Reprice.Bill05010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05010 EdenSeven.Reprice.V0501

theorem checked : Completed 5 flagL flagR payL payR c0501 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05010
#print axioms EdenSeven.Reprice.Bill05010.checked
