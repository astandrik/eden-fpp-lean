import Q7TriBill16010
import Q7TriFix16010
import Q7TriLaw16010

namespace EdenSeven.Reprice.Bill16010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R16010 EdenSeven.Reprice.V1601

theorem checked : Completed 16 flagL flagR payL payR c1601 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill16010
#print axioms EdenSeven.Reprice.Bill16010.checked
