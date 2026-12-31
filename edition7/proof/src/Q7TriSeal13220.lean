import Q7TriBill13220
import Q7TriFix13220
import Q7TriLaw13220

namespace EdenSeven.Reprice.Bill13220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13220 EdenSeven.Reprice.V1322

theorem checked : Completed 13 flagL flagR payL payR c1322 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13220
#print axioms EdenSeven.Reprice.Bill13220.checked
