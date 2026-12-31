import Q7TriBill12020
import Q7TriFix12020
import Q7TriLaw12020

namespace EdenSeven.Reprice.Bill12020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12020 EdenSeven.Reprice.V1202

theorem checked : Completed 12 flagL flagR payL payR c1202 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12020
#print axioms EdenSeven.Reprice.Bill12020.checked
