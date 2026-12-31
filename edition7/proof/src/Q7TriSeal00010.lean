import Q7TriBill00010
import Q7TriFix00010
import Q7TriLaw00010

namespace EdenSeven.Reprice.Bill00010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00010 EdenSeven.Reprice.V0001

theorem checked : Completed 0 flagL flagR payL payR c0001 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill00010
#print axioms EdenSeven.Reprice.Bill00010.checked
