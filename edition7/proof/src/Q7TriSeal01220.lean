import Q7TriBill01220
import Q7TriFix01220
import Q7TriLaw01220

namespace EdenSeven.Reprice.Bill01220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01220 EdenSeven.Reprice.V0122

theorem checked : Completed 1 flagL flagR payL payR c0122 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01220
#print axioms EdenSeven.Reprice.Bill01220.checked
