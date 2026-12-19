import W6BitsMap
import W6BarePacket

/- Numerical definitions for the s-d-h #1184 upper witness. Local changes:
omit the optional oriented bond terms and use verified packed projections.
The bridge validates every computation against the mathematical source. -/
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000

namespace Serial1184
namespace Signed1184.Layout
open Serial1184

def run (d u v : Nat) :=
  directTest d u v (Fast1184.packet d u v) (Fast1184.center d)

def valid (d u v : Nat) : Prop := run d u v = true

end Signed1184.Layout
end Serial1184
