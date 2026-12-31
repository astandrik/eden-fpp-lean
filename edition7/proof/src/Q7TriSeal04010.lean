import Q7TriBill04010
import Q7TriFix04010
import Q7TriLaw04010

namespace EdenSeven.Reprice.Bill04010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04010 EdenSeven.Reprice.V0401

theorem checked : Completed 4 flagL flagR payL payR c0401 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04010
#print axioms EdenSeven.Reprice.Bill04010.checked
