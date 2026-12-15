import StripOps
import StripTable

namespace EdenStrip
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem passes : accepts table = true := by decide +kernel

end EdenStrip
#print axioms EdenStrip.passes
