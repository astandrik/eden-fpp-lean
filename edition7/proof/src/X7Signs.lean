import X7Full
import W7GridChecks

namespace EdenUpper1329
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 60000

theorem all_signs : Signed1329.Route.ContactSigns :=
  Signed1329.Route.signs_of_checks Fast1329.packet_eq Fast1329.center_eq Fast1329.gridChecks

open Signed1329 Finset in
example : ∀ d u v : Nat, d < 21 → u < 11 → v < 11 →
    (d = 0 → u ≤ v) → ∀ l r : Nat, 13 ≤ l → 13 ≤ r →
    admissible d l → admissible 0 r → allowed d u v l r →
    0 ≤ ∑ i ∈ range (nx d), weight d l i *
      (∑ j ∈ range (nx 0), cBase d u v i j * weight 0 r j) :=
  all_signs

end EdenUpper1329
#check EdenUpper1329.all_signs
#print axioms EdenUpper1329.all_signs
