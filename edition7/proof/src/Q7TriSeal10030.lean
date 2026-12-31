import Q7TriBill10030
import Q7TriFix10030
import Q7TriLaw10030

namespace EdenSeven.Reprice.Bill10030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10030 EdenSeven.Reprice.V1003

theorem checked : Completed 10 flagL flagR payL payR c1003 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10030
#print axioms EdenSeven.Reprice.Bill10030.checked
