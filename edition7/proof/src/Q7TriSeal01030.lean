import Q7TriBill01030
import Q7TriFix01030
import Q7TriLaw01030

namespace EdenSeven.Reprice.Bill01030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01030 EdenSeven.Reprice.V0103

theorem checked : Completed 1 flagL flagR payL payR c0103 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01030
#print axioms EdenSeven.Reprice.Bill01030.checked
