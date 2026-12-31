import Q7TriBill05330
import Q7TriFix05330
import Q7TriLaw05330

namespace EdenSeven.Reprice.Bill05330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05330 EdenSeven.Reprice.V0533

theorem checked : Completed 5 flagL flagR payL payR c0533 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05330
#print axioms EdenSeven.Reprice.Bill05330.checked
