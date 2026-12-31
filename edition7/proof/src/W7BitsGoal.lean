import W7BitsMap
import W7BarePacket

/- Numerical definitions for the justinehler #1329 upper witness. Local changes:
omit the optional oriented bond terms and use verified packed projections.
The bridge validates every computation against the mathematical source. -/
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000

namespace Serial1329
namespace Signed1329.Layout
open Serial1329

def run (d u v : Nat) :=
  directTest d u v (Fast1329.packet d u v) (Fast1329.center d)

def valid (d u v : Nat) : Prop := run d u v = true

end Signed1329.Layout
end Serial1329
