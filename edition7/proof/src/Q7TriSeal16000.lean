import Q7TriBill16000
import Q7TriFix16000
import Q7TriLaw16000

namespace EdenSeven.Reprice.Bill16000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R16000 EdenSeven.Reprice.V1600

theorem checked : Completed 16 flagL flagR payL payR c1600 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill16000
#print axioms EdenSeven.Reprice.Bill16000.checked
