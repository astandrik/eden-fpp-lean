import Q7TriBill01020
import Q7TriFix01020
import Q7TriLaw01020

namespace EdenSeven.Reprice.Bill01020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01020 EdenSeven.Reprice.V0102

theorem checked : Completed 1 flagL flagR payL payR c0102 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01020
#print axioms EdenSeven.Reprice.Bill01020.checked
