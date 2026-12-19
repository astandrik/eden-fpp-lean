import X6Full
import W6GridChecks
import W6Uncharged

/-! Constants, kernel and transition data of s-d-h #1184 at
44683b45e54f364924a109173fddf13a7e4244c9. The proof takes all oriented
bond corrections M0, ML, MR to be zero. The two rim terms are retained.
All finite inequalities are established afresh. -/

namespace EdenUpper1184
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 16000
theorem all_signs : Signed1184.BaseSigns :=
  Signed1184.Route.route Fast1184.packet_eq Fast1184.center_eq
    Fast1184.gridChecks Signed1184.Route.all_classes

theorem upper : EdenAxis.mu ≤ (100000000000000000:ℝ) / 244506386786418781 :=
  Marked1184.upper_of_base all_signs

theorem strict : EdenAxis.mu < 408987271516 / (10:ℝ)^12 := by
  exact lt_of_le_of_lt upper (by norm_num)

end EdenUpper1184
#check EdenUpper1184.upper
#check EdenUpper1184.strict
#print axioms EdenUpper1184.all_signs
#print axioms EdenUpper1184.upper
#print axioms EdenUpper1184.strict