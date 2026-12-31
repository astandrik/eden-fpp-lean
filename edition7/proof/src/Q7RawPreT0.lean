import Q7RawEvidence
import Q7RawSeedWideTail
import Q7RawSeedLowT0

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxHeartbeats 28000000
set_option maxRecDepth 65000
set_option exponentiation.threshold 300000

theorem evaluateLow0 : spread (highRow 0) footing = vLowT0 := by decide +kernel
theorem evaluateHigh0 : skip (high 0) = vWideTail := by decide +kernel

end EdenQuad.Raw
#print axioms EdenQuad.Raw.evaluateLow0
#print axioms EdenQuad.Raw.evaluateHigh0
