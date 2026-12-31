import Q7TriBill13330
import Q7TriFix13330
import Q7TriLaw13330

namespace EdenSeven.Reprice.Bill13330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13330 EdenSeven.Reprice.V1333

theorem checked : Completed 13 flagL flagR payL payR c1333 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13330
#print axioms EdenSeven.Reprice.Bill13330.checked
