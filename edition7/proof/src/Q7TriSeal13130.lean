import Q7TriBill13130
import Q7TriFix13130
import Q7TriLaw13130

namespace EdenSeven.Reprice.Bill13130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13130 EdenSeven.Reprice.V1313

theorem checked : Completed 13 flagL flagR payL payR c1313 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13130
#print axioms EdenSeven.Reprice.Bill13130.checked
