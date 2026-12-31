import Q7TriBill07020
import Q7TriFix07020
import Q7TriLaw07020

namespace EdenSeven.Reprice.Bill07020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07020 EdenSeven.Reprice.V0702

theorem checked : Completed 7 flagL flagR payL payR c0702 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07020
#print axioms EdenSeven.Reprice.Bill07020.checked
