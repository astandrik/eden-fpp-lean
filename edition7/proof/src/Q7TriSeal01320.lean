import Q7TriBill01320
import Q7TriFix01320
import Q7TriLaw01320

namespace EdenSeven.Reprice.Bill01320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01320 EdenSeven.Reprice.V0132

theorem checked : Completed 1 flagL flagR payL payR c0132 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01320
#print axioms EdenSeven.Reprice.Bill01320.checked
